#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.7",
    titre: "Autour d'un cylindre chargé",
    durée: 3,
)

// Le cylindre en perspective : un cercle horizontal devient une ellipse aplatie de k,
// et l'axe (Ox) est à −125° dans le plan du cercle.
#let cylindre = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (R, h, k) = (1.9, 2.4, 0.34)
    let P(r, θ, z) = (r * calc.cos(θ - 125deg), k * r * calc.sin(θ - 125deg) + z)
    let flèche(couleur) = (mark: (end: ">", fill: couleur, scale: 0.6), stroke: 0.7pt + couleur)
    let tirets = (dash: "dashed", thickness: 0.7pt)
    circle((0, h), radius: (R, R * k), stroke: 0.7pt)
    circle((0, 0), radius: (R, R * k), stroke: 0.7pt)
    for s in (-1, 1) { line((s * R, 0), (s * R, h), stroke: 0.7pt) }
    // Les axes.
    line((0, 0), (0, h + 1.3), ..flèche(black))
    content((0, h + 1.3), anchor: "east", padding: 0.1, $z$)
    line((0, 0), P(3.1, 0deg, 0), ..flèche(black))
    content(P(3.1, 0deg, 0), anchor: "east", padding: 0.1, $x$)
    line((0, 0), P(2.9, 90deg, 0), ..flèche(black))
    content(P(2.9, 90deg, 0), anchor: "south", padding: 0.12, $y$)
    content((-0.05, 0.05), anchor: "south-east", padding: 0.05)[O]
    // Les cotes.
    let cote = (mark: (symbol: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    line((-R - 0.3, 0), (-R - 0.3, h), ..cote)
    content((-R - 0.3, h / 2), anchor: "east", padding: 0.1, $h$)
    line((0, h), (-R, h), ..cote)
    content((-R / 2, h), anchor: "south", padding: 0.07, $R$)
    // Le point M, son projeté et la base locale.
    let (r, θ, z) = (1.15, 62deg, 1.05)
    let M = P(r, θ, z)
    line((0, 0), P(2.5, θ, 0), stroke: tirets)
    line(P(r, θ, 0), M, stroke: tirets)
    content(P(0.62, θ, 0), anchor: "north-east", padding: 0.04, $r$)
    let arc-θ = range(0, 21).map(i => P(2.3, θ * i / 20, 0))
    line(..arc-θ, ..flèche(black))
    content(P(2.3, 31deg, 0), anchor: "north", padding: 0.1, $theta$)
    let er2 = P(r + 1.5, θ, z)
    let eθ2 = (M.at(0) + 1.05 * calc.cos(θ - 35deg), M.at(1) + 1.05 * k * calc.sin(θ - 35deg))
    line(M, er2, ..flèche(red))
    line(M, eθ2, ..flèche(red))
    line(M, (rel: (0, 0.8), to: M), ..flèche(red))
    content(er2, anchor: "north-west", padding: 0.02, text(red, $er$))
    content(eθ2, anchor: "west", padding: 0.06, text(red, $etheta$))
    content((rel: (0, 0.55), to: M), anchor: "west", padding: 0.1, text(red, $ez$))
    circle(M, radius: 0.06, fill: black)
    content(M, anchor: "east", padding: 0.12)[M]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Soit un câble cylindrique d'axe $(O z)$, de hauteur $h$ et de rayon $R$, doté d'une densité volumique de charge $rho$.

        #question(réponse: [ⓑ])[
            Laquelle de ces formules permet de calculer l'aire de la surface latérale du cylindre ?
            #choix[$pi R^2 h$][$2 pi R h$][$4 pi R^2 h$][$4 pi R h$]
        ][
            Réponse ⓑ. Déroulée, la surface latérale est un rectangle de côtés $2 pi R$ et $h$.
        ]

        #question(réponse: [ⓑ])[
            Sans négliger les effets de bord, déterminer les invariances de cette distribution de charge si, pour $0 <= z <= h$, $rho = rho_0 (r slash R)^3$, avec $rho_0$ une constante homogène à une densité volumique de charge.
            #choix(
                colonnes: 1,
            )[invariance par translation parallèlement à $ex$][invariance par rotation autour de l'axe $(O z)$][invariance par translation parallèlement à $ez$][aucune invariance]
        ][
            Réponse ⓑ. $rho$ ne dépend pas de $theta$. Le cylindre a une hauteur finie : une translation parallèle à $ez$ le déplace.
        ]
    ],
    cylindre,
)

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [ⓓ])[
        Même question si, pour $0 <= z <= h$, #box[$rho = rho_0 (r slash R)^3 sin(theta slash 2)$.]
    ][
        Réponse ⓓ. $rho$ dépend désormais de $theta$.
    ],
    question(réponse: [ⓑ et ⓒ])[
        Même question si le cylindre est de hauteur infinie avec #box[$rho = rho_0 (r slash R)^3$].
    ][
        Réponses ⓑ et ⓒ. Le cylindre étant infini, la distribution devient aussi invariante par translation parallèlement à $ez$.
    ],
)
