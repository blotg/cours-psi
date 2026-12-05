// Le modèle de Drude : des électrons agités, des chocs au hasard, et la
// vitesse d'ensemble qui naît quand on applique un champ électrique.
//
// Chaque électron subit un choc avec la probabilité dt/τ pendant dt (comme
// dans l'exercice « Bruit thermique ») : il repart alors avec une vitesse
// d'agitation tirée au hasard, de direction quelconque. Entre deux chocs, il
// n'est soumis qu'à la force −eE : il décrit une parabole. La moyenne des
// vitesses, nulle sans champ, tend vers −eEτ/m_e, comme la vitesse d'un
// électron soumis à la force de frottement fluide −m_e v/τ : le graphique
// trace l'une et l'autre.
//
// Les ions du réseau ne sont pas dessinés (demande de l'utilisateur) : dans le
// modèle, l'instant d'un choc est tiré au hasard, pas calculé sur des
// obstacles. Les longueurs se comptent dans une unité arbitraire d, et la vue
// est ralentie : τ se compte en secondes au lieu de 10⁻¹⁴ s. Surtout, le champ est énormément
// exagéré : la vitesse d'ensemble atteint ici une fraction notable de la
// vitesse d'agitation v₀, quand dans un fil de cuivre elle en est environ
// 10⁻¹⁰.

import { Graphe } from '#animations/graphe.js';
import { COULEURS } from '#animations/objets.js';
import { cadre, lance } from '#animations/page.js';
import { Plan, chemin, disque, flèche } from '#animations/plan.js';
import { Réglages } from '#animations/reglages.js';

/** La vue, en unités d, et le domaine périodique, deux fois plus grand dans chaque direction. */
const VUE = { largeur: 24, hauteur: 13 };
const DOMAINE = { largeur: 2 * VUE.largeur, hauteur: 2 * VUE.hauteur };

/** Le nombre d'électrons : un par d², en moyenne. */
const N = DOMAINE.largeur * DOMAINE.hauteur;

/** La vitesse d'agitation (quadratique moyenne), en d/s. */
const V0 = 2;

/** L'accélération eE/m_e pour le plus fort des champs, en d/s². */
const A_MAX = 0.5;

/** La fenêtre du graphique, en secondes. */
const FENÊTRE = 20;

/** La durée de la trace de l'électron suivi, en secondes. */
const TRACE = 8;

/** Un générateur pseudo-aléatoire (xorshift32), de graine fixe. */
function générateur(graine = 0x85ebca6b) {
    let état = graine;
    return () => {
        état ^= état << 13;
        état ^= état >>> 17;
        état ^= état << 5;
        return (état >>> 0) / 4294967296;
    };
}

class Électrons {
    constructor() {
        this.x = new Float64Array(N);
        this.y = new Float64Array(N);
        this.vx = new Float64Array(N);
        this.vy = new Float64Array(N);
        this.hasard = générateur();
        for (let i = 0; i < N; i++) {
            this.x[i] = (this.hasard() - 0.5) * DOMAINE.largeur;
            this.y[i] = (this.hasard() - 0.5) * DOMAINE.hauteur;
            this.choc(i);
        }
    }

    gauss() {
        const u = 1 - this.hasard();
        return Math.sqrt(-2 * Math.log(u)) * Math.cos(2 * Math.PI * this.hasard());
    }

    /** Un choc : une vitesse d'agitation au hasard, sans mémoire de la précédente. */
    choc(i) {
        const s = V0 / Math.SQRT2;
        this.vx[i] = s * this.gauss();
        this.vy[i] = s * this.gauss();
    }

    /**
     * Un pas de durée dt, sous l'accélération a (selon x) ; `surChoc(i)`
     * est prévenu de chaque choc.
     */
    avance(dt, τ, a, surChoc) {
        const { x, y, vx, vy } = this;
        const p = dt / τ;
        for (let i = 0; i < N; i++) {
            if (this.hasard() < p) {
                this.choc(i);
                surChoc?.(i);
            }
            const dx = vx[i] * dt + 0.5 * a * dt * dt;
            vx[i] += a * dt;
            x[i] += dx;
            y[i] += vy[i] * dt;
            if (x[i] < -DOMAINE.largeur / 2) x[i] += DOMAINE.largeur;
            else if (x[i] >= DOMAINE.largeur / 2) x[i] -= DOMAINE.largeur;
            if (y[i] < -DOMAINE.hauteur / 2) y[i] += DOMAINE.hauteur;
            else if (y[i] >= DOMAINE.hauteur / 2) y[i] -= DOMAINE.hauteur;
        }
    }

    /** La moyenne des vitesses selon x. */
    get moyenne() {
        let somme = 0;
        for (let i = 0; i < N; i++) somme += this.vx[i];
        return somme / N;
    }
}

const format = (chiffres) => new Intl.NumberFormat('fr-FR', { minimumFractionDigits: chiffres, maximumFractionDigits: chiffres });
/** Un nombre à la française, lisible par KaTeX : la virgule décimale
 *  avant les espaces des milliers, dont le \, contient une virgule. */
