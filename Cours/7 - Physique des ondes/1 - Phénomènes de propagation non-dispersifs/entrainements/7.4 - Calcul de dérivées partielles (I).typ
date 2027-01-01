#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.4",
    titre: "Calcul de dérivées partielles (I)",
    durée: 2,
)

On considère le champ électrique suivant : $va(E)("M", t) = E_0 cos(omega t - k x) ez$. Calculer :

#set par(justify: false)
#grid(
    columns: (1.25fr, 1.2fr, 0.5fr, 1.3fr, 1.3fr),
    column-gutter: 1em,
    question(réponse: auto)[$pdv(va(E), t)$][$-omega E_0 sin(omega t - k x) ez$],
    question(réponse: auto)[$pdv(va(E), x)$][$k E_0 sin(omega t - k x) ez$],
    question(réponse: auto)[$pdv(va(E), z)$][$va(0)$],
    question(réponse: auto)[$pdv(va(E), x, 2)$][$-k^2 E_0 cos(omega t - k x) ez \ = -k^2 va(E)$],
    question(réponse: auto)[$pdv(va(E), t, 2)$][$-omega^2 E_0 cos(omega t - k x) ez \ = -omega^2 va(E)$],
)
