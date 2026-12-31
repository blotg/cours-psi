// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

#let _rose = rgb("#fbcaca")
#let _rose-foncé = rgb("#f8aeae")

// La tranche comprise entre x et x + dx, dans un cylindre de section S.
#let tranche = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (0.3, 0.65)
    let (début, x1, x2, fin) = (0, 1.5, 4, 6)
    let gris = luma(94%)
    // Le cylindre, puis la tranche par-dessus.
    circle((début, 0), radius: (a, b), fill: gris, stroke: none)
    rect((début, -b), (fin, b), fill: gris, stroke: none)
    circle((fin, 0), radius: (a, b), fill: gris, stroke: (dash: "dotted", thickness: 0.5pt))
    content((fin, 0), $S$)
    circle((x1, 0), radius: (a, b), fill: _rose, stroke: none)
    rect((x1, -b), (x2, b), fill: _rose, stroke: none)
    circle((x2, 0), radius: (a, b), fill: _rose-foncé, stroke: 0.6pt)
    arc((x1, b), start: 90deg, stop: 270deg, radius: (a, b), stroke: 0.6pt)
    arc((x1, -b), start: -90deg, stop: 90deg, radius: (a, b), stroke: (dash: "dotted", thickness: 0.5pt))
    line((x1, b), (x2, b), stroke: 0.6pt)
    line((x1, -b), (x2, -b), stroke: 0.6pt)
    // L'axe et les repères.
    line((début, -b - 0.25), (fin + 0.9, -b - 0.25), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    for (x, nom) in ((x1, $x$), (x2, $x + dd(x)$)) {
        line((x, -b - 0.2), (x, -b - 0.3), stroke: 0.6pt)
        content((x, -b - 0.6), nom)
    }
    line((x1, b + 0.2), (x2, b + 0.2), mark: (symbol: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content(((x1 + x2) / 2, b + 0.5), $dd(x)$)
})

// Un volume V quelconque et la surface fermée S qui le délimite.
// `intérieur: true` y ajoute le volume élémentaire dτ autour de M.
#let surface-fermée(intérieur: false) = canvas(length: 0.8cm, {
    import cetz.draw: *
    let fond = if intérieur { (_rose, _rose-foncé) } else { (luma(96%), luma(75%)) }
    catmull(
        (0.35, 2.1), (1.4, 2.15), (2.4, 1.85), (3.2, 0.9), (2.7, 0.1), (1.6, -0.4), (0.8, 0.1), (0, 0.6),
        close: true,
        tension: 0.45,
        fill: gradient.radial(..fond, center: (30%, 30%), radius: 75%),
        stroke: 0.7pt + blue,
    )
    // L'élément de surface en P, sur le bord.
    let P = (2.93, 1.38)
    line((rel: (-0.2, 0.25), to: P), (rel: (0.2, -0.25), to: P), stroke: 1.2pt + blue)
    line(P, (rel: (0.65, 0.52), to: P), stroke: 1pt + blue, mark: (end: "stealth", fill: blue, scale: 0.7))
    content((rel: (0.65, 0.52), to: P), anchor: "west", padding: 0.1, text(blue, $va(dd(S))$))
    content((rel: (-0.3, -0.1), to: P), text(blue)[P])
    content((-0.75, 2.75), anchor: "west", text(blue)[surface fermée $S$])
    line((0, 2.55), (0.3, 2.2), stroke: 0.5pt + blue, mark: (end: "stealth", fill: blue, scale: 0.5))
    if intérieur {
        circle((1.35, 1.15), radius: 0.22, fill: rgb("#e07070"), stroke: 0.5pt)
        circle((1.35, 1.15), radius: 0.03, fill: black)
        content((1.62, 1.15), anchor: "west", padding: 0.05)[M]
        content((1.35, 0.72), $dd(tau)$)
        content((0.95, 0.35), $V$)
    } else {
        content((1.35, 0.9), $V$)
    }
})
