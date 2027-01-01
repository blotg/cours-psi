#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.8",
    titre: "Calcul de divergences en coordonnées cylindriques",
    durée: 1,
)

On munit l'espace d'un repère cylindrique dont le système de coordonnées est noté $(r, theta, z)$. On donne l'expression de l'opérateur divergence dans ce système de coordonnées :
$ div(va(A)) = 1/r pdv((r A_r), r) + 1/r pdv(A_theta, theta) + pdv(A_z, z) $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#set grid.cell(breakable: false)
#grid(
    columns: (1.4fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$1 - (3 r)/a$])[$div(-r^2/a er - 2 r theta etheta + 3 z ez)$][
        $ 1/r pdv(, r) (-r^3/a) + 1/r pdv(, theta) (-2 r theta) + pdv(, z)(3 z) & = -(3 r)/a - 2 + 3 \ & = 1 - (3 r)/a $
    ],
    question(réponse: [$0$])[$div(r etheta)$][
        La seule composante non nulle, $A_theta = r$, ne dépend pas de $theta$ : la divergence est nulle.
    ],
)
