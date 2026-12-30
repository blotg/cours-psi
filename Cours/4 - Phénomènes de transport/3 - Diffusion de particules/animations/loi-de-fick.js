// De la marche aléatoire à la loi de Fick : des particules qui changent de
// direction au hasard, d'abord toutes dans la moitié gauche d'un récipient,
// et une surface dont on compte les passages dans chaque sens.
//
// Chaque particule va en ligne droite à la vitesse v, et prend une nouvelle
// direction, tirée au hasard, après un parcours moyen ℓ : dans le plan, c'est
// une diffusion de coefficient D = vℓ/2. Le parcours ℓ est fixe, D règle v.
// ℓ = 2,5 mm est énorme devant celui d'un gaz (0,1 µm) : c'est ce qui rend le
// bilan des passages visible, car il est de l'ordre de ℓ/L fois leur nombre.
//
// L'animation est en temps réel : le récipient (5 cm) est choisi pour qu'elle
// dure une minute sans accélération. Une seconde comptée est une seconde vue.
//
// Les courbes théoriques sont la solution exacte de l'équation de diffusion.
// La simulation est plane : n se compte par m², et j_N par mètre et par
// seconde.

import { Graphe } from '#animations/graphe.js';
import { COULEURS } from '#animations/objets.js';
import { cadre, lance } from '#animations/page.js';
import { Plan, chemin, disque, flèche } from '#animations/plan.js';
import { Réglages } from '#animations/reglages.js';
import { générateur, lecture, nombre, puissance } from './commun.js';

/** Le récipient, en mètres, et la partie occupée au départ. */
const L = 0.05;
const H = 0.02;
const W = L / 2;

/** Le parcours moyen entre deux changements de direction, en mètres. */
const PARCOURS = 0.0025;

/** La durée du comptage, et celle que montre le graphique, en secondes. */
const COMPTAGE = 1;
const DURÉE = 60;

/** Les tranches de l'histogramme. */
const TRANCHES = 40;

/** Le coefficient de diffusion au départ, en m²/s. */
const D0 = 1e-5;

// -- La marche aléatoire ---------------------------------------------------------

class Gaz {
    constructor() {
        this.hasard = générateur();
    }

    remplit(N) {
        this.N = N;
        for (const nom of ['x', 'y', 'ux', 'uy']) this[nom] = new Float64Array(N);
        for (let i = 0; i < N; i++) {
            this.x[i] = this.hasard() * W;
            this.y[i] = this.hasard() * H;
            this.tourne(i);
        }
    }

    /** Une nouvelle direction, au hasard. */
    tourne(i) {
        const angle = 2 * Math.PI * this.hasard();
        this.ux[i] = Math.cos(angle);
        this.uy[i] = Math.sin(angle);
    }

    /** Un pas dt ; renvoie les passages à travers x = xs, dans chaque sens. */
    avance(dt, D, xs) {
        const { N, x, y, ux, uy, hasard } = this;
        const v = (2 * D) / PARCOURS;
        const p = 1 - Math.exp((-v * dt) / PARCOURS);
        const pas = v * dt;
        let droite = 0;
        let gauche = 0;
        for (let i = 0; i < N; i++) {
            if (hasard() < p) this.tourne(i);
            const avant = x[i];
            let a = avant + ux[i] * pas;
            let b = y[i] + uy[i] * pas;
            if (a < 0 || a > L) {
                a = a < 0 ? -a : 2 * L - a;
                ux[i] = -ux[i];
            }
            if (b < 0 || b > H) {
                b = b < 0 ? -b : 2 * H - b;
                uy[i] = -uy[i];
            }
            if (avant < xs && a >= xs) droite++;
            else if (avant >= xs && a < xs) gauche++;
            x[i] = a;
            y[i] = b;
        }
        return [droite, gauche];
    }

    /** Le nombre de particules de chaque tranche. */
    histogramme() {
        const comptes = new Array(TRANCHES).fill(0);
        for (let i = 0; i < this.N; i++) comptes[Math.min(Math.floor((this.x[i] / L) * TRANCHES), TRANCHES - 1)]++;
        return comptes;
    }
}

// -- La solution exacte ------------------------------------------------------------

/** La fonction d'erreur (Abramowitz et Stegun, 7.1.26). */
function erf(x) {
    const t = 1 / (1 + 0.3275911 * Math.abs(x));
    const p = t * (0.254829592 + t * (-0.284496736 + t * (1.421413741 + t * (-1.453152027 + t * 1.061405429))));
    return Math.sign(x) * (1 - p * Math.exp(-x * x));
}

