#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "11.9",
    titre: "Isolation thermique d'un mur",
    durée: 2,
)

#let (S-tot, S-f, eb, λb, ei, λi, Rf, ΔT) = (7.5, 1.2, 0.20, 0.70, 0.12, 0.036, 0.70, 15)
#let S = S-tot - S-f
#let Rb = eb / (λb * S)
#let Ri = ei / (λi * S)
#let Rmur = Rb + Ri
#let Rtot = Rmur * Rf / (Rmur + Rf)

#let mur = canvas(length: 0.8cm, {
    import cetz.draw: *
    let h = 2.5
    let cote = (mark: (symbol: "stealth", fill: black, scale: 0.45), stroke: 0.5pt)
    // Vue en coupe : les épaisseurs sont à l'échelle 20 / 12.
    let (b, i) = (0.75, 0.45)
    rect((0, 0), (b, h), fill: luma(88%), stroke: 0.4pt + luma(50%))
    let n = 10
    for k in range(n) {
        let y = k * h / n
        rect((0, y + 0.03), (b, y + h / n - 0.03), fill: luma(65%), stroke: 0.4pt + luma(40%))
    }
    rect((b, 0), (b + i, h), stroke: 0.4pt + luma(40%))
    line(..range(2 * n + 1).map(k => (b + if calc.even(k) { 0 } else { i }, k * h / (2 * n))), stroke: 0.4pt)
    line((0, h + 0.15), (b, h + 0.15), ..cote)
    content((b / 2, h + 0.42), text(9pt, $e_"b"$))
    line((b, h + 0.15), (b + i, h + 0.15), ..cote)
    content((b + i / 2, h + 0.42), text(9pt, $e_"i"$))
    content((0.6, -0.35), text(9pt)[Vue en coupe])
    // Vue de face : les surfaces sont à l'échelle.
    let x = 2
    rect((x, 0), (x + 3, h), fill: luma(95%), stroke: 0.6pt + luma(50%))
    rect((x + 0.5, 0.95), (x + 1.6, 2.04), fill: rgb("#b3b3ff"), stroke: 0.6pt + blue)
    content((x + 1.05, 1.5), $S_"f"$)
    content((x + 2.4, 0.4), $S_"tot"$)
    content((x + 1.5, -0.35), text(9pt)[Vue de face])
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un pan de mur de surface totale $S_"tot" = #quan[7.5 m^2]$ est composé d'un mur de brique d'épaisseur $e_"b" = #quan[20 cm]$, de conductivité thermique $lambda_"b" = #quan[0.70 W/m/K]$, et d'un isolant en fibre de bois d'épaisseur $e_"i" = #quan[12 cm]$, de conductivité thermique $lambda_"i" = #quan[0.036 W/m/K]$. Une fenêtre de surface $S_"f" = #quan[1.2 m^2]$, de résistance thermique $R_"f" = #quan[0.70 K/W]$, est percée dans le mur. La température intérieure est $T_"int" = #quan[20 °C]$, la température extérieure vaut $T_"ext" = #quan[5 °C]$. La résistance thermique d'une surface $S$ plane d'épaisseur $e$ est $R_"th, plan" = e/(lambda S)$.

        Quelle est la valeur de la résistance thermique :
        #grid(
            columns: (1fr, 1fr),
            column-gutter: 1em,
            question(réponse: [$R_"b" = #qty(Rb, "K/W", chiffres: 2)$])[$R_"b"$ de la brique ?][
                La surface de brique est $S = S_"tot" - S_"f" = #quan[6.3 m^2]$, donc
                $ R_"b" = e_"b"/(lambda_"b" S) = #qty(Rb, "K/W", chiffres: 2) $
            ],
            question(réponse: [$R_"i" = #qty(calc.round(Ri, digits: 2), "K/W")$])[$R_"i"$ de l'isolant ?][
                $ R_"i" = e_"i"/(lambda_"i" S) = #qty(calc.round(Ri, digits: 2), "K/W") $
            ],
        )
    ],
    mur,
)

// Les montages : R donne une résistance verticale centrée en (x, y).
#let montage(fils) = circuit(length: 0.75cm, {
    import zap: *
    import cetz.draw: line
    let R(nom, x, y) = resistor(nom, (x, y - 0.65), (x, y + 0.65), label: (content: $R_nom$, anchor: "south", distance: 3pt), scale: 0.65)
    fils(R, (..points) => line(..points, stroke: 0.6pt))
})

#question(réponse: [ⓒ])[
    Parmi les montages suivants, lequel correspond à la situation étudiée ?
    #align(center, grid(
        columns: 3,
        column-gutter: 4em,
        row-gutter: 0.5em,
        align: center + horizon,
        montage((R, fil) => {
            R("f", 0, 0)
            R("b", 1.3, 0)
            R("i", 2.6, 0)
            for y in (-0.65, 0.65) {
                fil((0, y), (2.6, y))
                fil((1.3, y), (1.3, 1.5 * y))
            }
        }),
        montage((R, fil) => {
            R("f", 0.8, 1.3)
            R("i", 0, 0)
            R("b", 1.6, 0)
            for y in (-0.65, 0.65) { fil((0, y), (1.6, y)) }
            fil((0.8, 1.95), (0.8, 2.2))
            fil((0.8, -0.65), (0.8, -0.9))
        }),
        montage((R, fil) => {
            R("f", 0, 0.65)
            R("b", 1.6, 1.3)
            R("i", 1.6, 0)
            fil((0, 1.3), (0, 1.95), (1.6, 1.95))
            fil((0, 0), (0, -0.65), (1.6, -0.65))
            fil((0.8, 1.95), (0.8, 2.2))
            fil((0.8, -0.65), (0.8, -0.9))
        }),
        [ⓐ], [ⓑ], [ⓒ],
    ))
][
    Réponse ⓒ. Le même flux thermique traverse la brique puis l'isolant : ils sont en série. Le mur et la fenêtre sont soumis au même écart de température : ils sont en parallèle.
]

#question(réponse: [$R_"th,tot" = #qty(calc.round(Rtot, digits: 2), "K/W")$])[
    Quelle est la résistance thermique globale $R_"th,tot"$ du mur ?
][
    La brique et l'isolant ont pour résistance $R_"mur" = R_"b" + R_"i" = #qty(calc.round(Rmur, digits: 2), "K/W")$, en parallèle avec celle de la fenêtre :
    $ R_"th,tot" = (R_"mur" R_"f")/(R_"mur" + R_"f") = #qty(calc.round(Rtot, digits: 2), "K/W") $
]

#question(réponse: [ⓐ])[
    En considérant que les échanges thermiques ne peuvent se faire qu'à travers cette paroi, quelle puissance thermique $phi$ doit développer le système de chauffage pour maintenir cet écart de température ?
    #choix[#quan[47.5 W]][#quan[475 W]][#quan[4.75 kW]]
][
    Réponse ⓐ. Le chauffage compense les pertes : $phi = (T_"int" - T_"ext")/R_"th,tot" = #quan[15 K]/#qty(calc.round(Rtot, digits: 3), "K/W") = #qty(calc.round(ΔT / Rtot, digits: 1), "W")$.
]
