#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.12",
    titre: "Calcul de rotationnels en coordonnées cylindriques",
    durée: 1,
)

// Cahier : « l'opérateur divergence », et la composante selon e_z s'écrit
// (1/r) ∂(r A_θ)/∂r − ∂A_r/∂θ : il manque 1/r devant le second terme.
On munit l'espace d'un repère cylindrique dont le système de coordonnées est noté $(r, theta, z)$. On donne l'expression de l'opérateur rotationnel dans ce système de coordonnées :
$ rot (va(A)) = (1/r pdv(A_z, theta) - pdv(A_theta, z)) er + (pdv(A_r, z) - pdv(A_z, r)) etheta + 1/r (pdv((r A_theta), r) - pdv(A_r, theta)) ez $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#set grid.cell(breakable: false)
#grid(
    columns: (1.4fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$-4 theta ez$])[$rot (-r^2/a er - 2 r theta etheta + 3 z ez)$][
        Les composantes selon $er$ et $etheta$ sont nulles. Il reste
        $ 1/r (pdv((-2 r^2 theta), r) - 0) ez = -4 theta ez $
    ],
    question(réponse: [$2 ez$])[$rot (r etheta)$][
        $ 1/r pdv((r^2), r) ez = 2 ez $
    ],
)