/**
 * La densité en x et sa dérivée, rapportées à la densité de départ, après une
 * diffusion Θ = ∫ D dt. Des images dans les parois tant que Θ est petit, une
 * série de Fourier ensuite : chacune converge là où l'autre peine.
 */
function solution(x, Θ) {
    if (Θ <= 0) return [x < W ? 1 : 0, 0];
    const θ = (Math.PI * Math.PI * Θ) / (L * L);
    let n = 0;
    let dn = 0;
    if (θ < 0.3) {
        const s = Math.sqrt(4 * Θ);
        for (let m = -2; m <= 2; m++) {
            const a = (x - 2 * m * L + W) / s;
            const b = (x - 2 * m * L - W) / s;
            n += (erf(a) - erf(b)) / 2;
            dn += (Math.exp(-a * a) - Math.exp(-b * b)) / (s * Math.sqrt(Math.PI));
        }
        return [n, dn];
    }
    n = W / L;
    for (let k = 1; k <= 12; k++) {
        const q = (k * Math.PI) / L;
        const c = ((2 * Math.sin(q * W)) / (k * Math.PI)) * Math.exp(-k * k * θ);
        n += c * Math.cos(q * x);
        dn -= c * q * Math.sin(q * x);
    }
    return [n, dn];
}

// -- Le dessin des particules ----------------------------------------------------------

/**
 * Des particules d'un pixel de la page, écrites dans une image à la taille du
 * canevas : elles s'ajoutent, si bien que le gris suit la densité.
 */
class Pixels {
    dessine(c, plan, gaz) {
        const { width, height } = plan.toile;
        if (this.toile?.width !== width || this.toile?.height !== height) {
            this.toile = Object.assign(document.createElement('canvas'), { width, height });
            this.contexte = this.toile.getContext('2d');
            this.image = this.contexte.createImageData(width, height);
        }
        const données = this.image.data;
        données.fill(0);
        const densité = width / plan.largeur;
        const côté = Math.max(1, Math.round(densité));
        for (let i = 0; i < gaz.N; i++) {
            const x0 = Math.floor(plan.X(gaz.x[i] * 100) * densité);
            const y0 = Math.floor(plan.Y(gaz.y[i] * 100) * densité);
            for (let y = y0; y < Math.min(y0 + côté, height); y++) {
                for (let x = x0; x < Math.min(x0 + côté, width); x++) {
                    // Noir, d'opacité croissante (l'octet se sature à 255).
                    données[4 * (y * width + x) + 3] += 90;
                }
            }
        }
        this.contexte.putImageData(this.image, 0, 0);
        c.drawImage(this.toile, 0, 0, plan.largeur, plan.hauteur);
    }
}

// -- L'animation --------------------------------------------------------------------

