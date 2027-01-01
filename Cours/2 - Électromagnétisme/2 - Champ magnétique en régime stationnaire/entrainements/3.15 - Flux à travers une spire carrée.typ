#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.15",
    titre: "Flux à travers une spire carrée",
    durée: 1,
)

// Le champ règne pour x > 0. Le contour ABCD tourne dans le sens horaire : sa
// normale est vers l'arrière.
#let schéma = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, x) = (1.5, 0.85)
    let (bas, haut) = (0.65, 0.65 + a)
    rect((0, 0), (2.9, 2.6), fill: luma(80%), stroke: none)
    line((-1.6, 0), (3.1, 0), ..trait-fléché())
    for (u, nom) in ((0, [O]), (x, $x$)) {
        line((u, -0.18), (u, 0.18), stroke: 0.6pt)
        content((u, -0.18), anchor: "north", padding: 0.08, nom)
    }
    let sommets = ((x - a, haut), (x, haut), (x, bas), (x - a, bas))
    line(..sommets, close: true, stroke: 1.3pt + red)
    for i in range(4) {
        let (p, q) = (sommets.at(i), sommets.at(calc.rem(i + 1, 4)))
        pointe((p, 40%, q), (p, 62%, q), couleur: red)
    }
    for (p, nom, ancre) in sommets.zip(([A], [B], [C], [D]), ("south", "south", "north", "north")) {
        content(p, anchor: ancre, padding: 0.08, text(red, nom))
    }
    entrant((x - a / 2, 1.4), rayon: 0.13, couleur: black)
    content((x - a / 2 + 0.13, 1.4), anchor: "west", padding: 0.06, $va(n)$)
    sortant((2.1, 1.6), rayon: 0.13)
    content((2.23, 1.6), anchor: "west", padding: 0.06, text(blue, $va(B)$))
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Soit une spire carrée de côté $a$, orientée dans le sens ABCD. On note $x$ l'abscisse du côté BC. Dans le demi-espace tel que $x >= 0$ règne un champ magnétostatique $va(B)$ uniforme perpendiculaire au plan de la spire.

        #set par(justify: false)
        Exprimer le flux magnétostatique à travers la spire orientée, de normale $va(n)$, défini par #box($phi(va(B)) = integral.double va(B) dot va(n) dd(S)$).

        #grid(
            columns: (1fr, 1.2fr, 1fr),
            column-gutter: 1em,
            question(réponse: [$phi = 0$])[Pour $x < 0$][
                La spire est hors de la zone de champ : #box($phi = 0$).
            ],
            question(réponse: [$phi = -B a x$])[Pour $x in [0, a]$][
                $va(B)$ et $va(n)$ sont de sens opposés, et la partie de la spire où règne le champ a pour aire $a x$ : #box($phi = -B a x$).
            ],
            question(réponse: [$phi = -B a^2$])[Pour $x > a$][
                Toute la spire est dans la zone de champ : #box($phi = -B a^2$).
            ],
        )
    ],
    schéma,
)
