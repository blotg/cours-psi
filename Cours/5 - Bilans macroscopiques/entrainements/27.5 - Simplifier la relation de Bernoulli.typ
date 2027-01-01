#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "27.5",
    titre: "Simplifier la relation de Bernoulli",
    durée: 1,
    sans-calculatrice: true,
)

On donne l'expression usuelle de la formule de Bernoulli : $v^2/2 + g z + P/mu = "cste"$.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$v^2/2 + P/mu = "cste"$])[
        Comment se simplifie-t-elle si l'écoulement est horizontal ?
    ][
        La cote $z$ reste constante, donc le terme $g z$ aussi : #box($v^2/2 + P/mu = "cste"$).
    ],
    question(réponse: [$g z + P/mu = "cste"$])[
        Comment se simplifie-t-elle si l'écoulement est lent ?
    ][
        La vitesse $v$ est faible, on néglige le terme cinétique $v^2/2$ : #box($g z + P/mu = "cste"$).
    ],
)

#question(réponse: [$v = #qty(calc.sqrt(2 * 9.81 * 5e-2), "m/s", chiffres: 1)$])[
    On admet qu'elle s'écrit $v^2/2 = g h$ à la sortie d'une citerne de hauteur $h = #quan[5 cm]$. À quelle vitesse $v$ le fluide est-il éjecté ?
][
    $ v = sqrt(2 g h) = sqrt(2 times #num("9.81") times #num("5e-2")) = #qty(calc.sqrt(2 * 9.81 * 5e-2), "m/s", chiffres: 1) $
]
