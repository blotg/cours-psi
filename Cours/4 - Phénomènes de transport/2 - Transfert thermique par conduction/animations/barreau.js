// Un barreau calorifugé latéralement : sa température T(x, t) ne dépend que
// de x et de t, et suit l'équation de la diffusion thermique sans terme
// source, ∂T/∂t = D ∂²T/∂x².
//
// Elle se résout par volumes finis : n mailles de largeur dx, dont chacune
// échange avec ses voisines un flux proportionnel à l'écart de température
// (la loi de Fourier). Le schéma est explicite, à pas de temps
// r = D dt/dx² ≤ 0,3 : la maille du bord, qui échange avec un thermostat à
// une demi-maille d'elle, reçoit un flux double, et resterait stable
// jusqu'à r = 1/3. Une extrémité calorifugée n'échange rien : l'énergie du
// barreau ne bouge alors plus que par l'autre bout, et pas du tout si les
// deux sont calorifugés.
//
// Les longueurs sont en mètres, les durées en secondes, les températures en
// degrés Celsius.

export class Barreau {
    constructor({ longueur, D, mailles = 200 }) {
        Object.assign(this, { L: longueur, D, n: mailles, dx: longueur / mailles, temps: 0 });
        this.T = new Float64Array(mailles);
        this.suivante = new Float64Array(mailles);
        // Chaque extrémité : un thermostat (température imposée) ou non
        // (calorifugée).
        this.gauche = { thermostat: true, T: 20 };
        this.droite = { thermostat: true, T: 20 };
    }

    /** L'abscisse du centre de la maille i. */
    centre(i) {
        return (i + 0.5) * this.dx;
    }

    /** Le profil de départ T(x), et le temps remis à zéro. */
    remplit(f) {
        for (let i = 0; i < this.n; i++) this.T[i] = f(this.centre(i));
        this.temps = 0;
        return this;
    }

    /** Avance de `durée` secondes, en autant de pas qu'il en faut. */
    avance(durée) {
        if (durée <= 0) return;
        const pasMax = (0.3 * this.dx * this.dx) / this.D;
        const k = Math.ceil(durée / pasMax);
        const r = (this.D * (durée / k)) / (this.dx * this.dx);
        for (let j = 0; j < k; j++) this.pas(r);
        this.temps += durée;
    }

    pas(r) {
        const { T, suivante: S, n, gauche, droite } = this;
        for (let i = 1; i < n - 1; i++) S[i] = T[i] + r * (T[i - 1] - 2 * T[i] + T[i + 1]);
        S[0] = T[0] + r * (T[1] - T[0] + (gauche.thermostat ? 2 * (gauche.T - T[0]) : 0));
        S[n - 1] = T[n - 1] + r * (T[n - 2] - T[n - 1] + (droite.thermostat ? 2 * (droite.T - T[n - 1]) : 0));
        this.T = S;
        this.suivante = T;
    }

    /** La température aux deux bouts : celle du thermostat, ou celle de la
     *  dernière maille quand le bout est calorifugé (flux nul, pente nulle). */
    get bords() {
        const { T, n, gauche, droite } = this;
        return [gauche.thermostat ? gauche.T : T[0], droite.thermostat ? droite.T : T[n - 1]];
    }

    /** Le profil, en points [x, T] du bout gauche au bout droit. */
    profil() {
        const [a, b] = this.bords;
        const points = [[0, a]];
        for (let i = 0; i < this.n; i++) points.push([this.centre(i), this.T[i]]);
        points.push([this.L, b]);
        return points;
    }

    /** La moyenne de T sur le barreau : l'énergie qu'il contient. */
    moyenne() {
        let somme = 0;
        for (let i = 0; i < this.n; i++) somme += this.T[i];
        return somme / this.n;
    }

