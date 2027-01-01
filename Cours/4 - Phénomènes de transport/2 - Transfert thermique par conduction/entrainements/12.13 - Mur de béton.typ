#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.13",
    titre: "Mur de béton",
    durée: 3,
    sans-calculatrice: true,
)

#let (e, S, λ2) = (0.30, 2.5 * 10, 4e-2)
#let R1 = 10 / 1e3
#let λ1 = e / (R1 * S)

On considère un mur en béton d'épaisseur $e = #quan[30 cm]$, de hauteur $h = #quan[2.5 m]$ et de longueur $L = #quan[10 m]$. Les deux faces verticales isothermes de ce mur sont en contact avec l'air et sont à des températures différentes $T_1$ et $T_2$. Lorsque $abs(T_1 - T_2) = #quan[10 K]$, la puissance thermique traversant le béton est $P = #quan[1.0 kW]$.

On rappelle que la résistance thermique d'un matériau de même géométrie que ce mur est $R_"th" = e/(lambda S)$, où $e$ est l'épaisseur, $S$ l'aire des sections isothermes et $lambda$ la conductivité thermique du matériau. La résistance thermique $R_"th"$ est le rapport entre la différence de température $T_1 - T_2$ entre deux isothermes et la puissance thermique $P_(1 -> 2)$ transférée : on a $R_"th" = (T_1 - T_2)/P_(1 -> 2)$.

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$R_1 = #qty(R1, "K/W", chiffres: 2)$])[Calculer la résistance thermique de conduction du mur.][
        $ R_1 = abs(T_1 - T_2)/P = #quan[10 K]/#quan[1.0e3 W] = #qty(R1, "K/W", chiffres: 2) $
    ],
    question(réponse: [$lambda_1 = #qty(calc.round(λ1, digits: 1), "W/K/m")$])[Calculer la conductivité thermique $lambda_1$ du béton.][
        La surface du mur est $S = h L = #quan[25 m^2]$, donc
        $ lambda_1 = e/(R_1 S) = #quan[0.30 m]/(#quan[1.0e-2 K/W] times #quan[25 m^2]) = #qty(calc.round(λ1, digits: 1), "W/K/m") $
    ],
)

Deux conducteurs thermiques (1) et (2) sont en _association série_ lorsque la puissance thermique traverse le conducteur (1) puis le conducteur (2) avec une surface de jonction isotherme. La résistance thermique équivalente $R_"th"$ est alors la somme des résistances thermiques de chaque conducteur : $R_"th" = R_"th,1" + R_"th,2"$.

On isole ce mur avec une plaque de polystyrène de conductivité $lambda_2 = #quan[4.0e-2 W/K/m]$ afin que la puissance thermique traversant le mur isolé soit divisée par 5 pour le même écart de température $abs(T_1 - T_2)$.

#question(réponse: [$e_2 = #quan[4.0 cm]$])[
    Calculer l'épaisseur d'isolant nécessaire.
][
    Les deux matériaux sont en série. Pour diviser la puissance par 5 avec le même écart de température, il faut multiplier la résistance thermique par 5 : $R_1 + R_2 = 5 R_1$, donc $R_2 = 4 R_1$. Or $R_2 = e_2/(lambda_2 S)$, donc
    $ e_2 = 4 R_1 lambda_2 S = 4 times #quan[1.0e-2 K/W] times #quan[4.0e-2 W/K/m] times #quan[25 m^2] = #quan[4.0e-2 m] = #quan[4.0 cm] $
]
