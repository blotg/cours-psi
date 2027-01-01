#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.5",
    titre: "Valeurs et projections d'un gradient",
    durée: 2,
)

On munit l'espace d'un repère cartésien dont le système de coordonnées est noté $(x, y, z)$. On donne l'expression de l'opérateur gradient dans ce système de coordonnées :
$ va(nabla)(f(x, y, z)) = pdv(f, x) ex + pdv(f, y) ey + pdv(f, z) ez $

On considère la fonction $g(x, y, z) = (x-2)^2 + (y+1)^2 + z^2 - 1$, on note $"M"(x, y, z)$ un point quelconque de l'espace et A le point de coordonnées $(-1, 1, 2)$.

#question(réponse: [$g("A") = 16$])[
    Calculer $g("A")$.
][
    $g("A") = (-1-2)^2 + (1+1)^2 + 2^2 - 1 = 9 + 4 + 4 - 1 = 16$
]

// Les trois projections, sur la même ligne que la question.
#let composantes = box(width: 1fr, baseline: 35%, choix[$grad (g) dot ex$][$grad (g) dot ey$][$grad (g) dot ez$])

#question(réponse: [ⓒ])[
    La quantité $2 z$ correspond à : #composantes
][
    Réponse ⓒ. $pdv(g, z) = 2 z$ est la projection du gradient sur $ez$.
]

#question(réponse: [ⓑ])[
    La quantité $2 y + 2$ correspond à : #composantes
][
    // Cahier : le corrigé conclut « réponse ⓒ », la table des réponses ⓑ.
    Réponse ⓑ. $pdv(g, y) = 2 (y + 1)$ est la projection du gradient sur $ey$.
]

#question(réponse: [ⓐ])[
    La quantité $2 x - 4$ correspond à : #composantes
][
    Réponse ⓐ. $pdv(g, x) = 2 (x - 2)$ est la projection du gradient sur $ex$.
]

#question(réponse: [ⓒ])[
    La quantité $va(nabla) g("M")$ correspond au vecteur :
    #set math.vec(gap: 0.3em)
    #set par(leading: 0pt)
    #choix[$vec(2(x-2), 2(y-1), 2z)$][$vec(2(y-1), 2(x+2), 2z)$][$vec(2(x-2), 2(y+1), 2z)$]
][
    Réponse ⓒ, d'après les trois composantes trouvées ci-dessus.
]

#question(réponse: [$norm(va(nabla) g("A")) = 2 sqrt(17)$])[
    Calculer $norm(va(nabla) g("A"))$.
][
    En A$(-1, 1, 2)$, le gradient a pour composantes $(-6, 4, 4)$, donc $norm(va(nabla) g("A")) = sqrt((-6)^2 + 4^2 + 4^2) = sqrt(68) = 2 sqrt(17)$.
]
