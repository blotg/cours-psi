// La diffusion thermique (cf. barreau.js), en deux animations.
//
// « Barreau » : un barreau de 20 cm calorifugé latéralement, uniforme à
// 20 °C au départ, dont chaque extrémité est un thermostat ou calorifugée, et
// dont on règle la diffusivité. Le profil tend vers celui du régime
// stationnaire, en une durée de l'ordre de L²/D.
//
// « Œufs » : un œuf, modélisé par une boule, plongé dans l'eau bouillante ; il
// est cuit dur quand son centre atteint 70 °C. La durée de cuisson est
// proportionnelle au carré du diamètre : c'est la situation déclenchante du
// chapitre (caille, poule, autruche).
//
// Le temps affiché est le temps réel ; l'animation est accélérée d'un facteur
// que l'on choisit, et que le panneau affiche.

import { Graphe } from '#animations/graphe.js';
import { COULEURS } from '#animations/objets.js';
import { cadre, lance } from '#animations/page.js';
import { Plan, chemin } from '#animations/plan.js';
import { Réglages } from '#animations/reglages.js';
import { Barreau, Boule, couleurDe, duréeAuCentre, échelleDesCouleurs, hachures, horloge } from './barreau.js';

/** La longueur du barreau, en mètres. */
const L = 0.2;

/** Les facteurs d'accélération proposés. */
const VITESSES = [
    [1, '\\times 1'],
    [10, '\\times 10'],
    [100, '\\times 100'],
    [1000, '\\times 1\\,000'],
];

const EXPOSANTS = '⁰¹²³⁴⁵⁶⁷⁸⁹';
/** Un nombre en notation scientifique, à deux chiffres : « 1,6·10⁻⁵ ». */
function scientifique(x) {
    const e = Math.floor(Math.log10(x) + 1e-9);
    let m = Number((x / 10 ** e).toFixed(1));
    let k = e;
    if (m >= 10) [m, k] = [m / 10, e + 1];
    const puissance = String(k).replace('-', '⁻').replace(/\d/g, (c) => EXPOSANTS[c]);
    return `${m.toLocaleString('fr-FR')}·10${puissance}`;
}

/** Une durée en LaTeX, arrondie : « 43 min », « 3 h ». */
function durée(s) {
    if (s < 120) return `${Math.round(s)}\\,\\text{s}`;
    if (s < 7200) return `${Math.round(s / 60)}\\,\\text{min}`;
    return `${Math.round(s / 3600)}\\,\\text{h}`;
}

/** Des graduations rondes de 0 à `max` : au plus `n` intervalles. */
function pasRond(max, n = 6) {
    const brut = max / n;
    const p = 10 ** Math.floor(Math.log10(brut));
    return [1, 2, 5, 10].map((k) => k * p).find((s) => s >= brut - 1e-12);
}

/**
 * Les couleurs d'un barreau, du point `a` (x = 0) au point `b` (x = L), en
 * pixels : un dégradé dont chaque maille est un arrêt. Peintes maille par
 * maille, les couleurs laissaient voir de fines rayures entre deux mailles.
 */
function dégradé(c, barreau, a, b) {
    const g = c.createLinearGradient(...a, ...b);
    for (const [x, T] of barreau.profil()) g.addColorStop(x / barreau.L, couleurDe(T));
    return g;
}

/** Pause et relance, dans la barre sous la vue. */
function boutons(plan, { relance }) {
    const état = { pause: false };
    const pause = plan.bouton('Pause', () => {
        état.pause = !état.pause;
        pause.textContent = état.pause ? 'Reprendre' : 'Pause';
    });
    plan.bouton('Relancer', () => {
        relance();
        état.pause = false;
        pause.textContent = 'Pause';
    });
    return état;
}

/** Le groupe « Temps » du panneau : l'horloge et la vitesse de l'animation. */
function temps(réglages, état) {
    réglages.groupe('Temps');
    const formule = réglages.formule();
    réglages.texte('Animation accélérée :');
    réglages.choix({ options: VITESSES, valeur: état.vitesse, auChangement: (v) => (état.vitesse = Number(v)) });
    return formule;
}

// -- Le barreau -----------------------------------------------------------------

/** La température de départ, uniforme. */
const T_DÉPART = 20;

