#import "@local/prepa:0.1.1": *
#import "schémas.typ": nb

#show: entrainement.with(
    numéro: "19.2",
    titre: "Association d'éléments en dérivation",
    durée: 2,
)

On considère différentes associations de dipôles en parallèle, alimentées avec une pulsation $omega = #quan[1.0e4 rad/s]$.

Pour une résistance $R$ de #quan[10 Ω] en parallèle avec une bobine $L$ d'inductance #quan[2.0 mH] :

#question(réponse: [ⓑ])[
    Quelle est l'expression correcte de l'impédance (en #unit("Ω")) ?
    #choix[$underline(Z) = (20 j)/(#nb("1.0") - 20 j)$][$underline(Z) = (20 j)/(#nb("1.0") + #nb("2.0") j)$][$underline(Z) = (#nb("1.0") + 20 j)/(#nb("2.0") j)$][$underline(Z) = (#nb("1.0") + #nb("2.0") j)/(20 j)$]
][
    Réponse ⓑ. $underline(Z) = (j R L omega)/(R + j L omega) = (200 j)/(10 + 20 j) thick unit("Ω") = (20 j)/(#nb("1.0") + #nb("2.0") j) thick unit("Ω")$
]

#set par(justify: false)
#let (module, facteur) = (20 / calc.sqrt(5), 2 / calc.sqrt(5))
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5em,
    question(réponse: [$abs(underline(Z)) = #qty(calc.round(module, digits: 1), "Ω")$])[Calculer le module de l'impédance.][
        $abs(underline(Z)) = 20/sqrt(1^2 + 2^2) thick unit("Ω") = #qty(calc.round(module, digits: 1), "Ω")$
    ],
    question(réponse: [$cos(phi) = #num(calc.round(facteur, digits: 2))$])[Calculer le facteur de puissance.][
        $underline(Z) = (20 j (1 - 2 j))/5 thick unit("Ω") = (8 + 4 j) thick unit("Ω")$, donc $cos(phi) = Re(underline(Z))/abs(underline(Z)) = 2/sqrt(5) = #num(calc.round(facteur, digits: 2))$.
    ],
)

Pour une résistance $R$ de #quan[10 Ω] en parallèle avec une bobine $L$ d'inductance #quan[2.0 mH] et avec un condensateur $C$ de capacité #quan[10 uF], également en parallèle :

#question(réponse: [ⓐ])[
    Quelle est l'expression correcte de l'impédance (en #unit("Ω")) ?
    #choix[$underline(Z) = (20 j)/(-#nb("1.0") + #nb("2.0") j)$][$underline(Z) = (20 j)/(#nb("1.0") - 20 j)$][$underline(Z) = (#nb("2.0") + 10 j)/(#nb("1.0") j)$][$underline(Z) = (#nb("1.0") - #nb("2.0") j)/(20 j)$]
][
    Réponse ⓐ. $1/underline(Z) = 1/R + 1/(j L omega) + j C omega$, donc $underline(Z) = (j R L omega)/(R + j L omega - R L C omega^2) = (200 j)/(10 + 20 j - 20) thick unit("Ω") = (20 j)/(-#nb("1.0") + #nb("2.0") j) thick unit("Ω")$.
]

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5em,
    question(réponse: [$abs(underline(Z)) = #qty(calc.round(module, digits: 1), "Ω")$])[Calculer le module de l'impédance.][
        $abs(underline(Z)) = 20/sqrt(1^2 + 2^2) thick unit("Ω") = #qty(calc.round(module, digits: 1), "Ω")$
    ],
    question(réponse: [$cos(phi) = #num(calc.round(facteur, digits: 2))$])[Calculer le facteur de puissance.][
        $underline(Z) = (20 j (-1 - 2 j))/5 thick unit("Ω") = (8 - 4 j) thick unit("Ω")$, donc $cos(phi) = 2/sqrt(5) = #num(calc.round(facteur, digits: 2))$.
    ],
)
