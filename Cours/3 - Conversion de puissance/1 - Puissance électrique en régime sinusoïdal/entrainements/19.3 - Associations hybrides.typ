#import "@local/prepa:0.1.1": *
#import "schémas.typ": dipôle-AB, dipôle-ApBp, nb

#show: entrainement.with(
    numéro: "19.3",
    titre: "Associations hybrides",
    durée: 3,
)

#grid(
    columns: (1fr, auto, auto),
    column-gutter: 1.5em,
    [
        On considère les deux dipôles ci-contre, alimentés avec une pulsation $omega = #quan[1.0e4 rad/s]$.

        Celui de gauche modélise l'étage capacitif d'un dispositif abaisseur de tension quand celui de droite modélise un sèche-cheveux.
    ],
    dipôle-AB,
    dipôle-ApBp,
)

#question(réponse: [ⓒ])[
    Quelle est l'expression correcte de l'impédance (en #unit("Ω")) pour le dipôle AB pour lequel on choisit $R = #quan[10 Ω]$ et $C = #quan[10 uF]$ ?
    #choix[$underline(Z) = 10 times 10/(#nb("1.0") + #nb("1.0") j)$][$underline(Z) = 5 times (#nb("1.0") - #nb("3.0") j)/(#nb("1.0") - 20 j)$][$underline(Z) = 10 times (#nb("2.0") + #nb("1.0") j)/(#nb("1.0") + #nb("1.0") j)$][$underline(Z) = 5 times (#nb("3.0") - #nb("2.0") j)$]
][
    Réponse ⓒ. Le condensateur et la résistance en parallèle ont pour impédance $underline(Z)_(R C) = R/(1 + j R C omega)$. On ajoute la résistance en série :
    $ underline(Z) = R + R/(1 + j R C omega) = R (2 + j R C omega)/(1 + j R C omega) quad "avec" quad R C omega = #nb("1.0") $
]

#let (Z1, Z2) = (10 * calc.sqrt(5 / 2), 5 * calc.sqrt(5 / 2))
#grid(
    columns: (1fr, 1.3fr),
    column-gutter: 1.5em,
    question(réponse: [$abs(underline(Z)) = #qty(calc.round(Z1), "Ω")$])[Calculer le module de cette impédance.][
        $abs(underline(Z)) = 10 times sqrt(2^2 + 1^2)/sqrt(1^2 + 1^2) thick unit("Ω") = #qty(calc.round(Z1), "Ω")$
    ],
    question(réponse: [$cos(phi) = #num(calc.round(15 / Z1, digits: 2))$])[Pour ce même dipôle, calculer le facteur de puissance.][
        $underline(Z) = 10 times ((2 + j)(1 - j))/2 thick unit("Ω") = (15 - 5 j) thick unit("Ω")$, donc $cos(phi) = Re(underline(Z))/abs(underline(Z)) = #num(calc.round(15 / Z1, digits: 2))$.
    ],
)

#question(réponse: [ⓑ])[
    Quelle est l'expression correcte de l'impédance (en #unit("Ω")) pour le dipôle $upright(A)' upright(B)'$ pour lequel on choisit $R = #quan[10 Ω]$ et $L = #quan[2.0 mH]$ ?
    #choix[$underline(Z) = 5 times (#nb("1.0") + #nb("1.0") j)/(#nb("1.0") + #nb("2.0") j)$][$underline(Z) = 5 times (#nb("1.0") + #nb("2.0") j)/(#nb("1.0") + #nb("1.0") j)$][$underline(Z) = #nb("2.5")/(#nb("3.0") + #nb("2.0") j)$][$underline(Z) = 5 times (#nb("3.0") + #nb("2.0") j)$]
][
    Réponse ⓑ. La résistance et la bobine en série ont pour impédance $underline(Z)_(R L) = R + j L omega$. En parallèle avec la résistance :
    $ underline(Z) = (R (R + j L omega))/(2 R + j L omega) = (10 times (10 + 20 j))/(20 + 20 j) thick unit("Ω") = 5 times (#nb("1.0") + #nb("2.0") j)/(#nb("1.0") + #nb("1.0") j) thick unit("Ω") $
]

#grid(
    columns: (1fr, 1.3fr),
    column-gutter: 1.5em,
    question(réponse: [$abs(underline(Z)) = #qty(calc.round(Z2, digits: 1), "Ω")$])[Calculer le module de cette impédance.][
        $abs(underline(Z)) = 5 times sqrt(1^2 + 2^2)/sqrt(1^2 + 1^2) thick unit("Ω") = #qty(calc.round(Z2, digits: 1), "Ω")$
    ],
    question(réponse: [$cos(phi) = #num(calc.round(7.5 / Z2, digits: 2))$])[Pour ce même dipôle, calculer le facteur de puissance.][
        $underline(Z) = 5 times ((1 + 2 j)(1 - j))/2 thick unit("Ω") = (#nb("7.5") + #nb("2.5") j) thick unit("Ω")$, donc $cos(phi) = Re(underline(Z))/abs(underline(Z)) = #num(calc.round(7.5 / Z2, digits: 2))$.
    ],
)