function barreau(section) {
    const { vue, réglages: panneau } = cadre(section);
    // L'acier de l'application du cours : λ = 50 W/m/K, μ = 8·10³ kg/m³,
    // c = 4·10² J/K/kg.
    const barre = new Barreau({ longueur: L, D: 50 / (8e3 * 4e2), mailles: 100 });
    barre.gauche.T = 100;
    barre.droite.T = 20;
    const état = { vitesse: 100 };
    const relance = () => barre.remplit(() => T_DÉPART);
    relance();

    // -- La vue : le barreau, aligné sur l'axe des x du graphique ------------
    //
    // Le graphique a des marges de 10 % de part et d'autre : le barreau
    // (20 cm) occupe donc les 80 % du milieu d'une vue large de 25 cm, et
    // chaque abscisse tombe à l'aplomb de la même abscisse du graphique.

    const plan = new Plan(vue, { rapport: 25 / 6.5, étendue: 25, centre: [10, 0.4] });
    const nomGauche = plan.étiquette('T_1');
    const nomDroite = plan.étiquette('T_2');
    const lecture = boutons(plan, { relance });

    const h = 0.8; // demi-épaisseur du barreau, en cm
    const isolant = 0.6;
    plan.dessine((c) => {
        // L'isolant latéral.
        hachures(c, plan.vers(0, h), plan.vers(20, h + isolant));
        hachures(c, plan.vers(0, -h), plan.vers(20, -h - isolant));
        // Le barreau, d'un seul dégradé.
        const [, haut] = plan.vers(0, h);
        const [, bas] = plan.vers(0, -h);
        c.fillStyle = dégradé(c, barre, plan.vers(0, 0), plan.vers(20, 0));
        c.fillRect(plan.X(0), haut, plan.X(20) - plan.X(0), bas - haut);
        chemin(c, [plan.vers(0, h), plan.vers(20, h), plan.vers(20, -h), plan.vers(0, -h)], {
            couleur: COULEURS.gris,
            épaisseur: 1,
            fermé: true,
        });
        // Les extrémités.
        for (const [bout, x, sens, nom] of [
            [barre.gauche, 0, -1, nomGauche],
            [barre.droite, 20, 1, nomDroite],
        ]) {
            if (bout.thermostat) {
                const a = plan.vers(x, 1.8);
                const b = plan.vers(x + sens * 2.2, -1.8);
                c.fillStyle = couleurDe(bout.T);
                c.fillRect(Math.min(a[0], b[0]), a[1], Math.abs(b[0] - a[0]), b[1] - a[1]);
                chemin(c, [a, [b[0], a[1]], b, [a[0], b[1]]], { couleur: '#333', épaisseur: 1.2, fermé: true });
                nom.place(x + sens * 1.1, 2.5).montre(true);
            } else {
                hachures(c, plan.vers(x, h + isolant), plan.vers(x + sens * isolant, -h - isolant));
                nom.montre(false);
            }
        }
    });

    // -- Le graphique ---------------------------------------------------------

    const graphique = new Graphe({
        x: { min: 0, max: 20, nom: 'x\\ (\\text{cm})', graduations: [0, 5, 10, 15, 20] },
        y: { min: 0, max: 105, nom: 'T\\ (^\\circ\\text{C})', graduations: [0, 20, 40, 60, 80, 100] },
        largeur: 640,
        hauteur: 300,
        marges: { gauche: 64, droite: 64, haut: 26, bas: 24 },
        grand: true,
    });
    // Sans marge de côté : ses abscisses tombent sous celles du barreau.
    graphique.élément.style.margin = '0.6rem 0';
    vue.insertBefore(graphique.élément, plan.barre);
    const courbeFinale = graphique.courbe({ couleur: COULEURS.gris, épaisseur: 1.5, pointillés: true });
    const courbe = graphique.courbe({ couleur: COULEURS.noir, épaisseur: 2.5 });
    const enCm = (points) => points.map(([x, T]) => [x * 100, T]);

    // -- Les réglages ---------------------------------------------------------

    const réglages = new Réglages(panneau);
    for (const [bout, intitulé, nom] of [
        [barre.gauche, 'Extrémité gauche', 'T_1'],
        [barre.droite, 'Extrémité droite', 'T_2'],
    ]) {
        réglages.groupe(intitulé);
        let curseur;
        réglages.choix({
            options: [
                ['thermostat', '\\text{thermostat}'],
                ['calorifugée', '\\text{calorifugée}'],
            ],
            valeur: 'thermostat',
            auChangement: (v) => {
                bout.thermostat = v === 'thermostat';
                curseur.montre(bout.thermostat);
            },
        });
        curseur = réglages.curseur({
            tex: nom,
            min: 0,
            max: 100,
            pas: 1,
            valeur: bout.T,
            unité: ' °C',
            auChangement: (v) => (bout.T = v),
        });
    }

    // La diffusivité, sur une échelle logarithmique : du bois (10⁻⁷ m²/s)
    // au cuivre (10⁻⁴ m²/s).
    réglages.groupe('Diffusivité thermique (m²/s)');
    let caractéristique;
    réglages.curseur({
        tex: 'D',
        min: -7,
        max: -3.7,
        pas: 0.01,
        valeur: Math.log10(barre.D),
        formate: (v) => scientifique(10 ** v),
        auChangement: (v) => {
            barre.D = 10 ** v;
            caractéristique.écrit(`\\tau = \\frac{L^2}{D} \\approx ${durée((L * L) / barre.D)}`);
        },
    });
    caractéristique = réglages.formule(`\\tau = \\frac{L^2}{D} \\approx ${durée((L * L) / barre.D)}`);

    réglages.groupe('Afficher');
    réglages.case({
        texte: 'Régime stationnaire',
        couleur: COULEURS.gris,
        auChangement: (oui) => courbeFinale.montre(oui),
    });

    const horlogeAffichée = temps(réglages, état);

    // -- L'animation ----------------------------------------------------------

    plan.àChaqueImage((dt) => {
        if (!lecture.pause) barre.avance(dt * état.vitesse);
        courbe.place(enCm(barre.profil()));
        courbeFinale.place(enCm(barre.stationnaire()));
        horlogeAffichée.écrit(`t = ${horloge(barre.temps)}`);
        plan.redessine();
    });
}

