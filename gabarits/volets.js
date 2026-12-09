// Volets à découvrir (coups de pouce, corrigés) : cf. gabarits/site.typ.
// Copié tel quel dans site/volets.js, chargé par toutes les pages.
//
// Sans JavaScript, c'est site.css qui fait le travail : le texte est dans la
// page, flouté, et il faut tenir le survol le temps du délai. Ici, le texte
// sort du DOM dès le chargement — ni la recherche du navigateur ni un coup
// d'œil à travers le flou ne le trouvent plus — et un bouton le remet en
// place au bout du même délai. Une fois découvert, il reste : seul un
// changement de page ou un rechargement le referme.
//
// Les délais restent ceux de site.css (`--délai` de chaque classe de volet) :
// on ne les recopie pas ici.

(() => {
    // `--délai` vaut « 5s » ou « 500ms » : getComputedStyle résout le var().
    const délai = (volet) => {
        const valeur = getComputedStyle(volet).getPropertyValue("--délai").trim();
        const n = parseFloat(valeur);
        if (!Number.isFinite(n)) return 0;
        return valeur.endsWith("ms") ? n : n * 1000;
    };

    const secondes = (ms) => `${Math.ceil(ms / 1000)} s`;

    for (const volet of document.querySelectorAll(".volet")) {
        const texte = volet.querySelector(".volet-texte");
        if (!texte) continue;
        const durée = délai(volet);

        texte.remove();
        volet.classList.add("dynamique");
        // Utiles au seul mode CSS : le focus et l'appui y découvraient le texte.
        volet.removeAttribute("tabindex");
        volet.removeAttribute("ontouchstart");

        const bouton = document.createElement("button");
        bouton.type = "button";
        bouton.className = "volet-bouton";
        bouton.textContent = `Afficher (${secondes(durée)})`;
        volet.append(bouton);

        const découvre = () => {
            const avait_le_focus = document.activeElement === bouton;
            volet.classList.remove("en-cours");
            volet.classList.add("ouvert");
            bouton.replaceWith(texte);
            // Au clavier, le focus suit le texte au lieu de retomber sur <body>.
            if (avait_le_focus) {
                texte.tabIndex = -1;
                texte.focus({ preventScroll: true });
            }
        };

        bouton.addEventListener("click", () => {
            // Pas de `disabled` : un bouton désactivé perd le focus.
            bouton.setAttribute("aria-disabled", "true");
            volet.classList.add("en-cours");
            const fin = performance.now() + durée;
            const tic = () => {
                const reste = fin - performance.now();
                if (reste <= 0) return découvre();
                bouton.textContent = `Patience… ${secondes(reste)}`;
                // On repasse à chaque changement de seconde affichée.
                setTimeout(tic, reste % 1000 || 1000);
            };
            tic();
        }, { once: true });
    }
})();
