// L'échelle mésoscopique : un gaz de particules agitées, un carré de côté a
// autour d'un point M, et le rapport δN/δV en fonction de a.
//
// Trop petit, le carré ne contient que quelques particules : δN/δV saute à
// chaque entrée et à chaque sortie. Trop grand, il moyenne des régions où la
// densité n'est pas la même. Entre les deux, le palier : la densité
// particulaire n(M).
//
// Le carré reste toujours dans le récipient (demande de l'utilisateur) : au
// delà, δN/δV n'a plus de sens. M ne peut pas s'approcher d'une paroi à moins
// de a/2, et a ne peut pas dépasser deux fois la distance de M à la paroi la
// plus proche ; la courbe s'arrête à ce côté.
//
// Pour que la densité varie d'un point à l'autre sans que l'agitation
// l'uniformise, les particules sont pesantes : n ∝ exp(−y/H), avec H = σ²/g.
// Chaque particule décrit une parabole et rebondit sur les parois. Tirées au
// départ selon cette loi de Boltzmann (positions exponentielles, vitesses
// gaussiennes), elles y restent : la répartition est stationnaire. Sans
// pesanteur, elle est uniforme.
//
// Les longueurs se comptent en mètres : le récipient a 1 m de haut (cote sur
// la figure), pour fixer les idées. Les densités, en particules par m² : la
// simulation est plane, δV y est une aire.
// La vue se zoome, pour voir le carré quand il est petit.

import { Graphe } from '#animations/graphe.js';
import { COULEURS } from '#animations/objets.js';
import { cadre, lance } from '#animations/page.js';
import { Plan, chemin, disque, flèche } from '#animations/plan.js';
import { Réglages } from '#animations/reglages.js';

/** Le récipient : largeur et hauteur, en mètres. */
const LARGEUR = 1.5;
const HAUTEUR = 1;

/** Le nombre de particules. */
const N = 100000;

/** L'écart-type de chaque composante de la vitesse, en m/s. */
const SIGMA = 0.08;

/** La hauteur caractéristique de la répartition pesante, en mètres. */
const H = 0.3;

/** Les côtés du carré que le graphique parcourt, en progression géométrique. */
const A_MIN = 0.004;
const A_MAX = HAUTEUR;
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

const entier = new Intl.NumberFormat('fr-FR');
const décimal = (chiffres) => new Intl.NumberFormat('fr-FR', { minimumFractionDigits: chiffres, maximumFractionDigits: chiffres });
/** Un nombre à la française, lisible par KaTeX : la virgule décimale
 *  avant les espaces des milliers, dont le \, contient une virgule. */
const tex = (texte) => texte.replace('−', '-').replace(',', '{,}').replace(/[\u00a0\u202f ]/g, '\\,');

/** Le gris des particules hors du carré. */
const GRIS = '#8a8a8a';

/** Une couleur « #rrggbb » en RGBA rangé à l'envers (petit-boutiste), opaque. */
const mot = (hex) => {
    const [r, g, b] = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16));
    return (255 << 24) | (b << 16) | (g << 8) | r;
};

/**
 * Des points de 1,5 pixel de la page, écrits directement dans une image à la
 * taille du canevas, puis posés d'un coup : bien plus rapide que des chemins.
 */
class Pixels {
    constructor() {
        this.couleurs = [mot(GRIS), mot(COULEURS.vermillon)];
    }

    dessine(c, plan, parcourt) {
        const { width, height } = plan.toile;
        if (!this.image || this.image.width !== width || this.image.height !== height) {
            this.toile = new OffscreenCanvas(width, height);
            this.contexte = this.toile.getContext('2d');
            this.image = this.contexte.createImageData(width, height);
            this.mots = new Uint32Array(this.image.data.buffer);
        }
        const { mots, couleurs } = this;
        mots.fill(0);
        const densité = width / plan.largeur;
        const côté = Math.max(1, Math.round(1.5 * densité));
        parcourt((px, py, marquée) => {
            const x0 = Math.round(px * densité - côté / 2);
            const y0 = Math.round(py * densité - côté / 2);
            const couleur = couleurs[marquée];
            for (let dy = 0; dy < côté; dy++) {
                const y = y0 + dy;
                if (y < 0 || y >= height) continue;
                for (let dx = 0; dx < côté; dx++) {
                    const x = x0 + dx;
                    if (x >= 0 && x < width) mots[y * width + x] = couleur;
                }
            }
        });
        this.contexte.putImageData(this.image, 0, 0);
        c.drawImage(this.toile, 0, 0, plan.largeur, plan.hauteur);
    }
}

/** Le plus grand côté d'un carré centré en M qui tienne dans le récipient. */
const côtéMax = ([mx, my]) => Math.min(2 * Math.min(mx, LARGEUR - mx, my, HAUTEUR - my), A_MAX);

/** Un nombre à trois chiffres significatifs, en écriture scientifique, pour KaTeX. */
function scientifique(v) {
    if (!v) return '0';
    const exposant = Math.floor(Math.log10(v) + 1e-9);
    let mantisse = v / Math.pow(10, exposant);
    if (mantisse >= 9.995) return scientifique(Math.pow(10, exposant + 1));
    return `${tex(décimal(2).format(mantisse))}\\cdot 10^{${exposant}}`;
}

