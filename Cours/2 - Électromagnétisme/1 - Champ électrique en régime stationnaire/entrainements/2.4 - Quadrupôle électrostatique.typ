#import "@local/prepa:0.1.1": *
#import "schémas.typ": base, charge

#show: entrainement.with(
    numéro: "2.4",
    titre: "Quadrupôle électrostatique",
    durée: 1,
)

#let quadrupôle = canvas(length: 0.8cm, {
    import cetz.draw: *
    let d = 1.2
    rect((-d, -d), (d, d), stroke: (dash: "dashed", thickness: 0.5pt))
    base((0, 0), longueur: 0.5)
    content((0.08, -0.08), anchor: "north-west", padding: 0.04)[O]
    for (x, y, signe) in ((d, d, "+"), (-d, -d, "+"), (-d, d, "-"), (d, -d, "-")) { charge((x, y), signe) }
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère la distribution de charge ci-contre.

        #question(réponse: [$(O, ex + ey, ez)$, $(O, ex - ey, ez)$ et $(O, ex, ey)$])[
            Quels sont les trois plans de symétrie de la distribution ?
        ][
            Les deux plans contenant une diagonale du carré et l'axe $(O z)$, qui échangent ou conservent des charges de même signe, et le plan qui contient les quatre charges : $(O, ex + ey, ez)$, $(O, ex - ey, ez)$ et $(O, ex, ey)$.
        ]

        #question(réponse: [$(O, ex, ez)$ et $(O, ey, ez)$])[
            Quels sont les deux plans d'antisymétrie de la distribution ?
        ][
            Les deux plans médiateurs des côtés, qui échangent des charges opposées : $(O, ex, ez)$ et $(O, ey, ez)$.
        ]
    ],
    quadrupôle,
)