const tex = (texte) => texte.replace('−', '-').replace(',', '{,}').replace(/[\u00a0\u202f ]/g, '\\,');

/** Des graduations du temps aux multiples de τ : au plus sept. */
function graduationsDuTemps(τ) {
    const pas = [1, 2, 5, 10, 20, 50, 100].find((k) => FENÊTRE / (k * τ) <= 7) ?? 100;
    const liste = [[0, '0']];
    for (let k = pas; k * τ <= FENÊTRE + 1e-9; k += pas) liste.push([k * τ, k === 1 ? '\\tau' : `${k}\\tau`]);
    return liste;
}

function drude(section) {
    const { vue, réglages: panneau } = cadre(section);
    const électrons = new Électrons();
    const état = { E: 0.8, τ: 0.6, appliqué: true, suivi: 0 };
    const accélération = () => (état.appliqué ? -A_MAX * état.E : 0);
    const vLim = () => accélération() * état.τ;

    // -- La vue ---------------------------------------------------------------

    const plan = new Plan(vue, {
        rapport: VUE.largeur / VUE.hauteur,
        étendue: VUE.largeur,
        aide: 'En noir, un électron suivi et sa trajectoire ; les cercles marquent ses chocs.',
    });
    const nomE = plan.étiquette('\\vec E', { couleur: COULEURS.vert });

    // L'électron suivi : ses positions récentes, coupées là où il passe d'un
    // bord à l'autre, et ses chocs.
    let trace = [];
    let chocs = [];
    let temps = 0;
    const choisitUnÉlectron = () => {
        // Le plus proche du centre de la vue.
        let meilleur = 0;
        let distance = Infinity;
        for (let i = 0; i < N; i++) {
            const d = Math.hypot(électrons.x[i], électrons.y[i]);
            if (d < distance) [meilleur, distance] = [i, d];
        }
        état.suivi = meilleur;
        trace = [];
        chocs = [];
    };
    choisitUnÉlectron();

    plan.dessine((c) => {
        const { x0, x1, y0, y1 } = plan.cadre();
        // Les électrons, d'un seul chemin.
        const { x, y } = électrons;
        const r = 2.6;
        c.beginPath();
        for (let i = 0; i < N; i++) {
            if (x[i] < x0 || x[i] > x1 || y[i] < y0 || y[i] > y1) continue;
            const [px, py] = plan.vers(x[i], y[i]);
            c.moveTo(px + r, py);
            c.arc(px, py, r, 0, 2 * Math.PI);
        }
        c.fillStyle = COULEURS.bleu;
        c.fill();

        // L'électron suivi.
        let morceau = [];
        for (const point of trace) {
            if (point === null) {
                chemin(c, morceau, { couleur: COULEURS.noir, épaisseur: 1.5 });
                morceau = [];
            } else morceau.push(plan.vers(point[0], point[1]));
        }
        chemin(c, morceau, { couleur: COULEURS.noir, épaisseur: 1.5 });
        for (const [cx, cy] of chocs) disque(c, plan.vers(cx, cy), 4, { couleur: '#fff', bord: COULEURS.noir, épaisseur: 1.3 });
        disque(c, plan.vers(x[état.suivi], y[état.suivi]), 5, { couleur: COULEURS.noir });

        // Le champ, dans un coin.
        // Le champ, dans un coin, vers la droite ou vers la gauche selon son
        // signe, centré sur le même point.
        if (état.appliqué && état.E !== 0) {
            const sens = Math.sign(état.E);
            const longueur = 1 + 1.5 * Math.abs(état.E);
            const centre = [x0 + 1.9, y1 - 1.1];
            const fond = plan.vers(centre[0] - 1.65, centre[1] + 0.55);
            c.save();
            c.fillStyle = 'rgba(255, 255, 255, 0.85)';
            c.fillRect(fond[0], fond[1], plan.long(3.3), plan.long(1.1));
            c.restore();
            flèche(c, plan.vers(centre[0] - (sens * longueur) / 2, centre[1]), [sens, 0], plan.long(longueur), {
                couleur: COULEURS.vert,
                épaisseur: 3,
                tête: 10,
            });
            nomE.place(centre[0], centre[1], [0, -14]).montre(true);
        } else nomE.montre(false);
    });

    // -- Le graphique ---------------------------------------------------------

    // La description du graphique, juste au-dessus de lui.
    const explication = section.querySelector(':scope > p');
    if (explication) {
        explication.style.margin = '0.8rem 0.8rem 0';
        vue.append(explication);
    }

    const graphique = new Graphe({
        x: { min: 0, max: FENÊTRE, nom: 't', graduations: graduationsDuTemps(état.τ) },
        y: { min: -0.6, max: 0.8, nom: '\\langle v_x\\rangle', graduations: [[0, '0']] },
        largeur: 640,
        hauteur: 300,
        marges: { gauche: 64, droite: 20, haut: 26, bas: 24 },
        grand: true,
        coupe: true,
    });
    vue.append(graphique.élément);
    const mesurée = graphique.courbe({ couleur: COULEURS.noir, épaisseur: 1.5 });
    const modèle = graphique.courbe({ couleur: COULEURS.vermillon, épaisseur: 2.2, pointillés: true });
    const limite = graphique.courbe({ couleur: COULEURS.gris, épaisseur: 1, pointillés: true });
    graphique.légende('\\text{moyenne sur les électrons}', { x: 0, y: 0.74, ancre: 'gauche', couleur: COULEURS.noir, décalage: [8, 0] });
    graphique.légende('\\text{vitesse limite d’un électron soumis à un frottement fluide } -\\tfrac{m_e}{\\tau}\\vec v', {
        x: 0,
        y: 0.63,
        ancre: 'gauche',
        couleur: COULEURS.vermillon,
        décalage: [8, 0],
    });
    let points = [];
    let pointsModèle = [];
    let vModèle = 0;
    let instant = 0;

    const placeLesRepères = () => {
        const v = vLim() / V0;
        graphique.grilleX.place(graduationsDuTemps(état.τ));
        graphique.grilleY.place(Math.abs(v) > 0.04 ? [[0, '0'], [v, 'v_\\text{lim}']] : [[0, '0']]);
        limite.place([
            [0, v],
            [FENÊTRE, v],
        ]);
        limite.montre(Math.abs(v) > 0.001);
    };
    placeLesRepères();

    // -- Les réglages ---------------------------------------------------------

    const réglages = new Réglages(panneau);
    réglages.groupe('Champ électrique');
    réglages.case({
        texte: 'Champ appliqué',
        valeur: état.appliqué,
        auChangement: (oui) => {
            état.appliqué = oui;
            placeLesRepères();
            plan.redessine();
        },
    });
    réglages.curseur({
        tex: 'E',
        min: -1,
        max: 1,
        pas: 0.01,
        valeur: état.E,
        couleur: COULEURS.vert,
        aimants: [0],
        attraction: 0.02,
        formate: (v) => format(2).format(v),
        auChangement: (v) => {
            état.E = v;
            placeLesRepères();
            plan.redessine();
        },
    });
    réglages.curseur({
        tex: '\\tau',
        min: 0.1,
        max: 2,
        pas: 0.01,
        valeur: état.τ,
        unité: ' s',
        auChangement: (v) => {
            état.τ = v;
            placeLesRepères();
        },
    });
    const noteChamp = réglages.texte(
        'E en unité arbitraire. Animation ralentie : dans le cuivre, τ ≈ 2,5·10⁻¹⁴ s.',
    );
    noteChamp.className = 'note';

    réglages.groupe('Vitesse d’ensemble');
    const théorie = réglages.formule();
    const mesure = réglages.formule();

    // -- L'animation ----------------------------------------------------------

    // La moyenne affichée dans le panneau se lisse sur une demi-seconde.
    let lissée = 0;
    plan.àChaqueImage((dt) => {
        const a = accélération();
        // Des sous-pas assez courts pour que la probabilité dt/τ reste petite.
        const n = Math.max(1, Math.ceil(dt / (0.04 * état.τ)));
        for (let k = 0; k < n; k++) {
            const h = dt / n;
            électrons.avance(h, état.τ, a, (i) => {
                if (i !== état.suivi) return;
                chocs.push([électrons.x[i], électrons.y[i], temps]);
            });
            temps += h;
            // La vitesse du modèle à frottement fluide, exactement.
            vModèle = a * état.τ + (vModèle - a * état.τ) * Math.exp(-h / état.τ);
        }

        // La trace de l'électron suivi.
        const i = état.suivi;
        const dernier = trace[trace.length - 1];
        const ici = [électrons.x[i], électrons.y[i], temps];
        if (dernier && Math.hypot(ici[0] - dernier[0], ici[1] - dernier[1]) > VUE.largeur / 4) trace.push(null);
        trace.push(ici);
        while (trace.length && (trace[0] === null || trace[0][2] < temps - TRACE)) trace.shift();
        while (chocs.length && chocs[0][2] < temps - TRACE) chocs.shift();
        // Sorti de la vue : on en suit un autre.
        if (Math.abs(ici[0]) > VUE.largeur / 2 || Math.abs(ici[1]) > VUE.hauteur / 2) choisitUnÉlectron();

        // Le graphique, en balayage : arrivé au bout, il repart de zéro.
        const moyenne = électrons.moyenne;
        instant += dt;
        if (instant > FENÊTRE) {
            instant = 0;
            points = [];
            pointsModèle = [];
        }
        points.push([instant, moyenne / V0]);
        pointsModèle.push([instant, vModèle / V0]);
        mesurée.place(points);
        modèle.place(pointsModèle);

        lissée += (moyenne - lissée) * Math.min(1, dt / 0.5);
        théorie.écrit(`v_\\text{lim} = -\\frac{e\\tau}{m_e}E = ${tex(format(2).format(vLim() / V0))}\\,v_0`);
        mesure.écrit(`\\langle v_x\\rangle = ${tex(format(2).format(lissée / V0))}\\,v_0`);
        plan.redessine();
    });
}

lance('section.animation', drude);
