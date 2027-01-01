#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "22.1",
    titre: "Calcul d'aires",
    durée: 1,
    sans-calculatrice: true,
)

#let figure-cotée(dessin) = box(baseline: 100% - 1em, canvas(length: 1cm, dessin))
#let trait = 0.6pt

#let rectangle = figure-cotée({
    import cetz.draw: *
    rect((0, 0), (2.4, 1.2), stroke: trait)
    content((-0.05, 0.6), anchor: "east", padding: 0.08)[4]
    content((1.2, -0.05), anchor: "north", padding: 0.08)[8]
})
#let triangle-rectangle = figure-cotée({
    import cetz.draw: *
    line((0, 0), (2, 0), (0, 1.5), close: true, stroke: trait)
    content((-0.05, 0.75), anchor: "east", padding: 0.08)[3]
    content((1, -0.05), anchor: "north", padding: 0.08)[4]
    content((1, 0.8), anchor: "south-west", padding: 0.08)[5]
})
#let disque = figure-cotée({
    import cetz.draw: *
    circle((0, 0), radius: 0.8, stroke: trait)
    line((0, 0), (0.8, 0), stroke: trait)
    content((0.4, 0.02), anchor: "south", padding: 0.08)[2]
})
#let triangle = figure-cotée({
    import cetz.draw: *
    line((0, 0), (2.56, 0), (0.32, 1.6), close: true, stroke: trait)
    line((0.32, 0), (0.32, 1.6), stroke: trait)
    content((0.32, 0.7), anchor: "west", padding: 0.08)[5]
    content((1.28, -0.05), anchor: "north", padding: 0.08)[8]
})
#let sphère = figure-cotée({
    import cetz.draw: *
    circle((0, 0), radius: 0.8, stroke: trait)
    arc((0.8, 0), start: 0deg, stop: 180deg, radius: (0.8, 0.16), stroke: (dash: "dashed", thickness: 0.5pt))
    arc((-0.8, 0), start: 180deg, stop: 360deg, radius: (0.8, 0.16), stroke: trait)
    line((0, 0), (45deg, 0.8), stroke: trait)
    content((0.2, 0.35), anchor: "south-east", padding: 0.03)[2]
})

Déterminer en #unit("cm^2") l'aire des figures ci-dessous. Les calculs seront effectués avec un seul chiffre significatif et en prenant $pi approx 3$. Les longueurs portées sur les figures sont en #unit("mm").

#set par(justify: false)
#grid(
    columns: (1.15fr, 1fr, 0.85fr, 1.15fr, 0.85fr),
    column-gutter: 0.6em,
    question(réponse: [$#quan[0.3 cm^2]$])[#rectangle][
        L'aire du rectangle vaut $4 times 8 = #quan[32 mm^2] approx #quan[0.3 cm^2]$.
    ],
    question(réponse: [$#quan[6e-2 cm^2]$])[#triangle-rectangle][
        L'aire du triangle vaut $(4 times 3)/2 = #quan[6 mm^2] = #quan[6e-2 cm^2]$.
    ],
    question(réponse: [$#quan[0.1 cm^2]$])[#disque][
        L'aire du disque vaut $pi times 2^2 approx #quan[12 mm^2] approx #quan[0.1 cm^2]$.
    ],
    question(réponse: [$#quan[0.2 cm^2]$])[#triangle][
        L'aire du triangle vaut $(8 times 5)/2 = #quan[20 mm^2] = #quan[0.2 cm^2]$.
    ],
    question(réponse: [$#quan[0.5 cm^2]$])[#sphère][
        L'aire de la sphère vaut $4 pi times 2^2 approx #quan[48 mm^2] approx #quan[0.5 cm^2]$.
    ],
)
