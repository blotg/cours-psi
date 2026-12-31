// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// Un aimant de moment magnétique M, placé en O dans un champ uniforme B_ext
// selon ex. `α` : l'angle de ex vers M, compté positivement vers ey.
// `rang` : la ligne de champ qui passe par O, comptée depuis le haut.
#let aimant(α, rang: 2) = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (début, fin, O, pas) = (1.1, 5.2, (2.9, 0), 0.65)
    let vecteur(couleur, épaisseur: 1.2pt) = (
        stroke: épaisseur + couleur,
        mark: (end: ">", fill: couleur, scale: 0.8),
    )
    // Les lignes de champ, fléchées vers +x.
    for i in range(4) {
        let y = (rang - 1 - i) * pas
        line((début, y), (fin, y), stroke: 0.5pt)
        line((2.4, y), (2.65, y), stroke: none, mark: (end: ">", fill: black, scale: 0.6))
    }
    // La base.
    line((0, 0), (0.75, 0), ..vecteur(black, épaisseur: 0.8pt))
    line((0, 0), (0, 0.75), ..vecteur(black, épaisseur: 0.8pt))
    circle((0, 0), radius: 0.16, fill: white, stroke: 0.7pt)
    circle((0, 0), radius: 0.05, fill: black)
    content((0.75, -0.08), anchor: "north", padding: 0.08, $ex$)
    content((0, 0.75), anchor: "south", padding: 0.08, $ey$)
    content((-0.2, 0), anchor: "east", padding: 0.05, $ez$)
    // Le champ, le moment et l'angle.
    let s = if α > 0deg { 1 } else { -1 }
    line(O, (rel: (1.85, 0)), ..vecteur(blue))
    content((rel: (0.75, 0), to: O), anchor: if s > 0 { "north" } else { "south" }, padding: 0.12, text(blue, $va(B)_"ext"$))
    line(O, (rel: (α, 1.9), to: O), ..vecteur(red))
    content((rel: (α, 1.9), to: O), anchor: "west", padding: 0.06, box(fill: white, inset: 1pt, text(red, $va(cal(M))$)))
    arc((rel: (1.2, 0), to: O), start: 0deg, stop: α, radius: 1.2, stroke: 0.6pt, mark: (end: ">", fill: black, scale: 0.5))
    content((rel: (α / 2, 1.5), to: O), text(9pt, $alpha$))
    circle(O, radius: 0.06, fill: black)
    content(O, anchor: "south-east", padding: 0.08)[O]
})
