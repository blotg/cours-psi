#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.12",
    titre: "Évaporation",
    durée: 1,
)

#let verre = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (1.3, 0.32)
    let axe = -1.45
    line((axe, -0.6), (axe, 2.9), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    for (z, nom) in ((0, $z = 0$), (1.45, $z$), (2.4, $z = L$)) {
        line((axe - 0.07, z), (axe + 0.07, z), stroke: 0.6pt)
        content((axe - 0.15, z), anchor: "east", nom)
    }
    circle((0, 1.45), radius: (a, b), fill: luma(88%), stroke: none)
    content((0, 1.45), $S(z)$)
    circle((0, 0), radius: (a, b), fill: rgb("#9c9cff"), stroke: (dash: "dashed", thickness: 0.5pt))
    circle((0, 0.35), radius: (a, b), stroke: 0.6pt)
    line((-a, 0.35), (-a, -0.6), stroke: 0.6pt)
    line((a, 0.35), (a, -0.6), stroke: 0.6pt)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie la diffusion de la vapeur d'eau dans l'air dans une colonne d'air située au-dessus d'un verre. La surface libre est à l'altitude $z = 0$, l'axe vertical étant orienté vers le zénith. On considère que, à une altitude $z = L$, l'influence du verre n'est plus sensible et que la densité de molécules d'eau est nulle. On note $n_0$ sa valeur en $z = 0$. Les gaz sont modélisés par des gaz parfaits.

        #question(réponse: [ⓐ])[
            Au niveau de la surface libre, la densité en molécules d'eau s'écrit (avec $P_"sat"$ la pression de vapeur saturante) :
            #choix[$n_0 = (P_"sat" Na)/(R T)$][$n_0 = (R T)/(P_"sat" Na)$][$n_0 = (P_"sat" R)/(Na T)$][$n_0 = (P_"sat" R T)/Na$]
        ][
            Réponse ⓐ. D'après la loi des gaz parfaits, la quantité de matière de vapeur par unité de volume est $P_"sat"/(R T)$.
        ]

        #question(réponse: [ⓑ])[
            En régime stationnaire, on peut montrer que $dv(n, z, 2) = 0$. Exprimer $n(z)$ :
            #choix[$n(z) = n_0 (1 + z/L)$][$n(z) = n_0 (1 - z/L)$][$n(z) = n_0 (1 - L/z)$][$n(z) = n_0 (1 + L/z)$]
        ][
            Réponse ⓑ. $n$ est une fonction affine de $z$, qui vaut $n_0$ en $z = 0$ et s'annule en $z = L$.
        ]

        #question(réponse: [ⓓ])[
            Donner l'expression du flux $Phi$ à travers une surface orientée $S(z) ez$ située à l'altitude $z$ :
            #choix[$Phi = D S n_0/z$][$Phi = -D S n_0/z$][$Phi = -D S n_0/L$][$Phi = D S n_0/L$]
        ][
            Réponse ⓓ. $Phi = j S = -D dv(n, z) S = D S n_0/L$. On remarque que $Phi$ est indépendant de $z$ puisque l'on est en régime stationnaire.
        ]
    ],
    verre,
)
