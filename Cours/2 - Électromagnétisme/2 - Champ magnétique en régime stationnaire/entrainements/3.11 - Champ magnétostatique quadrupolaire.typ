#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.11",
    titre: "Champ magnétostatique quadrupolaire",
    durée: 1,
)

// Une carte de champ dans un disque de rayon 1, avec son centre O.
#let carte(lettre, lignes, O-ancre: "north-east") = canvas(length: 1.45cm, {
    import cetz.draw: *
    lignes
    circle((0, 0), radius: 1, stroke: 1pt)
    for a in (45deg, 135deg) { line((a, 0.05), (a, -0.05), stroke: 0.7pt) }
    content((0, 0), anchor: O-ancre, padding: 0.06, box(fill: white, inset: 0.5pt, text(9pt)[O]))
    content((-0.88, 0.88), lettre)
})

// Les hyperboles x² − y² = ±c, tournées de l'angle φ, et arrêtées au bord du
// disque. Des valeurs de c régulièrement espacées donnent le même flux entre
// deux lignes voisines. Le sens est alterné d'une branche à la suivante : c'est
// le champ (ky, kx) pour φ = 0, et (−kx, ky) pour φ = 45°.
#let hyperboles(φ) = {
    import cetz.draw: *
    for k in range(4) {
        let s = if calc.even(k) { 1 } else { -1 }
        for c in (0.1, 0.3, 0.5, 0.7) {
            let u = 1 / c
            let t-max = calc.ln(u + calc.sqrt(u * u - 1)) / 2
            let P(t) = {
                let (x, y) = (calc.sqrt(c) * calc.cosh(t), s * calc.sqrt(c) * calc.sinh(t))
                let α = φ + k * 90deg
                (x * calc.cos(α) - y * calc.sin(α), x * calc.sin(α) + y * calc.cos(α))
            }
            line(..range(41).map(i => P(t-max * (i / 20 - 1))), stroke: 0.6pt + blue)
            pointe(P(-0.02), P(0.06), couleur: blue, échelle: 0.5)
        }
    }
}

// Un champ uniforme, incliné de l'angle φ.
#let uniforme(φ) = {
    import cetz.draw: *
    for i in range(8) {
        let y = (i - 3.5) * 0.24
        let x = calc.sqrt(1 - y * y)
        let P(x) = (x * calc.cos(φ) - y * calc.sin(φ), x * calc.sin(φ) + y * calc.cos(φ))
        line(P(-x), P(x), stroke: 0.6pt + blue)
        pointe(P(0.2), P(0.32), couleur: blue, échelle: 0.5)
    }
}

#let points = {
    import cetz.draw: *
    for (p, nom, ancre) in (((-0.25, 0.25), [M], "south"), ((-0.07, 0.997), [N], "south")) {
        circle(p, radius: 0.045, fill: red, stroke: none)
        content(p, anchor: ancre, padding: 0.06, text(9pt, red, nom))
    }
}

#let base = canvas(length: 0.8cm, {
    import cetz.draw: *
    line((0, 0), (0.9, 0), ..trait-fléché())
    content((0.9, 0), anchor: "west", padding: 0.08, $ex$)
    line((0, 0), (0, 0.9), ..trait-fléché())
    content((0, 0.9), anchor: "south", padding: 0.08, $ey$)
    sortant((0, 0), rayon: 0.13, couleur: black, fond: white)
    content((-0.13, 0), anchor: "east", padding: 0.05, $ez$)
})

#block(breakable: false)[
En repérage cartésien et dans le plan d'équation $z = 0$, les composantes du champ magnétostatique créé par un quadrupôle sont $B_x = k y$, $B_y = k x$ et $B_z = 0$, avec $k$ une constante non nulle.

// Cahier : cartes numérotées de 1 à 4 ; ici ⓐ, ⓑ, ⓒ et ⓓ, dans le même ordre.
// Sur la première, les flèches de la moitié du bas étaient à l'envers : le champ
// changeait brusquement de sens en traversant l'axe (Ox).
#align(center, grid(
    columns: 5,
    column-gutter: 1.3em,
    align: horizon,
    carte([ⓐ], hyperboles(45deg) + points, O-ancre: "west"),
    carte([ⓑ], hyperboles(0deg), O-ancre: "south"),
    carte([ⓒ], uniforme(0deg), O-ancre: "east"),
    carte([ⓓ], uniforme(45deg), O-ancre: "north"),
    base,
))
]

#question(réponse: [ⓑ])[
    Quelle carte de champ correspond à l'expression du champ donnée ci-dessus ?
][
    La carte ⓑ. Aux points où $x = 0$, le champ s'écrit $va(B) = k y ex$ : il est perpendiculaire à l'axe $(O y)$. Cela élimine ⓐ, où il est parallèle à cet axe, et ⓓ, où il est incliné à #quan[45 °]. Aux points où $y = 0$, il s'écrit $va(B) = k x ey$ : il est perpendiculaire à l'axe $(O x)$, ce qui élimine ⓒ.
]

#question(réponse: [ⓑ])[
    En ce qui concerne la carte de champ ⓐ, quelle est la proposition valide ?
    #choix[$va(B)("M") = va(B)("N")$][$B("M") < B("N")$][$B("M") > B("N")$]
][
    Réponse ⓑ. Le champ magnétique est à flux conservatif, et les lignes de champ se resserrent de M à N : le champ est plus intense en N qu'en M.
]
