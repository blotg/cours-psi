#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.10",
    titre: "Invariances d'une distribution volumique de charge",
    durée: 1,
    lettres: false,
)

// Des tiges parallèles à ez, qui vient vers le lecteur, en bas à gauche.
#let grille = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (dx, dy, r) = (1.75, 1, 0.16)
    let normale = calc.atan2(-dy, dx)
    let flèche = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.6pt)
    line((0, 0), (0.95, 0), ..flèche)
    content((0.95, 0), anchor: "north", padding: 0.08, $ex$)
    line((0, 0), (0, 0.95), ..flèche)
    content((0, 0.95), anchor: "south", padding: 0.05, $ey$)
    line((0, 0), (-0.7, -0.4), ..flèche)
    content((-0.7, -0.4), anchor: "east", padding: 0.05, $ez$)
    for i in range(5) {
        let A = (1.9 + 1.05 * i, -0.3)
        let B = (A.at(0) + dx, A.at(1) + dy)
        let (nx, ny) = (r * calc.cos(normale), r * calc.sin(normale))
        let fond = rgb("#b3b3ff")
        circle(B, radius: r, fill: fond, stroke: 0.6pt)
        line(
            (A.at(0) + nx, A.at(1) + ny), (B.at(0) + nx, B.at(1) + ny), (B.at(0) - nx, B.at(1) - ny), (A.at(0) - nx, A.at(1) - ny),
            close: true, fill: fond, stroke: none,
        )
        for s in (-1, 1) { line((A.at(0) + s * nx, A.at(1) + s * ny), (B.at(0) + s * nx, B.at(1) + s * ny), stroke: 0.6pt) }
        circle(A, radius: r, fill: rgb("#6666ff"), stroke: 0.6pt)
        line((A, 47%, B), (A, 57%, B), stroke: 0.9pt)
    }
    for x in (0, 0.16, 0.32) {
        circle((1.55 + x, 0.5), radius: 0.035, fill: black)
        circle((8.15 + x, 0.2), radius: 0.035, fill: black)
    }
})

La grille infinie représentée ci-dessous est constituée de tiges infinies selon $ez$ et est chargée uniformément négativement.

#align(center, grille)

Soit M un point de l'espace repéré par $(x, y, z)$.

#question(réponse: [ⓑ et ⓓ])[
    Sachant que les composantes du champ électrique $va(E)$ possèdent les mêmes invariances que celles de la distribution de charge, lesquelles de ces expressions sont valides si l'étude des symétries a déjà été menée ?
    #choix(
        colonnes: 2,
    )[$va(E)(x, y, z) = E_x (y) ex + E_y (y) ey$][$va(E)(x, y, z) = E_x (x, y) ex + E_y (x, y) ey$][$va(E)(x, y, z) = E_x (x, y) + E_y (x, y)$][$norm(va(E))(x, y, z) = norm(va(E))(x, y, 0)$]
][
    Réponses ⓑ et ⓓ. Le plan $("M", ex, ey)$ est un plan de symétrie, donc $va(E)$ n'a pas de composante suivant $ez$. L'invariance par translation selon $ez$ permet d'affirmer que $E_x$ et $E_y$, et donc la norme de $va(E)$, ne dépendent pas de $z$. En revanche, ils dépendent de $x$ : la distribution n'est pas la même sur une tige et entre deux tiges. Dans ⓒ, le membre de droite n'est pas un vecteur.
]
