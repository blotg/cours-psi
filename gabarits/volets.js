// Volets à découvrir (coups de pouce, réponses, corrigés) : cf. gabarits/site.typ.
// Copié tel quel dans site/volets.js, chargé par toutes les pages.
//
// Sans JavaScript, c'est site.css qui fait le travail : le texte est dans la
// page, flouté, et il faut tenir le survol le temps du délai. Ici, le texte
// sort du DOM dès le chargement — ni la recherche du navigateur ni un coup
// d'œil à travers le flou ne le trouvent plus — et un bouton le remet en
// place au bout du même délai. Une fois découvert, il reste : seul un
// changement de page ou un rechargement le referme.
//
// Une seule révélation à la fois, et une pause après chacune avant de pouvoir
// en lancer une autre, sur toute la page : on ne déroule pas les coups de
// pouce et le corrigé d'une traite, on cherche entre deux.
//
// Un volet sans délai (la réponse d'un entrainement) échappe à cette règle : il
// s'ouvre dès l'appui, même pendant une attente, et n'en déclenche aucune.
//
// Les durées restent celles de site.css (`--délai` de chaque classe de volet,
// `--attente-entre-volets` à la racine) : on ne les recopie pas ici.

(() => {
    // Une durée CSS, « 5s » ou « 500ms », en millisecondes. getComputedStyle
    // résout les var().
    const durée_css = (élément, propriété) => {
        const valeur = getComputedStyle(élément).getPropertyValue(propriété).trim();
        const n = parseFloat(valeur);
        if (!Number.isFinite(n)) return 0;
        return valeur.endsWith("ms") ? n : n * 1000;
    };

    const secondes = (ms) => `${Math.ceil(ms / 1000)} s`;

    const attente = durée_css(document.documentElement, "--attente-entre-volets");
    // La révélation en cours, s'il y en a une, et l'instant où la suivante
    // pourra être lancée.
    let en_cours = null;
    let libre_à = 0;
    const fermés = new Set();

    // Ce que dit chaque bouton encore fermé, selon l'état de la page.
    const étiquette = (v, maintenant) => {
        if (v.durée === 0) return [false, "Afficher"];
        if (v === en_cours) {
            return [true, `Patience… ${secondes(v.fin - maintenant)}`];
        }
        if (en_cours) return [true, "En attente…"];
        if (maintenant < libre_à) return [true, `Disponible dans ${secondes(libre_à - maintenant)}`];
        return [false, `Afficher (${secondes(v.durée)})`];
    };

    let minuterie = null;
    const tic = () => {
        clearTimeout(minuterie);
        const maintenant = performance.now();
        if (en_cours && maintenant >= en_cours.fin) {
            découvre(en_cours);
            libre_à = maintenant + attente;
            en_cours = null;
        }
        for (const v of fermés) {
            const [bloqué, texte] = étiquette(v, maintenant);
            // Pas de `disabled` : un bouton désactivé perd le focus.
            if (bloqué) v.bouton.setAttribute("aria-disabled", "true");
            else v.bouton.removeAttribute("aria-disabled");
            v.bouton.textContent = texte;
        }
        // On repasse à chaque changement de seconde affichée, tant qu'il reste
        // quelque chose à décompter.
        const échéance = en_cours ? en_cours.fin : libre_à;
        const reste = échéance - maintenant;
        if (reste > 0 && fermés.size > 0) minuterie = setTimeout(tic, reste % 1000 || 1000);
    };

    const découvre = (v) => {
        const avait_le_focus = document.activeElement === v.bouton;
        fermés.delete(v);
        v.volet.classList.remove("en-cours");
        v.volet.classList.add("ouvert");
        v.bouton.replaceWith(v.texte);
        // Au clavier, le focus suit le texte au lieu de retomber sur <body>.
        if (avait_le_focus) {
            v.texte.tabIndex = -1;
            v.texte.focus({ preventScroll: true });
        }
    };

    for (const volet of document.querySelectorAll(".volet")) {
        const texte = volet.querySelector(".volet-texte");
        if (!texte) continue;

        texte.remove();
        volet.classList.add("dynamique");
        // Utiles au seul mode CSS : le focus et l'appui y découvraient le texte.
        volet.removeAttribute("tabindex");
        volet.removeAttribute("ontouchstart");

        const bouton = document.createElement("button");
        bouton.type = "button";
        bouton.className = "volet-bouton";
        volet.append(bouton);

        const v = { volet, texte, bouton, durée: durée_css(volet, "--délai"), fin: 0 };
        fermés.add(v);

        bouton.addEventListener("click", () => {
            if (bouton.getAttribute("aria-disabled") === "true") return;
            if (v.durée === 0) return découvre(v);
            en_cours = v;
            v.fin = performance.now() + v.durée;
            volet.classList.add("en-cours");
            tic();
        });
    }
    tic();
})();
