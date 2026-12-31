// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// Un conducteur cylindrique de rayon a, de longueur ℓ et d'axe (Oz), vu depuis
// les z négatifs. `courant` : ce que l'on dessine sur sa face visible, autour de
// l'origine.
#let conducteur(courant) = canvas(length: 0.9cm, {
    import cetz.draw: *
    let (L, a, b) = (3.2, 0.42, 0.7)
    let bleu = rgb("#b3b3ff")
    let flèche = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.6pt)
    let relief = gradient.linear(bleu, white, bleu, angle: 90deg)
    circle((L, 0), radius: (a, b), fill: bleu.lighten(40%), stroke: 0.5pt)
    rect((0, -b), (L, b), fill: relief, stroke: none)
    line((0, b), (L, b), stroke: 0.5pt)
    line((0, -b), (L, -b), stroke: 0.5pt)
    circle((0, 0), radius: (a, b), fill: bleu.lighten(40%), stroke: 0.5pt)
    // L'axe, le rayon et la longueur.
    line((-1, 0), (0, 0), stroke: 0.6pt)
    line((L + a, 0), (L + 1.1, 0), ..flèche)
    content((L + 1.1, 0), anchor: "west", padding: 0.08, $z$)
    line((0, 0), (0, b), ..flèche)
    content((-0.35, b), anchor: "south", padding: 0.02, $a$)
    line((0, b + 0.25), (L, b + 0.25), stroke: 0.6pt, mark: (symbol: ">", fill: black, scale: 0.6))
    content((L / 2, b + 0.25), anchor: "south", padding: 0.08, $ell$)
    group({
        translate((1.55, 0))
        courant
    })
})
