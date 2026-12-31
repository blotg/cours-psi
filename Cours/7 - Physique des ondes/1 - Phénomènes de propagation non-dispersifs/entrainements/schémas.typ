// Schéma commun à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// Un champ en fonction de x, à un instant donné. f est définie sur [0, 1],
// abscisse rapportée à la largeur du dessin, et prend ses valeurs entre -1 et 1.
#let profil(étiquette, f, couleur: blue, large: 3.4, haut: 0.75) = canvas(length: 1cm, {
    import cetz.draw: *
    let axe = (mark: (end: "stealth", fill: black, scale: 0.5), stroke: 0.5pt)
    line((0, -haut - 0.05), (0, haut + 0.35), ..axe)
    line((0, 0), (large + 0.25, 0), ..axe)
    content((0.1, haut + 0.3), anchor: "west", text(9pt, étiquette))
    content((large + 0.4, 0), text(9pt)[$x$])
    let n = 400
    line(..range(n + 1).map(i => (large * i / n, haut * f(i / n))), stroke: 0.8pt + couleur)
})

// Un paquet d'ondes centré en u0 : `demi-largeur` à 1/e, `période` spatiale.
#let paquet(u, u0: 0.5, demi-largeur: 0.1, période: 0.05) = {
    calc.exp(-calc.pow((u - u0) / demi-largeur, 2)) * calc.cos(2 * calc.pi * (u - u0) / période)
}
