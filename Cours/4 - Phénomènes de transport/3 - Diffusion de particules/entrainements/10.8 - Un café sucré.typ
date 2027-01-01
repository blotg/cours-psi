#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.8",
    titre: "Un café sucré",
    durée: 1,
    sans-calculatrice: true,
)

#let tasse = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b, h) = (1.3, 0.3, 2.1)
    let tirets = (dash: "dashed", thickness: 0.5pt)
    // L'anse, puis la tasse par-dessus.
    for r in (0.45, 0.75) { arc((a, h / 2 - r), start: -90deg, stop: 90deg, radius: r, stroke: 0.6pt) }
    circle((0, h - 0.3), radius: (a, b), fill: luma(80%), stroke: tirets)
    circle((0, h), radius: (a, b), stroke: 0.6pt)
    arc((a, 0), start: 0deg, stop: 180deg, radius: (a, b), stroke: tirets)
    arc((-a, 0), start: 180deg, stop: 360deg, radius: (a, b), stroke: 0.6pt)
    line((-a, 0), (-a, h), stroke: 0.6pt)
    line((a, 0), (a, h), stroke: 0.6pt)
    let cote = (mark: (symbol: "stealth", fill: black, scale: 0.5), stroke: 0.5pt)
    line((-a - 0.2, 0), (-a - 0.2, h - 0.3), ..cote)
    content((-a - 0.3, h / 2 - 0.15), anchor: "east")[#quan[4 cm]]
    line((0, 0), (a * calc.cos(45deg), b * calc.sin(45deg)), ..cote)
    content((0.3, 0.4))[#quan[4 cm]]
})

#let (L, D) = (4e-2, 4e-10)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        L'équation de diffusion caractérise l'évolution temporelle de la densité particulaire due au phénomène de diffusion. En raisonnant en ordres de grandeur, cette équation fait le lien entre un temps caractéristique $tau$ et une longueur caractéristique de diffusion $L$ : on a $L = sqrt(D tau)$.

        #question(réponse: [$tau approx #qty(L * L / D, "s", chiffres: 1) approx #calc.round(L * L / D / 86400) "jours"$])[
            Le coefficient de diffusion du sucre dans le café vaut $D = #quan[4e-10 m^2/s]$. Déterminer le temps caractéristique de diffusion du sucre dans la tasse de café ci-contre.
        ][
            $ tau = L^2/D = (#quan[4e-2 m])^2/#quan[4e-10 m^2/s] = #qty(L * L / D, "s", chiffres: 1) approx #calc.round(L * L / D / 86400) "jours" $
            Mieux vaut « mélanger » son café, c'est-à-dire créer un transport par convection !
        ]

        #question(réponse: [Le sel diffuse cinq fois plus vite])[
            Un farceur a remplacé la sucrière par une salière. Sachant que le coefficient de diffusion du sel dans le café vaut $D_"sel" = #quan[20e-10 m^2/s]$, comparer le temps caractéristique de diffusion du sel à celui du sucre dans une tasse de café identique.
        ][
            $tau_"sel"/tau = D/D_"sel" = 1/5$ : le sel diffuse cinq fois plus vite, car ses ions sont plus petits que les molécules de sucre, donc plus mobiles. Le temps caractéristique reste de plusieurs jours.
        ]
    ],
    tasse,
)