    /**
     * Le profil du régime stationnaire vers lequel il tend : affine entre
     * deux thermostats, uniforme sinon — à la température du thermostat s'il
     * y en a un, à la moyenne actuelle (l'énergie se conserve) s'il n'y en a
     * aucun.
     */
    stationnaire() {
        const { gauche, droite, L } = this;
        if (gauche.thermostat && droite.thermostat) return [[0, gauche.T], [L, droite.T]];
        const T = gauche.thermostat ? gauche.T : droite.thermostat ? droite.T : this.moyenne();
        return [[0, T], [L, T]];
    }
}

// -- Une boule plongée dans un bain ---------------------------------------------
//
// L'œuf, modélisé par une boule de rayon R dont la surface est à la
// température du bain : T(r, t) suit la même équation, en coordonnées
// sphériques. Les mailles sont des couches sphériques d'épaisseur dr ; le flux
// à travers une sphère de rayon r est proportionnel à r², le volume d'une
// couche à r²dr. La maille du centre, petite boule de volume dr³/3, est la
// plus exposée : le schéma reste stable pour D dt/dr² ≤ 1/6, on prend 0,15.

export class Boule {
    constructor({ rayon, D, mailles = 80, bain = 100, départ = 20 }) {
        Object.assign(this, { R: rayon, D, n: mailles, dr: rayon / mailles, bain, départ, temps: 0 });
        const { n } = this;
        this.T = new Float64Array(n);
        this.flux = new Float64Array(n + 1);
        // L'aire de la face i (rayon i dr) et le volume de la couche i, à
        // 4π près, rapportés à dr³.
        this.aire = Float64Array.from({ length: n + 1 }, (_, i) => i * i);
        this.volume = Float64Array.from({ length: n }, (_, i) => ((i + 1) ** 3 - i ** 3) / 3);
        this.remplit();
    }

    /** Toute la boule à la température de départ, le temps à zéro. */
    remplit() {
        this.T.fill(this.départ);
        this.temps = 0;
        return this;
    }

    avance(durée) {
        if (durée <= 0) return;
        const pasMax = (0.15 * this.dr * this.dr) / this.D;
        const k = Math.ceil(durée / pasMax);
        const r = (this.D * (durée / k)) / (this.dr * this.dr);
        const { T, flux, aire, volume, n } = this;
        for (let j = 0; j < k; j++) {
            // flux[i] : ce qui entre dans la couche i - 1 par sa face
            // extérieure, compté vers le centre.
            flux[0] = 0;
            for (let i = 1; i < n; i++) flux[i] = aire[i] * (T[i] - T[i - 1]);
            flux[n] = aire[n] * 2 * (this.bain - T[n - 1]);
            for (let i = 0; i < n; i++) T[i] += (r * (flux[i + 1] - flux[i])) / volume[i];
        }
        this.temps += durée;
    }

    /** La température au centre. */
    get centre() {
        return this.T[0];
    }

    /** Le profil, en points [r, T] du centre à la surface. */
    profil() {
        const points = [[0, this.T[0]]];
        for (let i = 0; i < this.n; i++) points.push([(i + 0.5) * this.dr, this.T[i]]);
        points.push([this.R, this.bain]);
        return points;
    }
}

/**
 * La durée au bout de laquelle le centre d'une boule de rayon R atteint
 * `T` : la solution exacte, 2 Σ (−1)^(k+1) exp(−k²π²Dt/R²) pour l'écart
 * relatif au bain. Elle ne dépend de R et de D que par Dt/R² : la durée de
 * cuisson est proportionnelle au carré du diamètre.
 */
export function duréeAuCentre({ R, D, bain, départ, T }) {
    const cible = (T - bain) / (départ - bain);
    const écart = (a) => {
        let s = 0;
        for (let k = 1; k < 60; k++) s += 2 * (k % 2 ? 1 : -1) * Math.exp(-k * k * a);
        return s;
    };
    let [bas, haut] = [1e-4, 50];
    for (let j = 0; j < 80; j++) {
        const m = (bas + haut) / 2;
        if (écart(m) > cible) bas = m;
        else haut = m;
    }
    return ((bas + haut) / 2) * (R * R) / (Math.PI * Math.PI * D);
}

