// L'étalement d'une tache gaussienne dans un milieu plan : son écart-type suit
// σ² = σ₀² + 2Dt. Le dessin est le même dans un gaz, un liquide ou un gel :
// seule la durée change, de quelques secondes à un jour.
//
// Le temps réel par défaut, et une accélération au choix (demande de
// l'utilisateur) : dans l'eau, en temps réel, on ne voit rien bouger.

import { Graphe } from '#animations/graphe.js';
import { COULEURS } from '#animations/objets.js';
import { cadre, lance } from '#animations/page.js';
import { Plan, chemin } from '#animations/plan.js';
import { Réglages } from '#animations/reglages.js';
import { lecture, nombre, puissance } from './commun.js';

/** Le bleu du colorant, en « r, g, b ». */
const COLORANT = '0, 114, 178';

/** Les milieux : D en m²/s, et la première durée du graphique, en secondes. */
const MILIEUX = {
    gaz: { D: 1e-5, tex: puissance(1, -5), durée: 5 },
    eau: { D: 1e-9, tex: puissance(1, -9), durée: 14 * 3600 },
    gel: { D: 5e-10, tex: puissance(5, -10), durée: 28 * 3600 },
};

/** Les unités de l'axe des temps : la plus grande durée qu'elles graduent, leur
 *  valeur et leur nom. */
const UNITÉS = [
    [120, 1, '\\mathrm{s}'],
    [7200, 60, '\\mathrm{min}'],
    [2 * 86400, 3600, '\\mathrm{h}'],
    [Infinity, 86400, '\\mathrm{j}'],
];

/** Des valeurs rondes de 0 à `max`, en `n` intervalles au plus. */
function rondes(max, n) {
    const p = 10 ** Math.floor(Math.log10(max / n));
    const pas = [1, 2, 5, 10].map((k) => k * p).find((v) => v >= max / n - 1e-12);
    return Array.from({ length: Math.floor(max / pas + 1e-9) + 1 }, (_, k) => Number((k * pas).toPrecision(6)));
}

/** L'écart-type de la tache au départ, en mètres. */
const SIGMA_0 = 3e-4;

/** Une longueur en mètres, en LaTeX : en mm, puis en cm, puis en m. */
function écritLongueur(l) {
    if (l < 0.1) return `${nombre(l * 1000, 1)}\\ \\mathrm{mm}`;
    if (l < 1) return `${nombre(l * 100, 1)}\\ \\mathrm{cm}`;
    return `${nombre(l, 1)}\\ \\mathrm{m}`;
}

/** Une durée en secondes, en LaTeX : « 2,57 s », « 12 min 05 s », « 4 h 05 min ». */
function écritDurée(s) {
    if (s < 60) return `${nombre(Math.floor(s * 100) / 100, 2)}\\ \\mathrm{s}`;
    const deux = (v) => String(Math.floor(v)).padStart(2, '0');
    if (s >= 86400) return `${nombre(Math.floor(s / 86400))}\\ \\mathrm{j}\\ ${deux((s % 86400) / 3600)}\\ \\mathrm{h}`;
    if (s < 3600) return `${Math.floor(s / 60)}\\ \\mathrm{min}\\ ${deux(s % 60)}\\ \\mathrm{s}`;
    return `${Math.floor(s / 3600)}\\ \\mathrm{h}\\ ${deux((s % 3600) / 60)}\\ \\mathrm{min}`;
}

