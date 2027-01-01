#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.6",
    titre: "Calcul d'opérateurs vectoriels (I)",
    durée: 2,
)

On considère le champ électrique suivant : $va(E)("M", t) = E_0 cos(omega t - k x) ez$. Calculer :

#set par(justify: false)
#grid(
    columns: (0.8fr, 1fr, 1.15fr),
    column-gutter: 1em,
    question(réponse: [$div va(E) = 0$])[$div va(E)$][
        L'unique composante de $va(E)$, suivant $ez$, ne dépend pas de $z$ : $div va(E) = pdv(E_z, z) = 0$.
    ],
    question(réponse: [$rot va(E) = -k E_0 sin(omega t - k x) ey$])[$rot va(E)$][
        $E_z$ ne dépend que de $x$ (et de $t$), il reste donc
        $ rot va(E) & = -pdv(E_z, x) ey \ & = -k E_0 sin(omega t - k x) ey $
    ],
    question(réponse: [$va(Delta) va(E) = -k^2 va(E)$])[$va(Delta) va(E)$][
        Seule la composante suivant $ez$ est non nulle :
        $ va(Delta) va(E) & = Delta E_z ez = pdv(E_z, x, 2) ez \ & = -k^2 E_0 cos(omega t - k x) ez = -k^2 va(E) $
    ],
)
