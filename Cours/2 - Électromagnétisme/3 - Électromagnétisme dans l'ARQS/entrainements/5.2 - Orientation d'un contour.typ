#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "5.2",
    titre: "Orientation d'un contour",
    durée: 1,
)

// Un contour carré de côté 1, dessiné en perspective. `u`, `v` et `w` : images
// des vecteurs unitaires ex, ey et ez. `sommets` : les quatre coins, en
// coordonnées (x, y, z). La flèche est sur le premier côté, du sommet 1 au sommet 2.
#let contour(sommets, u: (-0.58, -0.26), v: (1, -0.15), w: (0, 1.12), axes: (1.75, 1, 1.25), légende) = canvas(length: 1.1cm, {
    import cetz.draw: *
    let P((x, y, z)) = (x * u.at(0) + y * v.at(0) + z * w.at(0), x * u.at(1) + y * v.at(1) + z * w.at(1))
    let axe = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    let (lx, ly, lz) = axes
    line((0, 0), P((lx, 0, 0)), ..axe)
    content(P((lx, 0, 0)), anchor: "north", padding: 0.1, $x$)
    line((0, 0), P((0, ly, 0)), ..axe)
    content(P((0, ly, 0)), anchor: "north", padding: 0.1, $y$)
    line((0, 0), P((0, 0, lz)), ..axe)
    content(P((0, 0, lz)), anchor: "south", padding: 0.08, $z$)
    line(..sommets.map(P), close: true, stroke: 1.3pt)
    let (A, B) = sommets.slice(0, 2).map(P)
    line((A, 40%, B), (A, 68%, B), stroke: none, mark: (end: ">", fill: black, scale: 1.1))
    content((0, -0.85), légende)
})

On associe à un contour orienté son vecteur normal en utilisant la règle dite de la main droite ou du tire-bouchon. Quelle représentation du contour pourrait correspondre aux vecteurs suivants ? _La réponse peut être « aucune » !_

#align(center, grid(
    columns: 4,
    column-gutter: 2.5em,
    // Plan (Oyz) : le côté du bas est parcouru vers +y.
    contour(((0, -0.5, 0), (0, 0.5, 0), (0, 0.5, 1), (0, -0.5, 1)))[ⓐ],
    // Plan horizontal : le côté de droite est parcouru vers −x.
    contour(((0.5, 0.5, 0.7), (-0.5, 0.5, 0.7), (-0.5, -0.5, 0.7), (0.5, -0.5, 0.7)))[ⓑ],
    // Plan (Oxz) : le côté du haut est parcouru vers +x.
    contour(((-0.5, 0, 1), (0.5, 0, 1), (0.5, 0, 0), (-0.5, 0, 0)))[ⓒ],
    // Plan (Oxz), autre point de vue : le côté des x négatifs est descendant.
    contour(
        ((-0.5, 0, 1), (-0.5, 0, 0), (0.5, 0, 0), (0.5, 0, 1)),
        u: (0.9, -0.2),
        v: (0.75, 0.23),
    )[ⓓ],
))

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [ⓓ])[$-ey$][
        Réponse ⓓ. Le contour descend du côté des $x$ négatifs et remonte du côté des $x$ positifs : il tourne de $ex$ vers $ez$, et $ex and ez = -ey$.
    ],
    question(réponse: [Aucune])[$-ex$][
        Aucune. Seul ⓐ est dans le plan $(O y z)$, mais son vecteur normal est $+ex$.
    ],
    question(réponse: [ⓑ])[$ez$][
        Réponse ⓑ. Du côté des $y$ positifs, le contour est parcouru selon $-ex$ : il tourne de $ex$ vers $ey$, et $ex and ey = ez$.
    ],
    question(réponse: [ⓐ])[$ex$][
        Réponse ⓐ. Le côté du bas est parcouru selon $+ey$, puis le contour remonte : il tourne de $ey$ vers $ez$, et $ey and ez = ex$.
    ],
)