function étalement(section) {
    const { vue, réglages: panneau } = cadre(section);
    const état = { milieu: MILIEUX.gaz, t: 0, accélération: 1 };
    const sigma = (t) => Math.sqrt(SIGMA_0 ** 2 + 2 * état.milieu.D * t);

    // La vue, en centimètres.
    const plan = new Plan(vue, { rapport: 2.1, étendue: 9, centre: [0, 0] });
    const nomSigma = plan.étiquette('\\sigma', { couleur: COULEURS.vermillon });
    Object.assign(nomSigma.élément.style, { background: 'rgba(255, 255, 255, 0.85)', padding: '0 3px', borderRadius: '3px' });

    plan.dessine((c) => {
        const s = sigma(état.t) * 100;
        const [cx, cy] = plan.vers(0, 0);
        const portée = 4.5 * s;
        const dégradé = c.createRadialGradient(cx, cy, 0, cx, cy, plan.long(portée));
        // La quantité de colorant se conserve : l'absorbance au centre décroit
        // comme 1/σ², et la couleur suit la loi de Beer-Lambert.
        for (let i = 0; i <= 60; i++) {
            const r = i / 60;
            const absorbance = (0.9 / (s * s)) * Math.exp(-((r * portée) ** 2) / (2 * s * s));
            dégradé.addColorStop(r, `rgba(${COLORANT}, ${(1 - Math.exp(-absorbance)).toFixed(4)})`);
        }
        c.fillStyle = dégradé;
        c.fillRect(0, 0, plan.largeur, plan.hauteur);
        c.save();
        c.beginPath();
        c.arc(cx, cy, plan.long(s), 0, 2 * Math.PI);
        Object.assign(c, { strokeStyle: COULEURS.vermillon, lineWidth: 2 });
        c.setLineDash([6, 4]);
        c.stroke();
        c.restore();
        chemin(c, [plan.vers(0, 0), plan.vers(s, 0)], { couleur: COULEURS.vermillon, épaisseur: 2 });
        nomSigma.place(s, 0, [16, 0]);
    });

    // Les axes comptent en fractions de la fenêtre, qui s'élargit quand le temps
    // la dépasse : durée × 4 et largeur × 2, si bien que la courbe garde sa forme.
    const graphique = new Graphe({
        x: { min: 0, max: 1, nom: 't' },
        y: { min: 0, max: 1, nom: '\\sigma\\ (\\mathrm{mm})', couleur: COULEURS.vermillon },
        largeur: 640,
        hauteur: 230,
        marges: { gauche: 70, droite: 40, haut: 28, bas: 24 },
        grand: true,
    });
    vue.insertBefore(graphique.élément, plan.barre);
    const fenêtre = { t: 1, sigma: 1 };
    const cadreLeGraphique = (t, largeur) => {
        Object.assign(fenêtre, { t, sigma: largeur });
        const [, unité, nom] = UNITÉS.find(([max]) => t <= max);
        graphique.grilleX.place(
            rondes(t / unité, 5).map((v) => [
                (v * unité) / t,
                `${v.toLocaleString('fr-FR').replace(',', '{,}').replace(/[\u00a0\u202f ]/g, '\\,')}${v ? `\\,${nom}` : ''}`,
            ]),
        );
        graphique.grilleY.place(rondes(largeur, 3).map((v) => [v / largeur, nombre(v)]));
    };
    const courbe = graphique.courbe({ couleur: COULEURS.vermillon, épaisseur: 2.5 });
    const point = graphique.point({ couleur: COULEURS.vermillon, rayon: 5 });

    const réglages = new Réglages(panneau);
    réglages.groupe('Milieu');
    let coefficient;
    const relance = () => {
        état.t = 0;
        cadreLeGraphique(état.milieu.durée, 11);
    };
    const change = () => {
        coefficient.écrit(`D = ${état.milieu.tex}\\ \\mathrm{m^2/s}`);
        relance();
    };
    réglages.choix({
        options: [['gaz', '\\text{gaz}'], ['eau', '\\text{eau}'], ['gel', '\\text{gel}']],
        valeur: 'gaz',
        auChangement: (v) => {
            état.milieu = MILIEUX[v];
            change();
            lit.met(false);
        },
    });
    coefficient = réglages.formule();
    réglages.groupe('Largeur de la tache');
    réglages.formule('\\sigma \\approx \\sqrt{2Dt}');
    const largeur = réglages.formule();
    réglages.groupe('Temps');
    const horloge = réglages.formule();
    réglages.groupe('Accélération du temps');
    réglages.choix({
        options: [1, 10, 100, 1000, 10000].map((k) => [k, `\\times ${nombre(k)}`]),
        valeur: 1,
        auChangement: (k) => (état.accélération = k),
    });
    const lit = lecture(plan, relance);
    change();

    plan.àChaqueImage((dt) => {
        if (!lit.pause) état.t += dt * état.accélération;
        const { t } = état;
        if (t > fenêtre.t) {
            let k = 1;
            while (t > fenêtre.t * 4 ** k) k++;
            cadreLeGraphique(fenêtre.t * 4 ** k, fenêtre.sigma * 2 ** k);
        }
        const place = (v) => [v / fenêtre.t, (sigma(v) * 1000) / fenêtre.sigma];
        // Serrés au départ, où la courbe monte à la verticale.
        courbe.place(Array.from({ length: 101 }, (_, i) => place(t * (i / 100) ** 2)));
        point.place(...place(t));
        largeur.écrit(`\\sigma = ${écritLongueur(sigma(t))}`);
        horloge.écrit(`t = ${écritDurée(t)}`);
        plan.redessine();
    });
}

lance('section.animation', étalement);