function mésoscopique(section) {
    const { vue, réglages: panneau } = cadre(section);
    const gaz = new Gaz();
    const état = { M: [0.75, 0.25], a: 0.1, pesant: true };
    gaz.remplit(état.pesant);
    const comptes = new Float64Array(K);
    const pixels = new Pixels();
    // La densité moyenne du récipient, en particules par m².
    const nMoyen = N / (LARGEUR * HAUTEUR);

    // -- La vue ---------------------------------------------------------------

    // Une marge plus large à gauche, pour la cote de la hauteur.
    const marge = { gauche: 0.12, droite: 0.03, haut: 0.03, bas: 0.03 };
    const étendue = LARGEUR + marge.gauche + marge.droite;
    const plan = new Plan(vue, {
        rapport: étendue / (HAUTEUR + marge.haut + marge.bas),
        étendue,
        centre: [(LARGEUR + marge.droite - marge.gauche) / 2, (HAUTEUR + marge.haut - marge.bas) / 2],
        aide: 'Déplacer le point M ; molette ou pincement pour zoomer, glisser ailleurs pour déplacer la vue.',
        navigable: { rapproche: 40, éloigne: 1 },
    });
    const nomM = plan.étiquette('M', { couleur: COULEURS.noir });
    const nomA = plan.étiquette('a', { couleur: COULEURS.vermillon });
    const nomL = plan.étiquette('1\\,\\mathrm{m}', { couleur: COULEURS.noir, taille: '0.95rem' });
    // Sur un fond blanc : posés au milieu des particules, ils s'y perdaient.
    for (const nom of [nomM, nomA]) {
        Object.assign(nom.élément.style, { background: 'rgba(255, 255, 255, 0.85)', padding: '0 3px', borderRadius: '3px' });
    }

    /** M, ramené là où le carré de côté a tient dans le récipient. */
    const borne = ([x, y], a) => [
        Math.min(Math.max(x, a / 2), LARGEUR - a / 2),
        Math.min(Math.max(y, a / 2), HAUTEUR - a / 2),
    ];
    plan.poignée({
        position: () => état.M,
        auDéplacement: (x, y) => {
            état.M = borne([x, y], état.a);
        },
    });

    plan.dessine((c) => {
        const { x, y, dedans } = gaz;
        const [mx, my] = état.M;
        const a = état.a;
        const { x0, x1, y0, y1 } = plan.cadre();
        // Les particules : des points qui grossissent un peu quand on zoome,
        // et seulement celles de la vue. Petits, ils s'écrivent pixel par
        // pixel dans une image : cent mille chemins par image, c'était
        // trop lent.
        const zoom = plan.départ.étendue / plan.étendue;
        const r = Math.min(0.75 * Math.sqrt(zoom), 3.5);
        if (r <= 1.2) {
            pixels.dessine(c, plan, (écrit) => {
                for (let i = 0; i < N; i++) {
                    if (x[i] < x0 || x[i] > x1 || y[i] < y0 || y[i] > y1) continue;
                    écrit(plan.X(x[i]), plan.Y(y[i]), dedans[i]);
                }
            });
        } else {
            for (const [marquées, couleur] of [
                [0, GRIS],
                [1, COULEURS.vermillon],
            ]) {
                c.beginPath();
                for (let i = 0; i < N; i++) {
                    if (dedans[i] !== marquées || x[i] < x0 || x[i] > x1 || y[i] < y0 || y[i] > y1) continue;
                    const px = plan.X(x[i]);
                    const py = plan.Y(y[i]);
                    c.moveTo(px + r, py);
                    c.arc(px, py, r, 0, 2 * Math.PI);
                }
                c.fillStyle = couleur;
                c.fill();
            }
        }
        // Le récipient.
        chemin(
            c,
            [plan.vers(0, 0), plan.vers(LARGEUR, 0), plan.vers(LARGEUR, HAUTEUR), plan.vers(0, HAUTEUR)],
            { couleur: COULEURS.noir, épaisseur: 1.5, fermé: true },
        );
        // La cote de la hauteur, 1 m, le long du bord gauche.
        const xc = -marge.gauche / 2;
        const demi = plan.long(HAUTEUR / 2);
        flèche(c, plan.vers(xc, HAUTEUR / 2), [0, -1], demi, { couleur: COULEURS.noir, épaisseur: 1.2, tête: 7 });
        flèche(c, plan.vers(xc, HAUTEUR / 2), [0, 1], demi, { couleur: COULEURS.noir, épaisseur: 1.2, tête: 7 });
        // Le nom, vertical, à cheval sur la flèche.
        nomL.place(xc, HAUTEUR / 2);
        Object.assign(nomL.élément.style, { background: '#fff', rotate: '-90deg', padding: '2px 0' });
        // Le carré.
        chemin(
            c,
            [plan.vers(mx - a / 2, my - a / 2), plan.vers(mx + a / 2, my - a / 2), plan.vers(mx + a / 2, my + a / 2), plan.vers(mx - a / 2, my + a / 2)],
            { couleur: COULEURS.vermillon, épaisseur: 2, fermé: true },
        );
        disque(c, plan.vers(mx, my), 4.5, { couleur: COULEURS.noir, bord: '#fff', épaisseur: 1.5 });
        // Les noms : M en haut à droite du point, a à gauche du carré — à sa
        // droite s'il touche la paroi de gauche : dessous, il tombait sur le
        // fond quand le carré y touche.
        nomM.place(mx, my, [15, -14]);
        const àDroite = plan.long(mx - a / 2) < 22;
        nomA.place(àDroite ? mx + a / 2 : mx - a / 2, my, [àDroite ? 11 : -11, 0]);
    });

    // Le texte de la section, entre la vue et le graphique.
    const explication = section.querySelector(':scope > p');
    if (explication) {
        explication.style.margin = '0.8rem 0.8rem 0';
        vue.append(explication);
    }

    // -- Le graphique ---------------------------------------------------------

    const log = Math.log10;
    const X_MAX = log(1.3);
    // Les densités en particules par m² : 6,7·10⁴ en moyenne, 2,3·10⁵ au fond.
    const Y_MAX = 3e5;
    const graphique = new Graphe({
        x: {
            min: log(A_MIN),
            max: X_MAX,
            nom: 'a',
            graduations: [
                [-2, '1\\,\\mathrm{cm}'],
                [-1, '10\\,\\mathrm{cm}'],
                [0, '1\\,\\mathrm{m}'],
            ],
        },
        y: {
            min: 0,
            max: Y_MAX,
            nom: '\\delta N/\\delta V\\ (\\mathrm{m^{-2}})',
            graduations: [
                [1e5, '10^5'],
                [2e5, '2\\cdot 10^5'],
            ],
        },
        largeur: 640,
        hauteur: 250,
        marges: { gauche: 100, droite: 20, haut: 26, bas: 24 },
        grand: true,
        coupe: true,
    });
    vue.append(graphique.élément);
    const local = graphique.courbe({ couleur: COULEURS.bleu, épaisseur: 1.5, pointillés: true });
    const nomLocal = graphique.légende('n(M)', { ancre: 'droite', couleur: COULEURS.bleu, décalage: [-4, -10] });
    const courbe = graphique.courbe({ couleur: COULEURS.noir, épaisseur: 1.8 });
    const repère = graphique.verticale({ couleur: COULEURS.vermillon });
    const point = graphique.point({ couleur: COULEURS.vermillon, rayon: 5 });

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
    // Le curseur règle log₁₀(a / 1 m), et affiche a en centimètres ; il ne va pas au-delà du
    // côté que permet la place de M.
    const curseurA = réglages.curseur({
        tex: 'a',
        min: log(A_MIN),
        max: log(A_MAX),
        pas: 0.01,
        valeur: log(état.a),
        couleur: COULEURS.vermillon,
        formate: (v) => {
            const a = Math.min(Math.pow(10, v), côtéMax(état.M));
            const cm = 100 * a;
            return `${décimal(cm < 1 ? 2 : cm < 10 ? 1 : 0).format(cm)} cm`;
        },
        auChangement: (v) => {
            const max = côtéMax(état.M);
            état.a = Math.min(Math.pow(10, v), max);
            if (Math.pow(10, v) > max) curseurA.valeur = log(max);
        },
    });
    const mesure = réglages.formule();
    const densitéMesurée = réglages.formule();
    const flux = réglages.texte();
    flux.className = 'note';

    // -- L'animation ----------------------------------------------------------

    let seconde = 0;
    let passages = { entrées: 0, sorties: 0 };
    let affichés = null;
    const points = [];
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

        // La courbe, jusqu'au plus grand carré qui tienne dans le récipient.
        const max = côtéMax(état.M);
        gaz.compte(état.M, comptes);
        points.length = 0;
        for (let k = 0; k < K && CÔTÉS[k] <= max; k++) {
            points.push([log(CÔTÉS[k]), comptes[k] / (CÔTÉS[k] * CÔTÉS[k])]);
        }
        courbe.place(points);
        const nM = gaz.densité(état.M[1]) * nMoyen;
        local.place([
            [log(A_MIN), nM],
            [log(max), nM],
        ]);
        nomLocal.place(log(max), nM);
        const rapport = compte / (état.a * état.a);
        repère.place(log(état.a));
        point.place(log(état.a), Math.min(rapport, Y_MAX));

        mesure.écrit(`\\delta N = ${tex(entier.format(compte))}`);
        densitéMesurée.écrit(`\\frac{\\delta N}{\\delta V} = ${scientifique(rapport)}\\ \\mathrm{m^{-2}}`);
        if (affichés) {
            flux.textContent = `En une seconde : ${entier.format(affichés.entrées)} particules sont entrées dans le carré, ${entier.format(affichés.sorties)} en sont sorties.`;
        }
        plan.redessine();
    });
}

lance('section.animation', mésoscopique);
