#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.11",
    titre: "Calcul de rotationnels en coordonnées cartésiennes",
    durée: 2,
)

On munit l'espace d'un repère cartésien dont le système de coordonnées est noté $(x, y, z)$. On donne l'expression de l'opérateur rotationnel dans ce système de coordonnées :
$ rot (va(A)) = (pdv(A_z, y) - pdv(A_y, z)) ex + (pdv(A_x, z) - pdv(A_z, x)) ey + (pdv(A_y, x) - pdv(A_x, y)) ez $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.9em,
    question(réponse: [$va(0)$])[$rot (3 x^2 ex + 2 b y ey - 2 c z ez)$][
        Chaque composante ne dépend que de « sa » coordonnée : le rotationnel est $va(0)$.
    ],
    question(réponse: [$-4 c exp(z/(2 c)) ex - 2 x ez$])[$rot (2 x y ex + 8 c^2 exp(z/(2 c)) ey - 6 c^2 ez)$][
        $ (0 - (8 c^2)/(2 c) exp(z/(2 c))) ex + (0 - 0) ey + (0 - 2 x) ez \ = -4 c exp(z/(2 c)) ex - 2 x ez $
    ],

    question(réponse: [$(8 x^2)/y (3 x - y) ez$])[$rot (8 x^2 y ex + (6 x^4)/y ey)$][
        $ ((24 x^3)/y - 8 x^2) ez = (8 x^2)/y (3 x - y) ez $
    ],
    question(réponse: [$2 ey$])[$rot (-x ez + z ex)$][
        $ (1 - (-1)) ey = 2 ey $
    ],

    question(réponse: [$x^2 ex - 2 x y (ey + ez) - x^2 ez$])[$rot (x^2 y ex - y x^2 (ey - ez))$][
        $ (x^2 - 0) ex + (0 - 2 x y) ey + (-2 x y - x^2) ez \ = x^2 ex - 2 x y (ey + ez) - x^2 ez $
    ],
)
