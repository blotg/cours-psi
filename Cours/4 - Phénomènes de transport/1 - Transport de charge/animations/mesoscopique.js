// L'échelle mésoscopique : un gaz de particules agitées, un carré de côté a
// autour d'un point M, et le rapport δN/δV en fonction de a.
//
// Trop petit, le carré ne contient que quelques particules : δN/δV saute à
// chaque entrée et à chaque sortie. Trop grand, il moyenne des régions où la
// densité n'est pas la même, et finit par donner la densité moyenne de tout
// le récipient. Entre les deux, le palier : la densité particulaire n(M).
//
// Pour que la densité varie d'un point à l'autre sans que l'agitation
// l'uniformise, les particules sont pesantes, comme les molécules de
// l'atmosphère : n ∝ exp(−y/H), avec H = σ²/g. Chaque particule décrit une
// parabole et rebondit sur les parois. Tirées au départ selon cette loi de
// Boltzmann (positions exponentielles, vitesses gaussiennes), elles y
// restent : la répartition est stationnaire. Sans pesanteur, elle est
// uniforme.
//
// Les longueurs se comptent en hauteur L du récipient.

import { Graphe } from '#animations/graphe.js';
import { COULEURS } from '#animations/objets.js';
import { cadre, lance } from '#animations/page.js';
import { Plan, chemin, disque } from '#animations/plan.js';
import { Réglages } from '#animations/reglages.js';

/** Le récipient : largeur et hauteur, en L. */
const LARGEUR = 1.5;
const HAUTEUR = 1;

/** Le nombre de particules. */
const N = 30000;

/** L'écart-type de chaque composante de la vitesse, en L/s. */
const SIGMA = 0.08;

/** La hauteur caractéristique de la répartition pesante, en L. */
const H = 0.45;

/** Les côtés du carré que le graphique parcourt, en progression géométrique. */
const A_MIN = 0.004;
const A_MAX = 3;
const K = 160;
const RAISON = Math.pow(A_MAX / A_MIN, 1 / (K - 1));
const CÔTÉS = Float64Array.from({ length: K }, (_, k) => A_MIN * Math.pow(RAISON, k));

/** Un générateur pseudo-aléatoire (xorshift32), de graine fixe. */
function générateur(graine = 0x2545f491) {
    let état = graine;
    return () => {
        état ^= état << 13;
        état ^= état >>> 17;
        état ^= état << 5;
        return (état >>> 0) / 4294967296;
    };
}

/** Le gaz : positions, vitesses, et leur évolution. */
class Gaz {
    constructor() {
        this.x = new Float64Array(N);
        this.y = new Float64Array(N);
        this.vx = new Float64Array(N);
        this.vy = new Float64Array(N);
        this.dedans = new Uint8Array(N);
        this.hasard = générateur();
    }

    /** Une variable gaussienne centrée réduite (Box et Muller). */
    gauss() {
        const u = 1 - this.hasard();
        return Math.sqrt(-2 * Math.log(u)) * Math.cos(2 * Math.PI * this.hasard());
    }

    /** Tire toutes les particules selon la loi de Boltzmann. */
    remplit(pesant) {
        this.pesant = pesant;
        this.g = pesant ? (SIGMA * SIGMA) / H : 0;
        const queue = 1 - Math.exp(-HAUTEUR / H);
        for (let i = 0; i < N; i++) {
            this.x[i] = this.hasard() * LARGEUR;
            this.y[i] = pesant ? -H * Math.log(1 - this.hasard() * queue) : this.hasard() * HAUTEUR;
            this.vx[i] = SIGMA * this.gauss();
            this.vy[i] = SIGMA * this.gauss();
        }
    }

    /** La densité n(y), rapportée à la densité moyenne du récipient. */
    densité(y) {
        if (!this.pesant) return 1;
        return (HAUTEUR * Math.exp(-y / H)) / (H * (1 - Math.exp(-HAUTEUR / H)));
    }

    /** Un pas de durée dt : des paraboles, et des rebonds sur les parois. */
    avance(dt) {
        const { x, y, vx, vy, g } = this;
        for (let i = 0; i < N; i++) {
            x[i] += vx[i] * dt;
            y[i] += vy[i] * dt - 0.5 * g * dt * dt;
            vy[i] -= g * dt;
            if (x[i] < 0) {
                x[i] = -x[i];
                vx[i] = -vx[i];
            } else if (x[i] > LARGEUR) {
                x[i] = 2 * LARGEUR - x[i];
                vx[i] = -vx[i];
            }
            if (y[i] < 0) {
                y[i] = -y[i];
                vy[i] = -vy[i];
            } else if (y[i] > HAUTEUR) {
                y[i] = 2 * HAUTEUR - y[i];
                vy[i] = -vy[i];
            }
        }
    }