// -- Les œufs -------------------------------------------------------------------

/** L'œuf : une boule d'eau, ou presque. Avec cette diffusivité et une cuisson
 *  à 70 °C au centre, un œuf de poule de 60 g (une boule de 4,7 cm de
 *  diamètre) cuit dur en 10 min, un œuf de caille en 3 min. */
const ŒUF = { D: 1.5e-7, bain: 100, départ: 20, cuit: 70 };

/** Les diamètres des boules de même volume que les œufs de la situation
 *  déclenchante (10 g, 60 g, 1,4 kg), en cm. */
const ŒUFS = [
    [2.6, 'caille'],
    [4.7, 'poule'],
    [13.5, 'autruche'],
];

/** Le plus gros diamètre, en cm, et la plus longue cuisson, en minutes. */
const D_MAX = 16;

function œufs(section) {
    const { vue, réglages: panneau } = cadre(section);
    const état = { d: 4.7, vitesse: 100 };
    const cuisson = (d) => duréeAuCentre({ R: d / 200, D: ŒUF.D, bain: ŒUF.bain, départ: ŒUF.départ, T: ŒUF.cuit });
    let boule;
    let relevé = [];
    // La fenêtre du graphique de T au centre, en secondes : une fois et demie
    // la cuisson, arrondie.
    let fenêtre = 0;

    // -- La vue et les deux graphiques ---------------------------------------

    const rangée = document.createElement('div');
    Object.assign(rangée.style, {
        display: 'grid',
        gridTemplateColumns: 'minmax(0, 1fr) minmax(0, 1fr)',
        alignItems: 'center',
        gap: '0.4rem',
    });
    const support = document.createElement('div');
    const colonne = document.createElement('div');
    rangée.append(support, colonne);
    vue.append(rangée);

    const plan = new Plan(support, { rapport: 1, étendue: 18, centre: [0, 0] });
    vue.append(plan.barre);
    const nomDeLŒuf = plan.étiquette('', { taille: '0.95rem', couleur: '#fff' });

    const auCentre = new Graphe({
        x: { min: 0, max: 1, nom: 't\\ (\\text{min})' },
        y: { min: 0, max: 105, nom: 'T_\\text{centre}\\ (^\\circ\\text{C})', graduations: [0, 20, 40, ŒUF.cuit, 100] },
        largeur: 330,
        hauteur: 170,
        marges: { gauche: 40, droite: 46, haut: 22, bas: 20 },
        coupe: true,
    });
    const selonD = new Graphe({
        x: { min: 0, max: D_MAX, nom: 'd\\ (\\text{cm})', graduations: [0, ...ŒUFS.map(([d]) => d)] },
        y: { min: 0, max: 130, nom: 't_\\text{cuisson}\\ (\\text{min})', graduations: [0, 30, 60, 90, 120] },
        largeur: 330,
        hauteur: 170,
        marges: { gauche: 40, droite: 46, haut: 22, bas: 20 },
    });
    for (const g of [auCentre, selonD]) colonne.append(g.élément);

    // La température de cuisson.
    auCentre.courbe({ couleur: COULEURS.gris, épaisseur: 1, pointillés: true }).place([
        [0, ŒUF.cuit],
        [1, ŒUF.cuit],
    ]);
    const courbeAuCentre = auCentre.courbe({ couleur: COULEURS.noir, épaisseur: 2 });
    const pointAuCentre = auCentre.point({ couleur: COULEURS.noir, rayon: 3.5 });

    selonD.trace((d) => cuisson(d) / 60, { couleur: COULEURS.noir, épaisseur: 2 });
    const pointActuel = selonD.point({ couleur: COULEURS.vermillon, rayon: 5 });

    const relance = () => {
        boule = new Boule({ rayon: état.d / 200, D: ŒUF.D, bain: ŒUF.bain, départ: ŒUF.départ });
        relevé = [[0, ŒUF.départ]];
        // La fenêtre et ses graduations, en minutes rondes.
        const minutes = (1.5 * cuisson(état.d)) / 60;
        const pas = pasRond(minutes, 5);
        const max = Math.ceil(minutes / pas) * pas;
        fenêtre = max * 60;
        const graduations = [];
        for (let k = 0; k * pas <= max + 1e-9; k++) {
            const v = Number((k * pas).toPrecision(6));
            graduations.push([v / max, v.toLocaleString('fr-FR').replace(',', '{,}')]);
        }
        auCentre.grilleX.place(graduations);
        pointActuel.place(état.d, cuisson(état.d) / 60);
        const nom = ŒUFS.find(([d]) => Math.abs(d - état.d) < 1e-6);
        nomDeLŒuf.écrit(nom ? `\\text{œuf de ${nom[1]}}` : '').place(0, 7.8);
    };
    const lecture = boutons(plan, { relance });
    relance();

    plan.dessine((c) => {
        // L'eau bouillante, dans la couleur de sa température.
        c.fillStyle = couleurDe(ŒUF.bain);
        c.fillRect(0, 0, plan.largeur, plan.hauteur);
        // La boule, d'un dégradé radial.
        const [cx, cy] = plan.vers(0, 0);
        const R = plan.long(état.d / 2);
        const g = c.createRadialGradient(cx, cy, 0, cx, cy, R);
        for (const [r, T] of boule.profil()) g.addColorStop(r / boule.R, couleurDe(T));
        c.beginPath();
        c.arc(cx, cy, R, 0, 2 * Math.PI);
        c.fillStyle = g;
        c.fill();
        Object.assign(c, { strokeStyle: COULEURS.noir, lineWidth: 3 });
        c.stroke();
    });

    // -- Les réglages ---------------------------------------------------------

    const réglages = new Réglages(panneau);
    réglages.groupe('Œuf');
    réglages.curseur({
        tex: 'd',
        min: 1,
        max: D_MAX,
        pas: 0.1,
        valeur: état.d,
        unité: ' cm',
        aimants: ŒUFS.map(([d]) => d),
        repères: ŒUFS.map(([d]) => d),
        attraction: 0.3,
        auChangement: (v) => {
            état.d = v;
            relance();
        },
    });

    réglages.groupe('Température');
    réglages.ajoute(échelleDesCouleurs());

    const horlogeAffichée = temps(réglages, état);

    // -- L'animation ----------------------------------------------------------

    plan.àChaqueImage((dt) => {
        const restant = fenêtre - boule.temps;
        if (!lecture.pause && restant > 0) {
            boule.avance(Math.min(dt * état.vitesse, restant));
            relevé.push([boule.temps / fenêtre, boule.centre]);
        }
        courbeAuCentre.place(relevé);
        pointAuCentre.place(...relevé.at(-1));
        horlogeAffichée.écrit(`t = ${horloge(boule.temps)}`);
        plan.redessine();
    });
}

lance('section.animation[data-animation="barreau"]', barreau);
lance('section.animation[data-animation="oeufs"]', œufs);
