#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.15",
    titre: "Opérateur laplacien vectoriel en coordonnées cartésiennes",
    durée: 2,
    lettres: false,
)

On munit l'espace d'un repère cartésien dont le système de coordonnées est noté $(x, y, z)$. On donne l'expression de l'opérateur laplacien (vectoriel) dans ce système de coordonnées :
$ Delta (va(A)(x, y, z)) = Delta A_x ex + Delta A_y ey + Delta A_z ez $

#grid(
    columns: 2,
    column-gutter: 0.6em,
    align: horizon,
    [On dispose d'un vecteur $va(A)$ dont les coordonnées cartésiennes sont les suivantes :],
    $display(vec(gap: #0.4em, (x^2 y)/a + b z + c^2, y^2 - 5 a z, b^2 ln(z/a) + 3 x^2))$,
)

#question(réponse: [$Delta va(A) = (2 y)/a ex + 2 ey + (6 - b^2/z^2) ez$])[
    Développer $Delta va(A)$.
][
    On reprend les laplaciens scalaires calculés dans l'entrainement *1.14* : $Delta A_x = (2 y)/a$, $Delta A_y = 2$ et $Delta A_z = 6 - b^2/z^2$. On obtient
    $ Delta va(A) = (2 y)/a ex + 2 ey + (6 - b^2/z^2) ez $
]