    /**
     * Le nombre de particules dans chacun des carrés de centre M et de côté
     * CÔTÉS[k] : un seul passage sur le gaz, chaque particule allant dans la
     * case du plus petit carré qui la contient, puis des sommes cumulées.
     */
    compte([mx, my], comptes) {
        comptes.fill(0);
        const { x, y } = this;
        const l = Math.log(RAISON);
        for (let i = 0; i < N; i++) {
            const d = 2 * Math.max(Math.abs(x[i] - mx), Math.abs(y[i] - my));
            const k = d <= A_MIN ? 0 : Math.ceil(Math.log(d / A_MIN) / l);
            if (k < K) comptes[k]++;
        }
        for (let k = 1; k < K; k++) comptes[k] += comptes[k - 1];
        return comptes;
    }

    /** Marque les particules du carré, et compte celles qui y entrent ou en sortent. */
    marque([mx, my], a) {
        const { x, y, dedans } = this;
        let entrées = 0;
        let sorties = 0;
        let compte = 0;
        for (let i = 0; i < N; i++) {
            const d = Math.abs(x[i] - mx) <= a / 2 && Math.abs(y[i] - my) <= a / 2 ? 1 : 0;
            if (d > dedans[i]) entrées++;
            if (d < dedans[i]) sorties++;
            dedans[i] = d;
            compte += d;
        }
        return { entrées, sorties, compte };
    }
}

/** L'aire du carré de centre M et de côté a qui est dans le récipient. */
function aireDedans([mx, my], a) {
    const l = Math.min(mx + a / 2, LARGEUR) - Math.max(mx - a / 2, 0);
    const h = Math.min(my + a / 2, HAUTEUR) - Math.max(my - a / 2, 0);
    return Math.max(l, 0) * Math.max(h, 0);
}

const entier = new Intl.NumberFormat('fr-FR');
const décimal = (chiffres) => new Intl.NumberFormat('fr-FR', { minimumFractionDigits: chiffres, maximumFractionDigits: chiffres });
/** Un nombre à la française, lisible par KaTeX. */
const tex = (texte) => texte.replace(/ | /g, '\\,').replace(',', '{,}');

