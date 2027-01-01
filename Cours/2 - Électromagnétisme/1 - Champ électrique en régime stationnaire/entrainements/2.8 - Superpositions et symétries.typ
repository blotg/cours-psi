#import "@local/prepa:0.1.1": *
#import "schémas.typ": base

#show: entrainement.with(
    numéro: "2.8",
    titre: "Superpositions et symétries",
    durée: 2,
)

// Cahier : M₂ est à 8 carreaux des charges, où le champ total vaudrait 5,5 ey
// avec la même échelle qu'en M₁. Il est ici à 8,5 carreaux, où il vaut 5,0 ey.
// Cahier : l'unité de champ n'est pas donnée.
#let bleu = rgb("#5555ff")
#let rouge = rgb("#ff5555")
#let carte = canvas(length: 0.42cm, {
    import cetz.draw: *
    let quadrillage = 0.3pt + luma(65%)
    for x in range(-6, 7) { line((x, -0.7), (x, 12.8), stroke: quadrillage) }
    for y in range(0, 13) { line((-6.2, y), (6.2, y), stroke: quadrillage) }
    line((0, -0.7), (0, 12.8), stroke: 1.2pt)
    let champ(départ, déplacement, couleur) = line(
        départ,
        (rel: déplacement, to: départ),
        stroke: 1.1pt + couleur,
        mark: (end: ">", fill: couleur, scale: 0.7),
    )
    let point(position, nom, ancre) = {
        circle(position, radius: 0.13, fill: black)
        content(position, anchor: ancre, padding: 0.2, box(fill: white, inset: 1pt, nom))
    }
    let (M1, M2, M3) = ((-3, 6), (0, 8.5), (3, 6))
    champ(M1, (0, 6), bleu)
    champ(M1, (-2, 2), rouge)
    champ(M2, (1, 2.5), bleu)
    champ(M2, (-1, 2.5), rouge)
    point(M1, $"M"_1$, "north-east")
    point(M2, $"M"_2$, "north-east")
    point(M3, $"M"_3$, "north-east")
    for (x, nom, couleur, ancre) in ((-3, $q_1$, bleu, "north-east"), (3, $q_2$, rouge, "north-west")) {
        circle((x, 0), radius: 0.2, fill: couleur, stroke: none)
        content((x, 0), anchor: ancre, padding: 0.2, box(fill: white, inset: 1pt, text(couleur, nom)))
    }
    content((-3, 11.6), anchor: "west", padding: 0.25, box(fill: white, inset: 1pt, text(bleu, $va(E)_1$)))
    content((-5, 8), anchor: "south", padding: 0.2, box(fill: white, inset: 1pt, text(rouge, $va(E)_2$)))
    rect((2.8, 1.75), (5.95, 4.95), fill: white, stroke: none)
    base((4, 2.95), longueur: 1, rayon: 0.25)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Sur le schéma ci-contre figurent, en $"M"_1$ et $"M"_2$, les champs électriques $va(E)_1$ et $va(E)_2$ respectivement générés par les deux charges $q_1 = +e$ et $q_2 = +e$. Un carreau correspond à une unité de champ (arbitraire) et les composantes sont arrondies à la demi-unité.

        #question(réponse: [$va(E)("M"_1) = -2 ex + 8 ey$])[
            Exprimer le champ électrique total $va(E)$ au point $"M"_1$ en fonction des vecteurs de la base.
        ][
            D'après le théorème de superposition, c'est la somme des champs produits par les deux sources :
            $ va(E)("M"_1) = 6 ey + (-2 ex + 2 ey) = -2 ex + 8 ey $
        ]

        #question(réponse: [$va(E)("M"_2) = 5 ey$])[
            Exprimer le champ électrique total $va(E)$ au point $"M"_2$ en fonction des vecteurs de la base.
        ][
            $ va(E)("M"_2) = (ex + #num("2.5") ey) + (-ex + #num("2.5") ey) = 5 ey $
        ]

        Le plan $("M"_2, ey, ez)$, nommé $cal(P)$, est un plan de symétrie de la distribution de charge.

        #question(réponse: [ⓑ et ⓒ])[
            Quelles propositions sont correctes ?
            #choix(
                colonnes: 2,
            )[$va(E)("M"_3) = -2 ex + 8 ey$][$va(E)("M"_3) = 2 ex + 8 ey$][$va(E)("M"_2) in cal(P)$][$va(E)("M"_2) perp cal(P)$]
        ][
            Réponses ⓑ et ⓒ. Le point $"M"_3$ est le symétrique du point $"M"_1$ par rapport au plan $cal(P)$, donc $va(E)("M"_3)$ est le symétrique de $va(E)("M"_1)$ par rapport à ce plan. Le point $"M"_2$ appartient au plan de symétrie, donc $va(E)("M"_2)$ aussi.
        ]
    ],
    carte,
)
