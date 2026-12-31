// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

#let _rouge = rgb("#e00000")
#let _vert = rgb("#1e7d1e")
#let _eau = luma(80%)

// Le réservoir qui se vide par un orifice percé près du fond.
// `bernoulli: true` : la ligne de courant de A à B et la pesanteur, à la place
// de la hauteur h(t) comptée depuis l'orifice.
#let réservoir(bernoulli: false) = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (large, haut, niveau) = (2, 2.6, 2)
    let (bas, milieu, sommet) = (0.17, 0.34, 0.51) // l'orifice
    let bec = large + 0.35
    let jet(y0) = range(0, 9).map(i => {
        let y = y0 * (1 - i / 8)
        (bec + calc.sqrt((y0 - y) / 0.95), y)
    })
    line(
        (0, 0), (large, 0), (large, bas), ..jet(bas), ..jet(sommet).rev(), (large, sommet), (large, niveau), (0, niveau),
        close: true, fill: _eau, stroke: none,
    )
    line((0, haut), (0, 0), (large, 0), (large, bas), (bec, bas), stroke: 1pt)
    line((large, haut), (large, sommet), (bec, sommet), stroke: 1pt)
    // L'axe vertical et ses repères.
    let axe = -0.35
    line((axe, 0), (axe, 2.95), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((axe - 0.12, 2.85), anchor: "east", $z$)
    let noms = if bernoulli { ($z_"A"$, $z_"B"$) } else { ($h(t)$, $0$) }
    for (z, nom) in (niveau, milieu).zip(noms) {
        line((axe - 0.07, z), (axe + 0.07, z), stroke: 0.6pt)
        content((axe - 0.14, z), anchor: "east", nom)
    }
    if bernoulli {
        let (A, B) = ((0.4, niveau), (bec - 0.12, milieu))
        bezier(A, B, (0.45, 0.8), (1.2, milieu), stroke: 0.7pt)
        for P in (A, B) { circle(P, radius: 0.05, fill: black) }
        content((0.66, niveau + 0.24))[A]
        content((bec + 0.02, sommet + 0.25))[B]
        line((bec + 0.1, 2.35), (rel: (0, -0.75)), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.8pt)
        content((bec + 0.42, 1.95), $va(g)$)
    }
})

// L'accolade qui repère le système fermé (S*), à un instant donné.
#let accolade(début, fin, étiquette, dessous: false) = {
    let (a, b) = if dessous { (fin, début) } else { (début, fin) }
    cetz.decorations.brace(a, b, amplitude: 0.3, stroke: 0.6pt + blue, name: "accolade")
    cetz.draw.content(
        "accolade.spike",
        anchor: if dessous { "north" } else { "south" },
        padding: 0.1,
        text(blue, étiquette),
    )
}

// Contour d'une partie du système fermé : (S) en rouge, (1) et (2) en vert.
#let contour(couleur) = (stroke: (paint: couleur, thickness: 0.8pt, dash: (2.5pt, 2pt)))
#let rouge = _rouge
#let vert = _vert
