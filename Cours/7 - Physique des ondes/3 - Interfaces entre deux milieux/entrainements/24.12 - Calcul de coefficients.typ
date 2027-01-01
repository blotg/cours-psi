#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.12",
    titre: "Calcul de coefficients",
    durée: 2,
)

#let (Zair, Zeau, Zbéton) = (1.3 * 340, 1000 * 1500, 2400 * 3100)
#let R(Z1, Z2) = calc.pow((Z1 - Z2) / (Z1 + Z2), 2)
#let T(Z1, Z2) = 4 * Z1 * Z2 / calc.pow(Z1 + Z2, 2)

Les coefficients de réflexion et de transmission en puissance sonore entre deux milieux d'impédances acoustiques $Z_1$ et $Z_2$ s'expriment :
$ R = ((Z_1 - Z_2)/(Z_1 + Z_2))^2 quad "et" quad T = (4 Z_1 Z_2)/(Z_1 + Z_2)^2 $
On rappelle que l'impédance acoustique $Z$ d'un fluide est donnée par $Z = mu c$ où $mu$ désigne sa masse volumique et où $c$ désigne la célérité de l'onde sonore ; on donne $mu_"air" = #quan[1.3 kg/m^3]$, $c_"air" = #quan[340 m/s]$, $mu_"eau" = #quan[1000 kg/m^3]$, $c_"eau" = #quan[1500 m/s]$.

// Cahier : « R = 1 », « totalement réfléchie » ; la valeur calculée est précisée.
#grid(
    columns: (1.4fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$R approx 1$])[Calculer $R$ à l'interface air/eau.][
        $Z_"air" = #num("1.3") times 340 = #qty(Zair, "kg/m^2/s")$ et $Z_"eau" = #qty(Zeau, "kg/m^2/s", chiffres: 2)$, donc $R = #num(calc.round(R(Zair, Zeau), digits: 4)) approx 1$ : l'onde sonore est presque totalement réfléchie à l'interface air/eau.
    ],
    question(réponse: [$R approx 1$])[Calculer $R$ à l'interface eau/air.][
        Permuter $Z_1$ et $Z_2$ dans l'expression de $R$ ne modifie pas sa valeur : $R approx 1$ comme précédemment.
    ],
)

On admet que l'impédance acoustique $Z$ d'un solide s'écrit $Z = rho c$ où $rho$ désigne sa masse volumique et $c$ la célérité de l'onde sonore, et on donne $rho = #quan[2400 kg/m^3]$ et $c = #quan[3100 m/s]$ pour le béton.

#question(réponse: [$T = #num(T(Zair, Zbéton), chiffres: 2)$])[
    Calculer $T$ à l'interface air/béton.
][
    $Z_"béton" = 2400 times 3100 = #qty(Zbéton, "kg/m^2/s", chiffres: 2)$, donc $T = #num(T(Zair, Zbéton), chiffres: 2)$. Comme $T << 1$, l'onde est presque totalement réfléchie.
]
