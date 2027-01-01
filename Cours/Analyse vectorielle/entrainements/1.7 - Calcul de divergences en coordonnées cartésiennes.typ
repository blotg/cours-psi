#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.7",
    titre: "Calcul de divergences en coordonnées cartésiennes",
    durée: 2,
)

On munit l'espace d'un repère cartésien dont le système de coordonnées est noté $(x, y, z)$. On donne l'expression de l'opérateur divergence dans ce système de coordonnées :
$ div(va(A)) = pdv(A_x, x) + pdv(A_y, y) + pdv(A_z, z) $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.9em,
    question(réponse: [$6 x + 2 a - 2 b$])[$div(3 x^2 ex + 2 a y ey - 2 b z ez)$][
        $ 6 x + 2 a - 2 b $
        Pour éviter les étourderies, on peut vérifier que tous les termes de la somme ont la même dimension : celle du champ, divisée par une longueur.
    ],
    question(réponse: [$2 x + (4 a^2)/b exp(z/(2 b))$])[$div(2 x y ey + 8 a^2 exp(z/(2 b)) ez - 6 b^2 ex)$][
        $ 0 + 2 x + (8 a^2)/(2 b) exp(z/(2 b)) = 2 x + (4 a^2)/b exp(z/(2 b)) $
    ],

    question(réponse: auto)[$div(8 x^2 y ex + (6 x^4)/y ey)$][
        $ 16 x y - (6 x^4)/y^2 $
    ],
    question(réponse: [$0$])[$div(x ez + z ex)$][
        $pdv(z, x) + pdv(x, z) = 0 + 0 = 0$
    ],

    question(réponse: [$x (2 y - x)$])[$div(x^2 y ex - y x^2 (ey - ez))$][
        $ 2 x y - x^2 + 0 = x (2 y - x) $
    ],
)
