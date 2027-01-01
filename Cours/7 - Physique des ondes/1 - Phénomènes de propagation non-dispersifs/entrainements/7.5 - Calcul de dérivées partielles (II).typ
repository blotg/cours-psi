#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.5",
    titre: "Calcul de dérivées partielles (II)",
    durée: 2,
)

On considère le champ magnétique suivant : $va(B)("M", t) = B_0 sin((pi y)/a) cos(omega t - k x) ez$. Calculer :

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: auto)[$pdv(va(B), t)$][$-omega B_0 sin((pi y)/a) sin(omega t - k x) ez$],
    question(réponse: auto)[$pdv(va(B), x)$][$k B_0 sin((pi y)/a) sin(omega t - k x) ez$],
    question(réponse: auto)[$pdv(va(B), y)$][$pi/a B_0 cos((pi y)/a) cos(omega t - k x) ez$],
)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: auto)[$pdv(va(B), t, 2)$][$-omega^2 B_0 sin((pi y)/a) cos(omega t - k x) ez \ = -omega^2 va(B)$],
    question(réponse: auto)[$pdv(va(B), x, 2)$][$-k^2 B_0 sin((pi y)/a) cos(omega t - k x) ez \ = -k^2 va(B)$],
    question(réponse: auto)[$pdv(va(B), y, 2)$][$-(pi/a)^2 B_0 sin((pi y)/a) cos(omega t - k x) ez \ = -(pi/a)^2 va(B)$],
)