function loiDeFick(section) {
    const { vue, réglages: panneau } = cadre(section);
    const gaz = new Gaz();
    const pixels = new Pixels();
    const état = { exposant: 5, D: D0, xs: 0.03, suivie: true };
    let temps = 0;
    let Θ = 0;
    let trace = [];
    // Le comptage en cours, le dernier achevé, et ce que montre le graphique.
    let comptage = { droite: 0, gauche: 0, durée: 0 };
    let dernier = null;
    let mesures = [];
    let théorie = [];

    /** La densité de départ, en m⁻². */
    const n0 = () => 10 ** état.exposant / (W * H);

    const oublie = () => {
        comptage = { droite: 0, gauche: 0, durée: 0 };
        dernier = null;
        mesures = [];
        théorie = [];
    };
    const relance = () => {
        gaz.remplit(10 ** état.exposant);
        temps = Θ = 0;
        trace = [];
        oublie();
    };
    relance();

    // -- La vue, en centimètres, alignée sur le graphique de n(x) --------------

    const MARGE = 0.7;
    const plan = new Plan(vue, {
        rapport: (5 + 2 * MARGE) / 2.9,
        étendue: 5 + 2 * MARGE,
        centre: [2.5, 1.25],
        aide: 'Déplacer la surface.',
    });
    const nomDroite = plan.étiquette('', { couleur: COULEURS.vermillon, ancre: 'gauche' });
    const nomGauche = plan.étiquette('', { couleur: COULEURS.bleu, ancre: 'droite' });
    plan.poignée({
        position: () => [état.xs * 100, 1],
        contient: (x, y) => Math.abs(x - état.xs * 100) < 0.15 && y > -0.1 && y < 2.2,
        auDéplacement: (x) => {
            const xs = Math.min(Math.max(x, 0.5), 4.5) / 100;
            if (xs === état.xs) return;
            état.xs = xs;
            oublie();
        },
    });

    plan.dessine((c) => {
        if (gaz.N > 10000) {
            pixels.dessine(c, plan, gaz);
        } else {
            for (let i = 0; i < gaz.N; i++) {
                disque(c, plan.vers(gaz.x[i] * 100, gaz.y[i] * 100), { 2: 3, 3: 2, 4: 1.2 }[état.exposant], { couleur: '#777' });
            }
        }
        chemin(c, [plan.vers(0, 0), plan.vers(5, 0), plan.vers(5, 2), plan.vers(0, 2)], { fermé: true });

        if (état.suivie && trace.length) {
            const points = trace.map(([x, y]) => plan.vers(x * 100, y * 100));
            chemin(c, points, { couleur: '#fff', épaisseur: 5 });
            chemin(c, points, { couleur: COULEURS.pourpre, épaisseur: 2.5 });
            disque(c, points.at(-1), 5.5, { couleur: COULEURS.pourpre, bord: '#fff' });
        }

        const xs = état.xs * 100;
        chemin(c, [plan.vers(xs, -0.08), plan.vers(xs, 2.08)], { couleur: '#fff', épaisseur: 6 });
        chemin(c, [plan.vers(xs, -0.08), plan.vers(xs, 2.08)], { couleur: COULEURS.vert, épaisseur: 3 });

        // Les passages, au-dessus de la surface : 1,5 cm pour ce qui passe
        // dans un sens quand la densité est celle du départ.
        const plein = (n0() * ((2 * état.D) / PARCOURS) * H * COMPTAGE) / Math.PI;
        for (const [compte, sens, couleur, nom] of [
            [dernier?.droite, 1, COULEURS.vermillon, nomDroite],
            [dernier?.gauche, -1, COULEURS.bleu, nomGauche],
        ]) {
            nom.montre(compte !== undefined);
            if (compte === undefined) continue;
            flèche(c, plan.vers(xs + sens * 0.04, 2.23), [sens, 0], plan.long((1.5 * compte) / plein), {
                couleur,
                épaisseur: 4,
                tête: 13,
            });
            nom.écrit(nombre(compte)).place(xs + sens * 0.05, 2.48);
        }
    });

    // -- La densité ---------------------------------------------------------------

    const marges = { gauche: 70, droite: 70, haut: 28, bas: 24 };
    const profil = new Graphe({
        x: { min: 0, max: 5, nom: 'x\\ (\\mathrm{cm})', graduations: [0, 1, 2, 3, 4, 5] },
        y: { min: 0, max: 1.2, nom: 'n\\ (\\mathrm{m^{-2}})' },
        largeur: 640,
        hauteur: 200,
        marges,
        grand: true,
        coupe: true,
    });
    profil.élément.style.margin = '0.6rem 0';
    const barres = profil.aire({ couleur: COULEURS.gris, opacité: 0.3, bord: false });
    const exacte = profil.courbe({ couleur: COULEURS.noir, épaisseur: 2 });
    const tangente = profil.courbe({ couleur: COULEURS.vert, épaisseur: 3 });
    const point = profil.point({ couleur: COULEURS.vert, rayon: 5 });

    // -- Le courant à travers la surface ----------------------------------------------

    // Rapporté à j₀ = 10⁵ m⁻¹·s⁻¹ pour 100 000 particules.
    const j0 = () => 10 ** état.exposant;
    const courant = new Graphe({
        x: { min: 0, max: DURÉE, nom: 't\\ (\\mathrm{s})', graduations: [0, 10, 20, 30, 40, 50, 60] },
        y: { min: -0.5, max: 2, nom: 'j_N\\ (\\mathrm{m^{-1}{\\cdot}s^{-1}})' },
        largeur: 640,
        hauteur: 250,
        marges: { ...marges, gauche: 110, droite: 30, haut: 40 },
        grand: true,
        coupe: true,
    });
    const courbeThéorique = courant.courbe({ couleur: COULEURS.vert, épaisseur: 2.5 });
    const relevés = courant.raies({ couleur: COULEURS.noir, épaisseur: 0, rayon: 3 });
    courant.légende('\\bullet\\ \\text{bilan des passages}', { x: DURÉE, y: 1.75, ancre: 'droite', couleur: COULEURS.noir });
    courant.légende('-D\\,\\dfrac{\\partial n}{\\partial x}', { x: DURÉE, y: 1.05, ancre: 'droite', couleur: COULEURS.vert });
    vue.insertBefore(profil.élément, plan.barre);
    vue.insertBefore(courant.élément, plan.barre);

    const gradue = () => {
        const e = état.exposant;
        profil.grilleY.place([[0, '0'], [0.5, puissance(1, e + 3)], [1, puissance(2, e + 3)]]);
        courant.grilleY.place([[0, '0'], [1, puissance(1, e)], [2, puissance(2, e)]]);
    };
    gradue();

    // -- Les réglages ------------------------------------------------------------------

    const réglages = new Réglages(panneau);
    réglages.groupe('Nombre de particules');
    réglages.choix({
        options: [[2, '100'], [3, '1\\,000'], [4, '10\\,000'], [5, '100\\,000']],
        valeur: état.exposant,
        auChangement: (v) => {
            état.exposant = v;
            gradue();
            relance();
        },
    });
    réglages.groupe('Coefficient de diffusion (10⁻⁵ m²/s)');
    réglages.curseur({
        tex: 'D',
        min: 0.5,
        max: 3,
        pas: 0.1,
        valeur: 1,
        auChangement: (v) => (état.D = v * 1e-5),
    });
    réglages.groupe('Passages en 1 s');
    const versLaDroite = réglages.formule();
    const versLaGauche = réglages.formule();
    const bilan = réglages.formule();
    réglages.groupe('Afficher');
    réglages.case({
        texte: 'Trajet d’une particule',
        couleur: COULEURS.pourpre,
        auChangement: (oui) => (état.suivie = oui),
    });
    réglages.groupe('Temps');
    const horloge = réglages.formule();

    const lit = lecture(plan, relance);

    // -- Le temps qui passe --------------------------------------------------------------

    const avance = (dt) => {
        const [droite, gauche] = gaz.avance(dt, état.D, état.xs);
        temps += dt;
        Θ += état.D * dt;
        trace.push([gaz.x[0], gaz.y[0]]);
        if (trace.length > 250) trace.shift();
        comptage.droite += droite;
        comptage.gauche += gauche;
        comptage.durée += dt;
        if (comptage.durée >= COMPTAGE - 1e-9) {
            const j = (comptage.droite - comptage.gauche) / (H * comptage.durée);
            if (temps <= DURÉE + 0.1) mesures.push([temps - comptage.durée / 2, j]);
            dernier = comptage;
            comptage = { droite: 0, gauche: 0, durée: 0 };
        }
    };

    plan.àChaqueImage((dt) => {
        if (!lit.pause && dt > 0) {
            // Des pas qui tombent juste à la fin de chaque comptage.
            let reste = dt;
            while (reste > 1e-9) {
                const pas = Math.min(reste, 0.04, COMPTAGE - comptage.durée);
                avance(pas);
                reste -= pas;
            }
        }
        const [n, dn] = solution(état.xs, Θ);
        if (!lit.pause && temps <= DURÉE) théorie.push([temps, (-état.D * dn * n0()) / j0()]);

        const comptes = gaz.histogramme();
        const parTranche = (gaz.N * L) / (W * TRANCHES);
        barres.place(
            comptes.flatMap((k, i) => [
                [(5 * i) / TRANCHES, k / parTranche],
                [(5 * (i + 1)) / TRANCHES, k / parTranche],
            ]),
        );
        exacte.place(Array.from({ length: 201 }, (_, i) => [i / 40, solution((i / 200) * L, Θ)[0]]));
        const xs = état.xs * 100;
        const pente = dn / 100;
        // Une tangente de longueur constante à l'écran, quelle que soit sa pente.
        const demi = 60 / Math.hypot(100, pente * (148 / 1.2));
        tangente.place([[xs - demi, n - pente * demi], [xs + demi, n + pente * demi]]);
        point.place(xs, n);

        courbeThéorique.place(théorie);
        relevés.place(mesures.map(([t, j]) => [t, j / j0()]));

        horloge.écrit(`t = ${nombre(Math.floor(temps))}\\ \\mathrm{s}`);
        const écrit = (v) => (v === undefined ? '\\dots' : nombre(v));
        versLaDroite.écrit(`\\textcolor{${COULEURS.vermillon}}{\\delta N_\\rightarrow = ${écrit(dernier?.droite)}}`);
        versLaGauche.écrit(`\\textcolor{${COULEURS.bleu}}{\\delta N_\\leftarrow = ${écrit(dernier?.gauche)}}`);
        bilan.écrit(`\\delta N_\\rightarrow - \\delta N_\\leftarrow = ${écrit(dernier ? dernier.droite - dernier.gauche : undefined)}`);
        plan.redessine();
    });
}

lance('section.animation', loiDeFick);
