#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.14",
    titre: "Signe d'un flux électrostatique à travers une surface",
    durée: 1,
)

// Un contour circulaire horizontal, dont l'avant (en gras) est parcouru vers la
// droite (`avant: 1`) ou vers la gauche (−1), et cinq lignes du champ E.
#let cas(avant, champ, nom) = canvas(length: 0.72cm, {
    import cetz.draw: *
    let (a, b) = (1.2, 0.6)
    circle((0, 0), radius: (a, b), stroke: 0.6pt)
    let (cx, cy) = champ
    for (x, y) in ((-0.62, 0.3), (0.72, 0.3), (0, 0.12), (-0.42, -0.2), (0.42, -0.2)) {
        // Les lignes partent de la surface, sauf si le champ lui est parallèle.
        let A = if cy == 0 { (x - cx / 2, y) } else if cy > 0 { (x, y) } else { (x - cx, y - cy) }
        let B = (A.at(0) + cx, A.at(1) + cy)
        line(A, B, stroke: 0.8pt + blue)
        line((A, 45%, B), (A, 68%, B), stroke: none, mark: (end: ">", fill: blue, stroke: blue, scale: 0.55))
    }
    arc((-a, 0), start: 180deg, stop: 360deg, radius: (a, b), stroke: 1.5pt)
    line((-0.16 * avant, -b), (0.16 * avant, -b), stroke: none, mark: (end: ">", fill: black, scale: 0.95))
    content((-a, -0.62), anchor: "center", text(9pt)[$(S)$])
    content((0.36 + calc.abs(cx), 1.55), text(blue, $va(E)$))
    content((0, -1.05), nom)
})

Le flux $phi.alt = integral.double va(E) dot va(dd(S))$ du champ électrique $va(E)$ à travers une surface orientée $(S)$ dépend de l'orientation de cette surface (voir ci-dessous la flèche sur chaque contour).

#align(center, grid(
    columns: 6,
    column-gutter: 1.1em,
    cas(1, (0, 1.1))[ⓐ],
    cas(-1, (0, 1.1))[ⓑ],
    cas(1, (0, -1.1))[ⓒ],
    cas(-1, (0.4, 1.1))[ⓓ],
    cas(1, (0.72, 0))[ⓔ],
    cas(-1, (-0.4, -1.1))[ⓕ],
))

#grid(
    columns: (2fr, 1fr),
    column-gutter: 1em,
    question(réponse: [ⓐ et ⓕ])[
        Quels sont les cas pour lesquels $phi.alt > 0$ ?
    ][
        Les cas ⓐ et ⓕ. D'après la règle de la main droite, $va(dd(S))$ est dirigé vers le haut si l'avant du contour est parcouru vers la droite (ⓐ, ⓒ et ⓔ), vers le bas s'il est parcouru vers la gauche (ⓑ, ⓓ et ⓕ). Le flux est positif quand $va(E)$ traverse la surface dans le sens de $va(dd(S))$ : vers le haut dans le cas ⓐ, vers le bas dans le cas ⓕ.
    ],
    question(réponse: [$phi.alt = 0$])[
        Que vaut $phi.alt$ dans le cas ⓔ ?
    ][
        $phi.alt = 0$ : le champ est parallèle à la surface, donc orthogonal à $va(dd(S))$.
    ],
)
