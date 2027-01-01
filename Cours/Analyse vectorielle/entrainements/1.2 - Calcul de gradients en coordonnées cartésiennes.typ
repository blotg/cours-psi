#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.2",
    titre: "Calcul de gradients en coordonnées cartésiennes",
    durée: 2,
)

On munit l'espace d'un repère cartésien dont le système de coordonnées est noté $(x, y, z)$. On rappelle l'expression de l'opérateur gradient dans ce système de coordonnées :
$ grad (f(x, y, z)) = pdv(f, x) ex + pdv(f, y) ey + pdv(f, z) ez $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.9em,
    question(réponse: [$(y + z + (y z)/a) ex + (x + z + (x z)/a) ey + (x + y + (x y)/a) ez$])[$grad (x y + y z + z x + (x y z)/a)$][
        On dérive par rapport à chaque variable en gardant les deux autres constantes.
        $ (y + z + (y z)/a) ex + (x + z + (x z)/a) ey + (x + y + (x y)/a) ez $
        La réponse attendue est bien un vecteur !
    ],
    question(réponse: auto)[$grad (3 x^2 + 2 a (y - z) + b^2)$][
        $ 6 x ex + 2 a ey - 2 a ez $
    ],

    question(réponse: auto)[$grad (x^2 y + y^2 z + z^2 x + a^3)$][
        $ (2 x y + z^2) ex + (x^2 + 2 y z) ey + (y^2 + 2 z x) ez $
    ],
    question(réponse: auto)[$grad (2 x y + 8 a^2 exp(z/(2 b)) - 6 c^2)$][
        $ 2 y ex + 2 x ey + (4 a^2)/b exp(z/(2 b)) ez $
    ],

    question(réponse: auto)[$grad (8 x^2 y + (6 a^4)/y - 5 b^2 z)$][
        $ 16 x y ex + (8 x^2 - (6 a^4)/y^2) ey - 5 b^2 ez $
    ],
)
