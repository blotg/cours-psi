#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.18",
    titre: "Calcul de divergences en coordonnées sphériques",
    durée: 3,
)

On munit l'espace d'un repère sphérique dont le système de coordonnées est noté $(r, theta, phi)$. On donne l'expression de l'opérateur divergence dans ce système de coordonnées :
$ div(va(A)) = 1/r^2 pdv((r^2 A_r), r) + 1/(r sin(theta)) pdv((sin(theta) A_theta), theta) + 1/(r sin(theta)) pdv(A_phi, phi) $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 1.3fr, 0.6fr),
    column-gutter: 1em,
    question(réponse: [$3 + (4 a cos(theta))/r - (6 a)/(r sin(theta) phi^2)$])[$div(r er + 2 a sin(theta) etheta + (6 a)/phi ephi)$][
        $
            (3 r^2)/r^2 & + (2 a times 2 sin(theta) cos(theta))/(r sin(theta)) - (6 a)/(r sin(theta) phi^2) \
                        & = 3 + (4 a cos(theta))/r - (6 a)/(r sin(theta) phi^2)
        $
    ],
    question(réponse: [$4 r sin(theta) sqrt(phi) + 2 r cos(theta) sqrt(phi) + r/(2 sqrt(phi))$])[$div(r^2 sin(theta) sqrt(phi) (er + etheta + ephi))$][
        $
            (4 r^3)/r^2 sin(theta) sqrt(phi) & + (r^2 sqrt(phi) times 2 sin(theta) cos(theta))/(r sin(theta)) + (r^2 sin(theta))/(r sin(theta) times 2 sqrt(phi)) \
                                             & = 4 r sin(theta) sqrt(phi) + 2 r cos(theta) sqrt(phi) + r/(2 sqrt(phi))
        $
    ],
    question(réponse: [$1/tan(theta)$])[$div(r etheta)$][
        $ (r cos(theta))/(r sin(theta)) = 1/tan(theta) $
    ],
)
