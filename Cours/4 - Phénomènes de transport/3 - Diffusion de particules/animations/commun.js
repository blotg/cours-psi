// Ce que partagent les animations du chapitre : les boutons de lecture, le
// hasard, et l'écriture des nombres.

/** Pause et relance, dans la barre sous la vue. */
export function lecture(plan, relance) {
    const état = { pause: false };
    const bouton = plan.bouton('Pause', () => état.met(!état.pause));
    état.met = (pause) => {
        état.pause = pause;
        bouton.textContent = pause ? 'Reprendre' : 'Pause';
    };
    plan.bouton('Relancer', () => {
        relance();
        état.met(false);
    });
    return état;
}

/** Un générateur pseudo-aléatoire (xorshift32), de graine fixe. */
export function générateur(graine = 0x2545f491) {
    let état = graine;
    return () => {
        état ^= état << 13;
        état ^= état >>> 17;
        état ^= état << 5;
        return (état >>> 0) / 4294967296;
    };
}

/** Un nombre à la française, lisible par KaTeX : la virgule décimale avant
 *  les espaces des milliers, dont le \, contient une virgule. */
export const nombre = (v, chiffres = 0) =>
    v
        .toLocaleString('fr-FR', { minimumFractionDigits: chiffres, maximumFractionDigits: chiffres })
        .replace('−', '-')
        .replace(',', '{,}')
        .replace(/[\u00a0\u202f ]/g, '\\,');

/** m·10^e en LaTeX, sans mantisse si elle vaut 1. */
export const puissance = (m, e) => (m === 1 ? `10^{${e}}` : `${nombre(m)}\\cdot 10^{${e}}`);