// -- Les couleurs de la température -------------------------------------------
//
// La palette RdYlBu de ColorBrewer, renversée : du bleu froid au rouge chaud,
// comme une carte des températures. 0 °C en bleu foncé, 100 °C en rouge
// foncé.

const RAMPE = ['#313695', '#4575b4', '#74add1', '#abd9e9', '#e0f3f8', '#ffffbf', '#fee090', '#fdae61', '#f46d43', '#d73027', '#a50026'];
export const T_MIN = 0;
export const T_MAX = 100;

const rvb = (h) => [1, 3, 5].map((k) => parseInt(h.slice(k, k + 2), 16));
const TEINTES = (() => {
    const stops = RAMPE.map(rvb);
    return Array.from({ length: 256 }, (_, k) => {
        const u = (k / 255) * (stops.length - 1);
        const i = Math.min(Math.floor(u), stops.length - 2);
        const f = u - i;
        const [r, v, b] = stops[i].map((c, j) => Math.round(c + f * (stops[i + 1][j] - c)));
        return `rgb(${r}, ${v}, ${b})`;
    });
})();

/** La couleur d'une température, de T_MIN à T_MAX. */
export function couleurDe(T) {
    const u = (T - T_MIN) / (T_MAX - T_MIN);
    return TEINTES[Math.round(Math.min(Math.max(u, 0), 1) * 255)];
}

/** L'échelle des couleurs, pour le panneau : un dégradé et ses repères. */
export function échelleDesCouleurs(repères = [0, 20, 40, 60, 80, 100]) {
    const bloc = document.createElement('div');
    Object.assign(bloc.style, { position: 'relative', margin: '0.3rem 0.4rem 1.3rem' });
    const bande = document.createElement('div');
    Object.assign(bande.style, {
        height: '0.75rem',
        border: '1px solid var(--filet)',
        background: `linear-gradient(to right, ${RAMPE.join(', ')})`,
    });
    bloc.append(bande);
    for (const T of repères) {
        const span = document.createElement('span');
        span.textContent = T === repères.at(-1) ? `${T} °C` : String(T);
        Object.assign(span.style, {
            position: 'absolute',
            top: '1rem',
            left: `${(100 * (T - T_MIN)) / (T_MAX - T_MIN)}%`,
            translate: T === repères.at(-1) ? '-70% 0' : '-50% 0',
            fontSize: '0.75rem',
            color: 'var(--gris)',
            whiteSpace: 'nowrap',
        });
        bloc.append(span);
    }
    return bloc;
}

// -- De quoi dessiner ---------------------------------------------------------

/** Un isolant : un rectangle hachuré, en pixels de la vue. */
export function hachures(c, [xa, ya], [xb, yb], { couleur = '#8a8a8a', fond = '#f3f3f3', écart = 6 } = {}) {
    const [x0, y0] = [Math.min(xa, xb), Math.min(ya, yb)];
    const [l, h] = [Math.abs(xb - xa), Math.abs(yb - ya)];
    c.save();
    c.beginPath();
    c.rect(x0, y0, l, h);
    c.clip();
    c.fillStyle = fond;
    c.fillRect(x0, y0, l, h);
    c.beginPath();
    for (let s = -h; s < l; s += écart) {
        c.moveTo(x0 + s, y0 + h);
        c.lineTo(x0 + s + h, y0);
    }
    Object.assign(c, { strokeStyle: couleur, lineWidth: 1 });
    c.stroke();
    c.restore();
}

/** Une durée en LaTeX, à la seconde près : « 4 min 05 s », « 1 h 03 min ». */
export function horloge(t) {
    const deux = (k) => String(k).padStart(2, '0');
    if (t < 60) return `${Math.floor(t)}\\,\\text{s}`;
    if (t < 3600) return `${Math.floor(t / 60)}\\,\\text{min}\\;${deux(Math.floor(t % 60))}\\,\\text{s}`;
    return `${Math.floor(t / 3600)}\\,\\text{h}\\;${deux(Math.floor((t % 3600) / 60))}\\,\\text{min}`;
}