function mésoscopique(section) {
    const { vue, réglages: panneau } = cadre(section);
    const gaz = new Gaz();
    const état = { M: [0.75, 0.15], a: 0.12, pesant: true };
    gaz.remplit(état.pesant);
    const comptes = new Float64Array(K);
    const nMoyen = N / (LARGEUR * HAUTEUR);

    // -- La vue ---------------------------------------------------------------

    const marge = 0.04;
    const plan = new Plan(vue, {
        rapport: (LARGEUR + 2 * marge) / (HAUTEUR + 2 * marge),
        étendue: LARGEUR + 2 * marge,
        centre: [LARGEUR / 2, HAUTEUR / 2],
        aide: 'Déplacer le point M ; le curseur règle le côté a du carré.',
    });
    const nomM = plan.étiquette('M', { couleur: COULEURS.noir });
    const nomA = plan.étiquette('a', { couleur: COULEURS.vermillon });

    plan.poignée({
        position: () => état.M,
        auDéplacement: (x, y) => {
            état.M = [Math.min(Math.max(x, 0), LARGEUR), Math.min(Math.max(y, 0), HAUTEUR)];
        },
    });

    plan.dessine((c) => {
        const { x, y, dedans } = gaz;
        const [mx, my] = état.M;
        const a = état.a;
        // Les particules : un pixel et demi chacune, d'un seul chemin par couleur.
        const r = 0.75;
        for (const [marquées, couleur] of [
            [0, '#8a8a8a'],
            [1, COULEURS.vermillon],
        ]) {
            c.beginPath();
            for (let i = 0; i < N; i++) {
                if (dedans[i] !== marquées) continue;
                const px = plan.X(x[i]);
                const py = plan.Y(y[i]);
                c.rect(px - r, py - r, 2 * r, 2 * r);
            }
            c.fillStyle = couleur;
            c.fill();
        }
        // Le récipient.
        chemin(
            c,
            [
                plan.vers(0, 0),
                plan.vers(LARGEUR, 0),
                plan.vers(LARGEUR, HAUTEUR),
                plan.vers(0, HAUTEUR),
            ],
            { couleur: COULEURS.noir, épaisseur: 1.5, fermé: true },
        );
        // Le carré, coupé par les parois s'il en sort.
        const x0 = Math.max(mx - a / 2, 0);
        const x1 = Math.min(mx + a / 2, LARGEUR);
        const y0 = Math.max(my - a / 2, 0);
        const y1 = Math.min(my + a / 2, HAUTEUR);
        chemin(c, [plan.vers(x0, y0), plan.vers(x1, y0), plan.vers(x1, y1), plan.vers(x0, y1)], {
            couleur: COULEURS.vermillon,
            épaisseur: 2,
            fermé: true,
        });
        disque(c, plan.vers(mx, my), 4.5, { couleur: COULEURS.noir, bord: '#fff', épaisseur: 1.5 });
        nomM.place(mx, my, [12, -12]);
        // Le nom du côté, sous le carré, ou dessus s'il touche le fond.
        const dessous = my - a / 2 > 0.06;
        nomA.place(mx, dessous ? Math.max(y0, 0) : Math.min(y1, HAUTEUR), [0, dessous ? 12 : -12]);
        nomA.montre(plan.long(a) > 14 && y1 > y0);
    });

    // -- Le graphique ---------------------------------------------------------

    const log = Math.log10;
    const graphique = new Graphe({
        x: {
            min: log(A_MIN),
            max: log(A_MAX),
            nom: 'a/L',
            graduations: [
                [-2, '10^{-2}'],
                [-1, '10^{-1}'],
                [0, '1'],
            ],
        },
        y: { min: 0, max: 3.6, nom: '\\delta N/\\delta V', graduations: [[1, '\\bar n']] },
        largeur: 640,
        hauteur: 250,
        marges: { gauche: 64, droite: 20, haut: 26, bas: 24 },
        grand: true,
        coupe: true,
    });
    vue.append(graphique.élément);
    const local = graphique.courbe({ couleur: COULEURS.bleu, épaisseur: 1.5, pointillés: true });
    const nomLocal = graphique.légende('n(M)', { ancre: 'droite', couleur: COULEURS.bleu, décalage: [-4, -10] });
    const courbe = graphique.courbe({ couleur: COULEURS.noir, épaisseur: 1.8 });
    const repère = graphique.verticale({ couleur: COULEURS.vermillon });
    const point = graphique.point({ couleur: COULEURS.vermillon, rayon: 5 });
    const points = Array.from({ length: K }, () => [0, 0]);

    // -- Les réglages ---------------------------------------------------------

    const réglages = new Réglages(panneau);
    réglages.groupe('Répartition des particules');
    réglages.choix({
        options: [
            ['pesant', '\\text{plus dense en bas}'],
            ['uniforme', '\\text{uniforme}'],
        ],
        valeur: 'pesant',
        auChangement: (v) => {
            état.pesant = v === 'pesant';
            gaz.remplit(état.pesant);
            gaz.dedans.fill(0);
        },
    });

    réglages.groupe('Carré autour de M');
    // Le curseur règle log₁₀(a/L), et affiche a.
    réglages.curseur({
        tex: 'a',
        min: log(A_MIN),
        max: log(A_MAX),
        pas: 0.01,
        valeur: log(état.a),
        couleur: COULEURS.vermillon,
        formate: (v) => {
            const a = Math.pow(10, v);
            return `${décimal(a < 0.01 ? 3 : a < 0.1 ? 3 : 2).format(a)} L`;
        },
        auChangement: (v) => {
            état.a = Math.pow(10, v);
        },
    });
    const mesure = réglages.formule();
    const flux = réglages.texte();
    flux.className = 'note';

    // -- L'animation ----------------------------------------------------------

    let seconde = 0;
    let passages = { entrées: 0, sorties: 0 };
    let affichés = null;
    plan.àChaqueImage((dt) => {
        // Le pas se découpe pour que les rebonds restent nets.
        const n = Math.ceil(dt / 0.02);
        for (let k = 0; k < n; k++) gaz.avance(dt / n);

        const { entrées, sorties, compte } = gaz.marque(état.M, état.a);
        passages.entrées += entrées;
        passages.sorties += sorties;
        seconde += dt;
        if (seconde >= 1) {
            affichés = passages;
            passages = { entrées: 0, sorties: 0 };
            seconde = 0;
        }

        gaz.compte(état.M, comptes);
        for (let k = 0; k < K; k++) {
            points[k][0] = log(CÔTÉS[k]);
            points[k][1] = comptes[k] / aireDedans(état.M, CÔTÉS[k]) / nMoyen;
        }
        courbe.place(points);
        const nM = gaz.densité(état.M[1]);
        local.place([
            [log(A_MIN), nM],
            [log(A_MAX), nM],
        ]);
        nomLocal.place(log(A_MAX), nM);
        const aire = aireDedans(état.M, état.a);
        const rapport = compte / aire / nMoyen;
        repère.place(log(état.a));
        point.place(log(état.a), Math.min(rapport, 3.6));

        mesure.écrit(
            `\\delta N = ${tex(entier.format(compte))}` +
                `\\qquad \\frac{\\delta N}{\\delta V} = ${tex(décimal(2).format(rapport))}\\,\\bar n`,
        );
        if (affichés) {
            flux.textContent = `En une seconde : ${entier.format(affichés.entrées)} particules sont entrées dans le carré, ${entier.format(affichés.sorties)} en sont sorties.`;
        }
        plan.redessine();
    });
}

lance('section.animation', mésoscopique);
