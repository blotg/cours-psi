#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.19",
    titre: "Calcul de rotationnels en coordonnées sphériques",
    durée: 3,
)

On munit l'espace d'un repère sphérique dont le système de coordonnées est noté $(r, theta, phi)$. On donne l'expression de l'opérateur rotationnel dans ce système de coordonnées :
$ rot (va(A)) = 1/(r sin(theta)) (pdv((sin(theta) A_phi), theta) - pdv(A_theta, phi)) er + (1/(r sin(theta)) pdv(A_r, phi) - 1/r pdv((r A_phi), r)) etheta + 1/r (pdv((r A_theta), r) - pdv(A_r, theta)) ephi $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#question(réponse: [$(6 b)/(r phi tan(theta)) er - (6 b)/(r phi) etheta + (2 a theta)/r ephi$])[
    $rot (r er + 2 a theta etheta + (6 b)/phi ephi)$
][
    $ 1/(r sin(theta)) ((6 b)/phi cos(theta) - 0) er + (0 - 1/r (6 b)/phi) etheta + 1/r (2 a theta - 0) ephi = (6 b)/(r phi tan(theta)) er - (6 b)/(r phi) etheta + (2 a theta)/r ephi $
]

#set grid.cell(breakable: false)
#grid(
    columns: (1.8fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$r/(2 sqrt(phi)) etheta - r sqrt(phi) cos(theta) ephi$])[$rot (r^2 sin(theta) sqrt(phi) er)$][
        $
            1/(r sin(theta)) & pdv(, phi) (r^2 sin(theta) sqrt(phi)) etheta - 1/r pdv(, theta) (r^2 sin(theta) sqrt(phi)) ephi \
                             & = r/(2 sqrt(phi)) etheta - r sqrt(phi) cos(theta) ephi
        $
    ],
    question(réponse: [$2 ephi$])[$rot (r etheta)$][
        $ 1/r pdv((r^2), r) ephi = 2 ephi $
    ],
)
