#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "11.14",
    titre: "Choix d'un isolant",
    durée: 2,
    lettres: false,
)

// Nom, λ (W/m/K), μ (kg/m³), c (J/K/kg), énergie grise massique (kWh/kg).
#let isolants = (
    ([Fibre de bois], "0.037", 150, 2000, "2"),
    ([Bottes de paille], "0.052", 100, 1550, "0.1"),
    ([Laine minérale], "0.030", 30, 900, "8"),
    ([Vermiculite], "0.050", 300, 950, "0.8"),
    ([Polystyrène expansé], "0.032", 20, 1300, "32"),
    ([Polyuréthane], "0.022", 35, 1000, "30"),
)
#let ω = 7.3e-5
// `digits` tronque sans arrondir : on arrondit d'abord.
#let dixième(x) = num(calc.round(x, digits: 1), digits: 1)
#let tableau = table.with(
    align: center + horizon,
    stroke: 0.5pt + luma(50%),
    inset: (x: 0.45em, y: 0.35em),
)

// Cahier : les capacités thermiques du tableau étaient en W/m/K.
#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        La résistance thermique surfacique $r$ d'un matériau traduit sa capacité à résister à un flux thermique. Elle dépend de l'épaisseur du matériau $e$ et de sa conductivité thermique $lambda$, selon la relation $r = e slash lambda$.

        Le déphasage thermique $Delta tau$ définit le temps que met un front de chaleur pour traverser une épaisseur donnée de matériau. Cette grandeur dépend de la masse volumique et de la capacité thermique massique du matériau, selon la relation $Delta tau = e sqrt((mu c)/(2 omega lambda))$, où $omega$ est la pulsation excitatrice associée au front de chaleur.
    ],
    {
        set text(size: 9pt)
        tableau(
            columns: 5,
            table.header[*Isolant*][$lambda$\ (#unit("W/m/K"))][$mu$\ (#unit("kg/m^3"))][$c$\ (#unit("J/K/kg"))][$cal(E)$\ (#unit("kW h/kg"))],
            ..isolants.map(((nom, λ, μ, c, E)) => (nom, num(λ), num(μ), num(c), num(E))).flatten(),
        )
    },
)

La prise en compte du déphasage thermique est notamment utile pour le confort l'été, en décalant au cœur de la nuit plus fraiche l'arrivée de la chaleur reçue par les parois extérieures durant la journée. Dans le cas de l'alternance jour/nuit, on a $omega = #quan[7.3e-5 rad/s]$.

La consommation totale d'énergie primaire non renouvelable, communément appelée _énergie grise_, permet de quantifier assez bien l'impact environnemental global d'un produit. L'énergie grise surfacique $cal(E)_"S"$ d'un isolant peut se calculer par la relation $cal(E)_"S" = mu e cal(E)$ où $cal(E)$ est l'énergie grise massique.

Un maitre d'œuvre doit choisir un isolant pour fabriquer un mur avec comme contrainte d'avoir $r >= #quan[7.0 m^2 K/W]$ et un déphasage $Delta tau >= #quan[8 h]$. Après avoir calculé l'épaisseur nécessaire pour vérifier la contrainte sur $r$ et le déphasage correspondant, le maitre d'œuvre choisira l'isolant ayant l'énergie grise surfacique la plus faible parmi ceux qui vérifient les contraintes ci-dessus.

// Cahier : épaisseur de 16 cm pour le polyuréthane (7 × 0,022 = 0,154 m) et
// déphasage de 19 h 20 pour la vermiculite (19 h 13).
#question(réponse: [Les bottes de paille])[
    Quel isolant choisira-t-il ?
][
    Les bottes de paille. L'épaisseur minimale est $e = lambda r$ avec $r = #quan[7.0 m^2 K/W]$ :
    #align(center, tableau(
        columns: 4,
        table.header[*Isolant*][$e$ (#unit("cm"))][$Delta tau$ (#unit("h"))][$cal(E)_"S"$ (#unit("kW h/m^2"))],
        ..isolants
            .map(((nom, λ, μ, c, E)) => {
                let (λ, E) = (float(λ), float(E))
                let e = 7 * λ
                let Δτ = e * calc.sqrt(μ * c / (2 * ω * λ)) / 3600
                (nom, dixième(100 * e), dixième(Δτ), dixième(μ * e * E))
            })
            .flatten(),
    ))
    Seules la fibre de bois, la paille et la vermiculite respectent $Delta tau >= #quan[8 h]$. Parmi elles, la paille a de loin la plus faible énergie grise surfacique.
]
