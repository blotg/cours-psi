// Le vecteur densité de courant : des porteurs de charge qui dérivent, une
// surface dS que l'on oriente, et la charge qui la traverse, comptée porteur
// par porteur et comparée à δI = j·dS = n q v·dS.
//
// La vue est une coupe : la surface dS, perpendiculaire à l'écran, s'y voit
// par la tranche, comme un segment. Les porteurs qui la traverseront pendant
// Δt sont ceux du cylindre de base dS et de génératrice v Δt, en amont : il
// est dessiné. Avec l'agitation, les porteurs vont et viennent au travers de
// dS dans les deux sens ; seul le bilan suit la vitesse d'ensemble.
//
// Les longueurs se comptent en côtés du quadrillage, n en porteurs par
// carré, les charges en e. Les porteurs remplissent un domaine périodique
// un peu plus grand que la vue : ceux qui sortent d'un côté reviennent de
// l'autre, loin de dS.

import { COULEURS } from '#animations/objets.js';
import { cadre, lance } from '#animations/page.js';
import { Plan, aplat, chemin, disque, flèche } from '#animations/plan.js';
import { Réglages } from '#animations/reglages.js';

/** La vue (12 × 8) et le domaine périodique qui la déborde. */
const VUE = { largeur: 12, hauteur: 8 };
const DOMAINE = { largeur: 14, hauteur: 10 };

/** La durée Δt du cylindre dessiné, en secondes. */
const DT = 1;

/** L'agitation : vitesse quadratique moyenne, et durée moyenne entre deux
 *  changements de direction. */
const AGITATION = 2.5;
const TAU = 0.4;

/** La durée pendant laquelle un porteur qui vient de traverser reste cerclé. */
const ÉCLAIR = 0.6;

/** Un générateur pseudo-aléatoire (xorshift32), de graine fixe. */
function générateur(graine = 0x1b873593) {
    let état = graine;
    return () => {
        état ^= état << 13;
        état ^= état >>> 17;
        état ^= état << 5;
        return (état >>> 0) / 4294967296;
    };
}

/** Les types de porteurs de chaque situation : charge, sens de la vitesse
 *  d'ensemble (selon x), couleur. */
const SITUATIONS = {
    positifs: [{ q: 1, sens: 1, couleur: COULEURS.vermillon, nom: '' }],
    électrons: [{ q: -1, sens: -1, couleur: COULEURS.bleu, nom: '' }],
    ions: [
        { q: 1, sens: 1, couleur: COULEURS.vermillon, nom: '+' },
        { q: -1, sens: -1, couleur: COULEURS.bleu, nom: '-' },
    ],
};

class Porteurs {
    constructor() {
        this.hasard = générateur();
        this.liste = [];
    }

    gauss() {
        const u = 1 - this.hasard();
        return Math.sqrt(-2 * Math.log(u)) * Math.cos(2 * Math.PI * this.hasard());
    }

    /** Une vitesse d'agitation au hasard, de direction quelconque. */
    agite(p) {
        const s = AGITATION / Math.SQRT2;
        p.ax = s * this.gauss();
        p.ay = s * this.gauss();
    }

    /**
     * Répartit n porteurs par carré de chacun des types. Sans agitation, les
     * porteurs défilent horizontalement : la charge qui traverse dS pendant
     * t compte ceux du parallélogramme balayé. Tirés tout à fait au hasard,
     * ils y seraient 10 % de trop ou de moins, et comme ils repassent à
     * chaque tour du domaine, le décompte resterait faux sans jamais se
     * corriger. Les ordonnées sont donc également réparties (une par
     * tranche horizontale, au hasard dans sa tranche), et les abscisses
     * suivent le nombre d'or, k/φ modulo la largeur : deux porteurs voisins
     * en ordonnée sont loin l'un de l'autre en abscisse, et toute bande
     * horizontale garde ses porteurs régulièrement espacés. Cela dessinerait
     * un réseau : on l'efface en brouillant les abscisses de ±0,7 côté et en
     * permutant au hasard les tranches horizontales par blocs de douze.
     */
    remplit(types, n) {
        this.liste = [];
        const nombre = Math.round(n * DOMAINE.largeur * DOMAINE.hauteur);
        const φ = (1 + Math.sqrt(5)) / 2;
        const BLOC = 12;
        const tranches = Array.from({ length: nombre }, (_, k) => k);
        for (const [t] of types.entries()) {
            for (let début = 0; début < nombre; début += BLOC) {
                const fin = Math.min(début + BLOC, nombre);
                for (let k = fin - 1; k > début; k--) {
                    const m = début + Math.floor(this.hasard() * (k - début + 1));
                    [tranches[k], tranches[m]] = [tranches[m], tranches[k]];
                }
            }
            const décalage = this.hasard();
            for (let k = 0; k < nombre; k++) {
                const u = k / φ + décalage;
                const p = {
                    type: t,
                    x: (u - Math.floor(u) - 0.5) * DOMAINE.largeur + 1.4 * (this.hasard() - 0.5),
                    y: -DOMAINE.hauteur / 2 + ((tranches[k] + this.hasard()) * DOMAINE.hauteur) / nombre,
                    éclair: 0,
                };
                this.agite(p);
                this.liste.push(p);
            }
        }
    }
}

