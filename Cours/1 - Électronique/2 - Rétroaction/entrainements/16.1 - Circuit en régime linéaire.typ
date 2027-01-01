#import "@local/prepa:0.1.1": *
#import "schémas.typ": montage, point

#show: entrainement.with(
    numéro: "16.1",
    titre: "Circuit en régime linéaire",
    durée: 1,
)

Pour chacun des circuits ci-dessous, choisir la phrase qui convient.
#choix(colonnes: 2)[L'ALI fonctionne vraisemblablement en régime linéaire.][L'ALI fonctionne vraisemblablement en régime saturé.][On ne peut pas répondre.]

#let montage-a = montage(échelle: 0.65cm, {
    import zap: *
    opamp("ALI", (0, 0))
    wire((-0.9, 0.45), (-1.4, 0.45), (-1.4, 1.3), (1.4, 1.3), (1.4, 0))
    wire((-2.2, -0.45), (-0.9, -0.45))
    wire((0.9, 0), (2.2, 0))
    for p in ((-2.2, -0.45), (1.4, 0), (2.2, 0)) { point(p) }
})

// L'entrée non-inverseuse est en haut : c'est elle que R relie à la sortie.
#let montage-b = montage(échelle: 0.65cm, {
    import zap: *
    opamp("ALI", (0, 0), invert: true)
    wire((-0.9, 0.45), (-1.4, 0.45), (-1.4, 1.4))
    resistor("R", (-1.4, 1.4), (1.4, 1.4), label: $R$)
    wire((1.4, 1.4), (1.4, 0))
    capacitor("C", (-3.4, -0.45), (-1.4, -0.45), label: (content: $C$, anchor: "south"))
    wire((-1.4, -0.45), (-0.9, -0.45))
    wire((0.9, 0), (2.2, 0))
    for p in ((-3.4, -0.45), (1.4, 0), (2.2, 0)) { point(p) }
})

#let montage-c = montage(échelle: 0.65cm, {
    import zap: *
    opamp("ALI", (0, 0))
    resistor("R3", (-1.4, 1.4), (1.4, 1.4), label: $R_3$)
    wire((-1.4, 1.4), (-1.4, 0.45))
    wire((1.4, 1.4), (1.4, 0))
    resistor("R2", (-4.4, 1.4), (-2.3, 1.4), label: $R_2$)
    resistor("R1", (-4.4, 0.45), (-2.3, 0.45), label: (content: $R_1$, anchor: "south"))
    wire((-2.3, 1.4), (-2.3, 0.45), (-0.9, 0.45))
    wire((-1.6, -0.45), (-0.9, -0.45))
    wire((0.9, 0), (2.2, 0))
    for p in ((-4.4, 1.4), (-4.4, 0.45), (-2.3, 0.45), (-1.4, 0.45), (-1.6, -0.45), (1.4, 0), (2.2, 0)) { point(p) }
})

#let montage-d = montage(échelle: 0.65cm, {
    import zap: *
    opamp("ALI", (0, 0))
    let (xC, bas) = (-2.6, -3.3)
    resistor("R", (xC, 1.4), (1.4, 1.4), label: $R$)
    wire((-0.9, 0.45), (xC, 0.45), (xC, 1.4))
    capacitor("C", (xC, 0.45), (xC, bas), label: (content: $C$, anchor: "south"))
    wire((-0.9, -0.45), (-1.4, -0.45), (-1.4, -1.4))
    resistor("R2", (-1.4, -1.4), (1.4, -1.4), label: (content: $R_2$, anchor: "south"))
    wire((1.4, 1.4), (1.4, -1.4))
    resistor("R1", (-1.4, -1.4), (-1.4, bas), label: $R_1$)
    wire((xC, bas), (2.2, bas))
    frame("masse", (-1.4, bas))
    wire((0.9, 0), (2.2, 0))
    for p in ((xC, 0.45), (-1.4, -1.4), (-1.4, bas), (1.4, 0), (2.2, 0)) { point(p) }
})

#set par(justify: false)
#grid(
    columns: (auto,) * 4,
    column-gutter: 1fr,
    question(réponse: [ⓐ])[#box(baseline: 100% - 0.7em, montage-a)][
        #block(width: 3.2cm)[Réponse ⓐ. La rétroaction est négative.]
    ],
    question(réponse: [ⓑ])[#box(baseline: 100% - 0.7em, montage-b)][
        #block(width: 3.6cm)[Réponse ⓑ. La rétroaction est positive.]
    ],
    question(réponse: [ⓐ])[#box(baseline: 100% - 0.7em, montage-c)][
        #block(width: 4cm)[Réponse ⓐ. La rétroaction est négative.]
    ],
    question(réponse: [ⓒ])[#box(baseline: 100% - 0.7em, montage-d)][
        #block(width: 4.2cm)[Réponse ⓒ. Il y a deux rétroactions, une négative et une positive : on ne peut pas prédire le régime de fonctionnement de l'ALI.]
    ],
)
