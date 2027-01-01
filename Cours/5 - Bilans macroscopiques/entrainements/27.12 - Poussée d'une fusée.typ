#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "27.12",
    titre: "Poussée d'une fusée",
    durée: 2,
)

On étudie le mouvement d'une fusée de masse $m(t)$ et de vitesse $va(v)(t)$ lancée depuis la Terre grâce à l'éjection des gaz issus de la combustion de ses ergols. À l'instant initial, la masse de la fusée est $m(t = 0) = m_0$. La pression de l'air autour de la fusée est supposée uniforme et le coefficient de frottement de l'air sur la fusée est noté $lambda$.

#question(réponse: auto)[
    Le champ de pesanteur $va(g)$ est supposé uniforme. Exprimer le poids de la fusée.
][
    $m(t) va(g)$
]

#question(réponse: [$-lambda va(v)$ avec $lambda > 0$])[
    Quelle forme prend la force de frottement fluide linéaire qu'elle ressent ?
][
    $-lambda va(v)$ avec $lambda > 0$ : elle s'oppose au mouvement.
]

#question(réponse: [$va(0)$])[
    Exprimer la résultante des forces de pression.
][
    La pression est uniforme sur toute la surface de la fusée : la résultante est nulle, $va(0)$.
]

#question(réponse: [$dd(va(p)) = D_m va(u) dd(t)$])[
    Les gaz sont éjectés de la fusée avec un débit massique noté $D_m$ et une vitesse relative par rapport à la fusée notée $va(u)$. Exprimer la variation $dd(va(p))$ de la quantité de mouvement des gaz éjectés, dans le référentiel de la fusée, entre les instants $t$ et $t + dd(t)$.
][
    Dans le référentiel de la fusée, les gaz ont une vitesse nulle tant qu'ils sont dans la fusée. Pendant $dd(t)$, une masse $D_m dd(t)$ est éjectée à la vitesse $va(u)$. Ainsi, $dd(va(p)) = D_m va(u) dd(t)$.
]

#question(réponse: [$va(F_"P") = -D_m va(u)$])[
    Soit $va(F_"P")$ la force de poussée subie par la fusée de la part des gaz éjectés. À partir de l'expression obtenue à la question précédente, déterminer l'expression de $va(F_"P")$.
][
    D'après la troisième loi de Newton, les gaz éjectés subissent la force $-va(F_"P")$. Leur bilan de quantité de mouvement s'écrit, dans le référentiel de la fusée, $dv(va(p), t) = -va(F_"P")$, avec $dv(va(p), t) = D_m va(u)$. Donc $va(F_"P") = -D_m va(u)$ : la poussée est opposée à la vitesse d'éjection.
]