/** Le côté où est le point P par rapport à la droite AB : le signe du
 *  produit vectoriel. */
const côté = (ax, ay, bx, by, px, py) => (bx - ax) * (py - ay) - (by - ay) * (px - ax);

/** Les segments PQ et AB se coupent-ils ? */
function coupe(px, py, qx, qy, ax, ay, bx, by) {
    const c1 = côté(ax, ay, bx, by, px, py);
    const c2 = côté(ax, ay, bx, by, qx, qy);
    if (c1 * c2 > 0 || c1 === c2) return false;
    const c3 = côté(px, py, qx, qy, ax, ay);
    const c4 = côté(px, py, qx, qy, bx, by);
    return c3 * c4 <= 0;
}

const format = (chiffres) => new Intl.NumberFormat('fr-FR', { minimumFractionDigits: chiffres, maximumFractionDigits: chiffres });
const entier = new Intl.NumberFormat('fr-FR');
/** Un nombre à la française, lisible par KaTeX : la virgule décimale
 *  avant les espaces des milliers, dont le \, contient une virgule. */
const tex = (texte) => texte.replace('−', '-').replace(',', '{,}').replace(/[\u00a0\u202f ]/g, '\\,');

function densitéDeCourant(section) {
    const { vue, réglages: panneau } = cadre(section);
    const porteurs = new Porteurs();
    const état = {
        situation: 'positifs',
        n: 3,
        v: 1,
        dS: 2.5,
        α: 0,
        agitation: false,
        cylindre: true,
    };
    const types = () => SITUATIONS[état.situation];
    porteurs.remplit(types(), état.n);
    const bilan = { charge: 0, durée: 0, avant: 0, arrière: 0 };
    const remetÀZéro = () => Object.assign(bilan, { charge: 0, durée: 0, avant: 0, arrière: 0 });

    // La surface : ses extrémités A et B, sa normale N.
    const surface = () => {
        const N = [Math.cos(état.α), Math.sin(état.α)];
        const t = [-N[1], N[0]];
        const h = état.dS / 2;
        return { N, A: [-h * t[0], -h * t[1]], B: [h * t[0], h * t[1]] };
    };
    /** La vitesse d'ensemble d'un type de porteurs. */
    const vitesse = (type) => [type.sens * état.v, 0];
    /** Le vecteur densité de courant, en e par seconde et par côté. */
    const densité = () =>
        types().reduce(([jx, jy], type) => {
            const [vx, vy] = vitesse(type);
            return [jx + état.n * type.q * vx, jy + état.n * type.q * vy];
        }, [0, 0]);

    // -- La vue ---------------------------------------------------------------

    const plan = new Plan(vue, {
        rapport: VUE.largeur / VUE.hauteur,
        étendue: VUE.largeur,
        aide: 'Tirer la flèche de dS pour l’orienter.',
    });
    const nomDS = plan.étiquette('\\overrightarrow{\\mathrm{d}S}');
    const nomα = plan.étiquette('\\alpha', { taille: '0.95rem' });
    const nomJ = plan.étiquette('\\vec{\\jmath}_\\text{élec}', { couleur: COULEURS.violet });
    const nomsV = [0, 1].map(() => plan.étiquette(''));

    const LONGUEUR_N = 1.6;
    plan.poignée({
        position: () => {
            const { N } = surface();
            return [N[0] * LONGUEUR_N, N[1] * LONGUEUR_N];
        },
        auDéplacement: (x, y) => {
            if (Math.hypot(x, y) < 0.2) return;
            // L'angle se pose de lui-même sur les multiples de 45°.
            let α = Math.atan2(y, x);
            const rond = Math.round(α / (Math.PI / 4)) * (Math.PI / 4);
            if (Math.abs(α - rond) < 0.06) α = rond;
            état.α = α;
            curseurα.valeur = (α * 180) / Math.PI;
            remetÀZéro();
        },
    });

    plan.dessine((c) => {
        const { x0, x1, y0, y1 } = plan.cadre();
        // Le quadrillage : n se compte en porteurs par carré.
        for (let x = Math.ceil(x0); x <= x1; x++) chemin(c, [plan.vers(x, y0), plan.vers(x, y1)], { couleur: '#ececec', épaisseur: 1 });
        for (let y = Math.ceil(y0); y <= y1; y++) chemin(c, [plan.vers(x0, y), plan.vers(x1, y)], { couleur: '#ececec', épaisseur: 1 });

        const { N, A, B } = surface();
        const liste = types();

        // Les cylindres balayés pendant Δt, en amont de dS.
        nomsV.forEach((nom) => nom.montre(false));
        if (état.cylindre && état.v > 0) {
            liste.forEach((type, t) => {
                const [vx, vy] = vitesse(type);
                const amont = (P) => [P[0] - vx * DT, P[1] - vy * DT];
                const coins = [A, B, amont(B), amont(A)].map((P) => plan.vers(...P));
                c.save();
                c.globalAlpha = 0.14;
                aplat(c, coins, type.couleur);
                c.restore();
                chemin(c, coins, { couleur: type.couleur, épaisseur: 1, pointillés: [4, 3], fermé: true });
                // La génératrice v Δt, le long du bord qui est le plus bas à l'écran.
                const bas = A[1] < B[1] ? A : B;
                const départ = plan.vers(...amont(bas));
                flèche(c, départ, [vx, -vy], plan.long(état.v * DT), { couleur: type.couleur, épaisseur: 2 });
                // Le nom au pied de la flèche, vers l'extérieur : les deux
                // types de porteurs ont leurs flèches de part et d'autre.
                nomsV[t]
                    .écrit(`\\vec v_{${type.nom}}\\,\\Delta t`)
                    .place(...amont(bas), [vx > 0 ? -4 : 4, 12])
                    .montre(true);
                nomsV[t].élément.style.color = type.couleur;
                nomsV[t].élément.style.translate = `${vx > 0 ? '-100%' : '0'} -50%`;
            });
        }

        // Les porteurs.
        const r = Math.max(3, Math.min(5, plan.long(0.13)));
        for (const p of porteurs.liste) {
            if (p.x < x0 - 0.2 || p.x > x1 + 0.2 || p.y < y0 - 0.2 || p.y > y1 + 0.2) continue;
            const type = liste[p.type];
            const centre = plan.vers(p.x, p.y);
            disque(c, centre, r, { couleur: type.couleur });
            if (p.éclair > 0) {
                c.save();
                c.globalAlpha = p.éclair / ÉCLAIR;
                disque(c, centre, r + 4, { couleur: 'transparent', bord: COULEURS.noir, épaisseur: 1.5 });
                c.restore();
            }
        }

        // La surface, vue par la tranche, et sa normale.
        chemin(c, [plan.vers(...A), plan.vers(...B)], { couleur: COULEURS.noir, épaisseur: 4 });
        flèche(c, plan.vers(0, 0), [N[0], -N[1]], plan.long(LONGUEUR_N), { couleur: COULEURS.noir, épaisseur: 2.2, tête: 10 });
        nomDS.place(N[0] * (LONGUEUR_N + 0.6), N[1] * (LONGUEUR_N + 0.6));

        // L'angle α, de l'horizontale à la normale : dit sur la figure plutôt
        // que dans le panneau.
        nomα.montre(Math.abs(état.α) > 0.05);
        if (Math.abs(état.α) > 0.05) {
            const R = 0.75;
            const [cx, cy] = plan.vers(0, 0);
            chemin(c, [plan.vers(0, 0), plan.vers(R + 0.35, 0)], { couleur: COULEURS.gris, épaisseur: 1, pointillés: [4, 3] });
            c.save();
            c.beginPath();
            c.arc(cx, cy, plan.long(R), 0, -état.α, état.α > 0);
            Object.assign(c, { strokeStyle: COULEURS.gris, lineWidth: 1.3 });
            c.stroke();
            c.restore();
            nomα.place(Math.cos(état.α / 2) * (R + 0.3), Math.sin(état.α / 2) * (R + 0.3));
        }

        // Le vecteur densité de courant, sous dS pour ne pas recouvrir sa
        // normale, centré, et à l'échelle : 0,45 côté par e/s et par côté.
        const [jx, jy] = densité();
        const j = Math.hypot(jx, jy);
        const ÉCHELLE_J = 0.45;
        nomJ.montre(j > 0);
        if (j > 0) {
            const pied = [(-jx * ÉCHELLE_J) / 2, -VUE.hauteur / 2 + 0.7];
            flèche(c, plan.vers(...pied), [jx, -jy], plan.long(j * ÉCHELLE_J), {
                couleur: COULEURS.violet,
                épaisseur: 3,
                tête: 11,
            });
            nomJ.place(pied[0] + (jx * ÉCHELLE_J) / 2, pied[1], [0, -16]);
        }
    });

    // -- Les réglages ---------------------------------------------------------

    const réglages = new Réglages(panneau);
    réglages.groupe('Porteurs de charge');
    réglages.choix({
        options: [
            ['positifs', '\\text{positifs}'],
            ['électrons', '\\text{électrons}'],
            ['ions', '\\text{ions} +\\,-'],
        ],
        valeur: état.situation,
        auChangement: (v) => {
            état.situation = v;
            porteurs.remplit(types(), état.n);
            remetÀZéro();
        },
    });
    réglages.curseur({
        tex: 'n',
        min: 0.5,
        max: 6,
        pas: 0.05,
        valeur: état.n,
        aimants: [1, 2, 3, 4, 5],
        attraction: 0.08,
        formate: (v) => `${format(2).format(v)}`,
        auChangement: (v) => {
            état.n = v;
            porteurs.remplit(types(), état.n);
            remetÀZéro();
        },
    });
    réglages.curseur({
        tex: 'v',
        min: 0,
        max: 2,
        pas: 0.01,
        valeur: état.v,
        aimants: [0, 1],
        attraction: 0.04,
        auChangement: (v) => {
            état.v = v;
            remetÀZéro();
        },
    });
    réglages.case({
        texte: 'Agitation',
        valeur: état.agitation,
        auChangement: (oui) => {
            état.agitation = oui;
            remetÀZéro();
        },
    });

    réglages.groupe('Surface');
    const curseurα = réglages.curseur({
        tex: '\\alpha',
        min: -180,
        max: 180,
        pas: 1,
        valeur: 0,
        unité: '°',
        aimants: [-180, -135, -90, -45, 0, 45, 90, 135, 180],
        attraction: 3,
        auChangement: (v) => {
            état.α = (v * Math.PI) / 180;
            remetÀZéro();
        },
    });
    réglages.case({
        texte: 'Cylindre balayé pendant',
        tex: '\\Delta t = 1\\ \\mathrm{s}',
        valeur: état.cylindre,
        auChangement: (oui) => {
            état.cylindre = oui;
            plan.redessine();
        },
    });

    réglages.groupe('Charge qui traverse dS');
    const expression = réglages.formule();
    const prévu = réglages.formule();
    const compté = réglages.formule();
    const détail = réglages.texte();
    détail.className = 'note';
    réglages.bouton('Recommencer le décompte', remetÀZéro);

    // -- L'animation ----------------------------------------------------------

    plan.àChaqueImage((dt) => {
        const { N, A, B } = surface();
        const liste = types();
        const probabilité = dt / TAU;
        for (const p of porteurs.liste) {
            const type = liste[p.type];
            const [vx, vy] = vitesse(type);
            let dx = vx * dt;
            let dy = vy * dt;
            if (état.agitation) {
                if (porteurs.hasard() < probabilité) porteurs.agite(p);
                dx += p.ax * dt;
                dy += p.ay * dt;
            }
            const [qx, qy] = [p.x + dx, p.y + dy];
            if (coupe(p.x, p.y, qx, qy, A[0], A[1], B[0], B[1])) {
                const sens = Math.sign(dx * N[0] + dy * N[1]);
                bilan.charge += sens * type.q;
                if (sens > 0) bilan.avant++;
                else bilan.arrière++;
                p.éclair = ÉCLAIR;
            }
            p.éclair = Math.max(0, p.éclair - dt);
            // Le domaine est périodique.
            p.x = qx - DOMAINE.largeur * Math.floor((qx + DOMAINE.largeur / 2) / DOMAINE.largeur);
            p.y = qy - DOMAINE.hauteur * Math.floor((qy + DOMAINE.hauteur / 2) / DOMAINE.hauteur);
        }
        bilan.durée += dt;

        const [jx, jy] = densité();
        const δI = (jx * N[0] + jy * N[1]) * état.dS;
        expression.écrit(
            liste.length === 1
                ? `\\vec\\jmath_\\text{élec} = n q\\,\\vec v`
                : `\\vec\\jmath_\\text{élec} = n_+ q_+ \\vec v_+ + n_- q_- \\vec v_-`,
        );
        prévu.écrit(`\\delta I = \\vec\\jmath_\\text{élec}\\cdot\\overrightarrow{\\mathrm{d}S} = ${tex(format(2).format(δI))}\\ e/\\mathrm{s}`);
        const mesuré = bilan.durée > 0 ? bilan.charge / bilan.durée : 0;
        compté.écrit(
            `\\frac{Q}{t} = \\frac{${tex(entier.format(bilan.charge))}\\ e}{${tex(format(1).format(bilan.durée))}\\ \\mathrm{s}} = ${tex(format(2).format(mesuré))}\\ e/\\mathrm{s}`,
        );
        détail.textContent = `Traversées : ${entier.format(bilan.avant)} dans le sens de dS, ${entier.format(bilan.arrière)} en sens inverse.`;
        plan.redessine();
    });
}

lance('section.animation', densitéDeCourant);
