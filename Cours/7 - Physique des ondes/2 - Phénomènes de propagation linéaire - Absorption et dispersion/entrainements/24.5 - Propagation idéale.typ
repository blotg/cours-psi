#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.5",
    titre: "Propagation idéale",
    durée: 1,
    lettres: false,
)

On donne ci-dessous l'équation de propagation du champ électrique $va(E)$ dans différentes situations.
#choix[$pdv(va(E), z, 2) = 1/c^2 pdv(va(E), t, 2) + mu_0 (n e^2)/m va(E)$][$va(Delta) va(E) = mu_0 gamma pdv(va(E), t)$][$pdv(va(E), x, 2) + pdv(va(E), y, 2) - 1/c^2 pdv(va(E), t, 2) = -pdv(va(E), z, 2)$][$pdv(va(E), x, 2) - 1/c^2 pdv(va(E), t, 2) = mu_0 gamma pdv(va(E), t)$]

#question(réponse: [ⓒ])[
    Identifier celle(s) qui traduit(sent) une propagation idéale (sans dispersion ni absorption).
][
    Réponse ⓒ. Seules les équations de d'Alembert traduisent une propagation idéale, ce qui exclut ⓐ, ⓑ et ⓓ, où figurent des termes d'ordre 0 ou 1. Dans ⓒ, on reconnait le laplacien en coordonnées cartésiennes : elle se réécrit $va(Delta) va(E) = 1/c^2 pdv(va(E), t, 2)$.
]
