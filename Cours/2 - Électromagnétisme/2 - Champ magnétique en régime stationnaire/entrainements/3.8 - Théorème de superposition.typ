#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.8",
    titre: "Théorème de superposition",
    durée: 1,
)

#let schéma = canvas(length: 0.29cm, {
    import cetz.draw: *
    quadrillage((-12, -12), (8, 7))
    solénoïde(-11.5, -4, 4, text(8pt)[solénoïde (1)])
    solénoïde(-11.5, -4, 4, text(8pt)[solénoïde (2)], vertical: true)
    content((-7, 4.6), anchor: "south", text(blue, $I_1$))
    content((4.6, -7), anchor: "west", text(blue, $I_2$))
    line((-4, 0), (6, 0), ..trait-fléché())
    content((6, 0), anchor: "west", padding: 0.3, $x$)
    line((0, -4), (0, 5), ..trait-fléché())
    content((0, 5), anchor: "south", padding: 0.2, $y$)
    line((0, 0), (3, 0), ..trait-fléché(couleur: blue, épaisseur: 1.5pt, échelle: 0.8))
    content((0.5, 0.3), anchor: "south-west", text(blue, $va(B_1)("O")$))
    content((-0.2, -0.3), anchor: "north-east")[O]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        // Cahier : B1(O) = μ0 n1 I1 ex, qui est le champ à l'intérieur du solénoïde.
        // Dehors, il est bien plus faible (0,15 μ0 n1 I1 sur ce dessin) : d'où le
        // coefficient α, ajouté ici et dans les propositions.
        Deux solénoïdes longs, de même rayon, parcourus par des courants stationnaires d'intensités $I_1$ et $I_2$, sont positionnés perpendiculairement entre eux et à égale distance d'un point O. En ce point, à l'extérieur des solénoïdes, le champ magnétostatique produit par le solénoïde (1) s'écrit $va(B_1)("O") = alpha mu_0 n_1 I_1 ex$, avec $n_1$ le nombre de spires par unité de longueur du solénoïde (1) et $alpha$ un coefficient positif qui ne dépend que du rayon et de la distance à O.

        #question(réponse: [$va(B_2)("O") = -alpha mu_0 n_2 I_2 ey$])[
            Par analogie avec l'expression fournie pour le solénoïde (1), écrire le champ magnétostatique produit par le solénoïde (2) au point O.
        ][
            Les deux solénoïdes ont le même rayon et sont à la même distance de O, donc $alpha$ est le même. D'après la règle de la main droite, le champ créé par le solénoïde (2) sur son axe est dirigé vers le bas :
            $ va(B_2)("O") = -alpha mu_0 n_2 I_2 ey $
            où $n_2$ est le nombre de spires par unité de longueur du solénoïde (2).
        ]

        #question(réponse: [ⓓ])[
            D'après le théorème de superposition, comment s'écrit alors le champ total produit au point O ?
            #choix(colonnes: 2)[$va(B)("O") = alpha mu_0 (n_1 I_1 + n_2 I_2) ez$][$va(B)("O") = alpha mu_0 (n_1 I_1 - n_2 I_2) ez$][$va(B)("O") = alpha mu_0 (n_1 I_1 - n_2 I_2) (ex + ey)$][$va(B)("O") = alpha mu_0 (n_1 I_1 ex - n_2 I_2 ey)$]
        ][
            Réponse ⓓ. $va(B)("O") = va(B_1)("O") + va(B_2)("O")$.
        ]
    ],
    schéma,
)
