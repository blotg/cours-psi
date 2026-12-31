// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// Le trait et la pointe d'un vecteur, d'un axe ou d'une cote (`double: true`).
#let trait-fléché(couleur: black, épaisseur: 0.6pt, échelle: 0.6, double: false) = (
    stroke: épaisseur + couleur,
    mark: ((if double { "symbol" } else { "end" }): ">", fill: couleur, scale: échelle),
)

// Une pointe de flèche seule, en `b`, dans le sens de `a` vers `b`.
#let pointe(a, b, couleur: black, échelle: 0.7) = {
    import cetz.draw: *
    line(a, b, stroke: none, mark: (end: ">", fill: couleur, stroke: 0.6pt + couleur, scale: échelle))
}

// Un courant ou un vecteur perpendiculaire à la figure : vers l'avant (⊙)…
#let sortant(pos, rayon: 0.16, couleur: blue, fond: none) = {
    import cetz.draw: *
    circle(pos, radius: rayon, stroke: 0.6pt + couleur, fill: fond)
    circle(pos, radius: 0.35 * rayon, stroke: none, fill: couleur)
}

// … ou vers l'arrière (⊗).
#let entrant(pos, rayon: 0.16, couleur: blue, fond: none) = {
    import cetz.draw: *
    circle(pos, radius: rayon, stroke: 0.6pt + couleur, fill: fond)
    for a in (45deg, 135deg) {
        line((rel: (a, rayon), to: pos), (rel: (a, -rayon), to: pos), stroke: 0.6pt + couleur)
    }
}

// Un quadrillage de pas 1, entre deux coins à coordonnées entières.
#let quadrillage(bas-gauche, haut-droite) = {
    import cetz.draw: *
    let ((x0, y0), (x1, y1)) = (bas-gauche, haut-droite)
    let gris = 0.4pt + luma(82%)
    for x in range(x0, x1 + 1) { line((x, y0), (x, y1), stroke: gris) }
    for y in range(y0, y1 + 1) { line((x0, y), (x1, y), stroke: gris) }
}

// Un solénoïde coupé par le plan de la figure, de l'abscisse `fond` à sa face
// en `face`, le long de l'axe horizontal ou, avec `vertical: true`, de l'axe
// vertical. `plus` et `moins` : le courant du côté des ordonnées (ou des
// abscisses) positives et négatives.
#let solénoïde(fond, face, R, nom, vertical: false, plus: sortant, moins: entrant) = {
    import cetz.draw: *
    let P(u, v) = if vertical { (v, u) } else { (u, v) }
    let clair = rgb("#d9d9ff")
    let pointillés = (dash: "dotted", thickness: 0.6pt)
    circle(P(fond, 0), radius: P(0.5, R), fill: clair, stroke: none)
    rect(P(fond, -R), P(face, R), fill: clair, stroke: none)
    circle(P(face, 0), radius: P(0.5, R), fill: rgb("#b3b3ff"), stroke: none)
    line(P(fond - 0.5, 0), P(face, 0), stroke: (dash: "dashed", thickness: 0.6pt))
    for (s, courant) in ((1, plus), (-1, moins)) {
        line(P(fond, s * R), P(face, s * R), stroke: pointillés)
        for i in range(5) { courant(P(face - 1 - 0.8 * i, s * R), rayon: 0.38) }
    }
    content(P((fond + face) / 2 - 0.3, if vertical { 0 } else { 0.95 }), box(fill: clair, inset: 1pt, nom))
}
