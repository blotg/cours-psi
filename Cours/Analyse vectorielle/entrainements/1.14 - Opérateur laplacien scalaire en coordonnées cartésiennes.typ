#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.14",
    titre: "Opérateur laplacien scalaire en coordonnées cartésiennes",
    durée: 2,
)

On munit l'espace d'un repère cartésien dont le système de coordonnées est noté $(x, y, z)$. On donne l'expression de l'opérateur laplacien (scalaire) dans ce système de coordonnées :
$ Delta (f(x, y, z)) = pdv(f, x, 2) + pdv(f, y, 2) + pdv(f, z, 2) $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

// Cahier : le corrigé écrit ∂f/∂y et ∂f/∂z au lieu des dérivées secondes.
#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 0.8fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$Delta f = (2 y)/a$])[$Delta ((x^2 y)/a + b z + c^2)$][
        $pdv(f, x, 2) = (2 y)/a$, $pdv(f, y, 2) = 0$ et $pdv(f, z, 2) = 0$ :
        $ Delta f = (2 y)/a $
    ],
    question(réponse: [$Delta f = 2$])[$Delta (y^2 - 5 a z)$][
        $pdv(f, x, 2) = 0$, $pdv(f, y, 2) = 2$ et $pdv(f, z, 2) = 0$ :
        $ Delta f = 2 $
    ],
    question(réponse: [$Delta f = 6 - b^2/z^2$])[$Delta (b^2 ln(z/a) + 3 x^2)$][
        $pdv(f, x, 2) = 6$, $pdv(f, y, 2) = 0$ et $pdv(f, z, 2) = -b^2/z^2$ :
        $ Delta f = 6 - b^2/z^2 $
    ],
)
