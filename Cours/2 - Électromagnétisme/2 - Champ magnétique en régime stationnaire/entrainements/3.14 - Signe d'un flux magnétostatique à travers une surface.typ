#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.14",
    titre: "Signe d'un flux magnétostatique à travers une surface",
    durée: 1,
)

// Un disque horizontal vu en perspective. `sens` : 1 si l'avant du contour est
// parcouru vers la droite (normale vers le haut), −1 sinon. `champ` : direction
// des lignes de champ sur le dessin, dans le sens de B.
#let cas(lettre, sens, champ, B: (0.45, 1.35), points: ((-0.7, 0.24), (0, 0), (0.75, 0.24), (-0.45, -0.34), (0.5, -0.34))) = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (1.2, 0.58)
    arc((a, 0), start: 0deg, stop: 180deg, radius: (a, b), stroke: 0.7pt)
    arc((-a, 0), start: 180deg, stop: 360deg, radius: (a, b), stroke: 1.5pt)
    pointe((-0.1 * sens, -b), (0.14 * sens, -b), échelle: 0.9)
    content((-0.83, 0), text(9pt)[$(S)$])
    let (dx, dy) = champ
    // Les lignes partent du disque, ou y arrivent si le champ descend.
    for (x, y) in points {
        let (p, q) = ((x, y), (x + dx, y + dy))
        if dy == 0 { p.at(0) -= dx / 2; q.at(0) -= dx / 2 }
        if dy < 0 { (p, q) = ((x - dx, y - dy), (x, y)) }
        line(p, q, stroke: 1pt + blue)
        pointe((p, 45%, q), (p, 65%, q), couleur: blue, échelle: 0.55)
    }
    content(B, text(blue, $va(B)$))
    content((0, -b - 0.5), lettre)
})

#block(breakable: false)[
#let biais = ((-0.62, 0.26), (-0.02, 0.06), (0.8, 0.2), (-0.5, -0.36), (0.3, -0.4))
On sait que le flux $phi = integral.double va(B) dot va(dd(S))$ du champ magnétostatique $va(B)$ à travers une surface orientée $(S)$ dépend de l'orientation de cette surface (voir ci-dessous la flèche sur chaque contour).

#align(center, grid(
    columns: 6,
    column-gutter: 1fr,
    align: bottom,
    cas([ⓐ], 1, (0, 1)),
    cas([ⓑ], 1, (0, -1)),
    cas([ⓒ], -1, (0, 1)),
    cas([ⓓ], 1, (0.8, 0), B: (0.45, 0.85), points: ((-0.2, 0.34), (0.7, 0.22), (0.1, 0), (-0.3, -0.32), (0.55, -0.28))),
    cas([ⓔ], -1, (-0.35, -1), B: (0.72, 1.4), points: biais),
    cas([ⓕ], -1, (0.35, 1), B: (0.72, 1.4), points: biais),
))
]

#question(réponse: [ⓐ et ⓔ])[
    Quels sont les cas pour lesquels $phi > 0$ ?
][
    Les cas ⓐ et ⓔ. Le flux est positif si $va(B)$ et $va(dd(S))$ forment un angle aigu. La règle de la main droite donne le sens de $va(dd(S))$.
    - ⓐ et ⓑ : $va(dd(S))$ est vers le haut. Le champ est vers le haut en ⓐ, donc $phi > 0$ ; il est vers le bas en ⓑ, donc $phi < 0$.
    - ⓒ, ⓔ et ⓕ : $va(dd(S))$ est vers le bas. Le champ pointe vers le haut en ⓒ et ⓕ, donc $phi < 0$ ; il pointe vers le bas en ⓔ, donc $phi > 0$.
]

#question(réponse: [$phi = 0$])[
    Que vaut $phi$ dans le cas ⓓ ?
][
    $phi = 0$ : le champ est horizontal et $va(dd(S))$ est vertical, donc $va(B) dot va(dd(S)) = 0$. Aucune ligne de champ ne traverse la surface.
]
