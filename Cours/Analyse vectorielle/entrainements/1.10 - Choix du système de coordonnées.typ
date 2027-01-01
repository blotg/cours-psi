#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.10",
    titre: "Choix du système de coordonnées",
    durée: 2,
)

On munit l'espace d'un système de coordonnées cartésiennes $(x, y, z)$ et d'un système de coordonnées sphériques $(r, theta, phi)$. On s'intéresse au champ vectoriel $va("OM") = x ex + y ey + z ez = r er$ et on donne l'expression de l'opérateur divergence en coordonnées sphériques :
$ div(va(A)) = 1/r^2 pdv((r^2 A_r), r) + 1/(r sin(theta)) pdv((sin(theta) A_theta), theta) + 1/(r sin(theta)) pdv(A_phi, phi) $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$3$])[$div(x ex + y ey + z ez)$][
        $ 1 + 1 + 1 = 3 $
    ],
    question(réponse: [$3$])[$div(r er)$][
        $ 1/r^2 pdv((r^2 times r), r) = (3 r^2)/r^2 = 3 $
        C'est le même champ : on retrouve la même valeur.
    ],
)

On munit l'espace de dimension 2 d'un système de coordonnées polaires $(r, theta)$. On s'intéresse au champ vectoriel $va("OM") = x ex + y ey = r er$.

#question(réponse: [ⓑ])[
    La divergence de ce champ (définie dans l'entrainement *1.8*), en tout point, vaut :
    #choix[1][2][3][4]
][
    Réponse ⓑ. $1/r pdv((r times r), r) = (2 r)/r = 2$
]
