#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.10",
    titre: "Graphes et expressions d'un champ magnétique",
    durée: 1,
    lettres: false,
)

// Un graphe B(r). `morceaux` : listes de points (r, B). `a` et `Ba` : l'abscisse
// repérée et la hauteur du pointillé.
#let graphe(lettre, morceaux, a, Ba, large: 2.6) = canvas(length: 1cm, {
    import cetz.draw: *
    let haut = 1.5
    line((-0.1, 0), (large, 0), ..trait-fléché())
    content((large, 0), anchor: "west", padding: 0.08, $r$)
    line((0, -0.1), (0, haut + 0.2), ..trait-fléché())
    content((0, haut + 0.2), anchor: "south", padding: 0.05, $B(r)$)
    line((a, 0), (a, Ba * haut), stroke: (dash: "dashed", thickness: 0.5pt))
    content((a, 0), anchor: "north", padding: 0.08, $a$)
    for m in morceaux { line(..m.map(((r, B)) => (r, B * haut)), stroke: 1.2pt + red) }
    content((large / 2 + 0.1, haut + 0.4), lettre)
})

#let intervalle(r1, r2, n: 40) = range(n + 1).map(i => r1 + (r2 - r1) * i / n)
// Câble coaxial : âme de rayon a, gaine entre b et c où revient le courant.
#let (a, b, c) = (0.75, 2, 2.5)
#let gaine(r) = a / r * (c * c - r * r) / (c * c - b * b)

#block(breakable: false)[
On donne les graphes associés aux champs magnétiques créés par divers dispositifs, chacun étant parcouru par un courant d'intensité $I$.

// Cahier : graphes numérotés de 1 à 4 ; ici ⓐ, ⓑ, ⓒ et ⓓ, dans le même ordre.
#align(center, grid(
    columns: 4,
    column-gutter: 1.6em,
    graphe([ⓐ], (intervalle(0.5, 2.2).map(r => (r, 0.5 / r)),), 1.25, 0.4),
    graphe([ⓑ], (((0, 0),) + intervalle(a, 2.2).map(r => (r, a / r)),), a, 1),
    graphe([ⓒ], (((0, 0.75), (1.1, 0.75)), ((1.1, 0), (2.2, 0))), 1.1, 0.75),
    graphe(
        [ⓓ],
        (((0, 0),) + intervalle(a, b).map(r => (r, a / r)) + intervalle(b, c, n: 15).map(r => (r, gaine(r))) + ((3, 0),),),
        a,
        1,
        large: 3.3,
    ),
))
]

Le champ magnétique d'un conducteur cylindrique de rayon $a$ parcouru par un courant volumique uniforme est donné par
$ B = (mu_0 I r)/(2 pi a^2) "pour" 0 < r < a quad "et" quad B = (mu_0 I)/(2 pi r) "pour" r > a. $

#question(réponse: [ⓑ])[
    Quel graphe correspond au champ magnétique créé par ce conducteur cylindrique ?
][
    Le graphe ⓑ. Le champ est proportionnel à $r$ pour $0 < r < a$, puis inversement proportionnel à $r$ pour $r > a$. Sur le graphe ⓓ, il finit par s'annuler : c'est celui d'un câble coaxial.
]
