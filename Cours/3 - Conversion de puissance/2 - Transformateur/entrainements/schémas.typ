// Dessins communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// La flèche d'une tension et son nom.
#let tension(de, vers, nom, ancre: "east") = {
    import cetz.draw: *
    line(de, vers, stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.6))
    content((de, 50%, vers), anchor: ancre, padding: 0.12, nom)
}

// La source de tension en x, entre les hauteurs -1 et 1, et la flèche de sa
// tension, vers le haut.
#let source(x, nom) = {
    zap.vsource("source", (x, -1), (x, 1))
    tension((x - 0.75, -0.6), (x - 0.75, 0.6), nom)
}

// La pointe de flèche d'un courant sur un fil vertical descendant.
#let descend(où, nom) = {
    import cetz.draw: *
    mark(où, (rel: (0, -0.1), to: où), symbol: ">", fill: black, stroke: 0pt, anchor: "center")
    content((rel: (0.12, 0), to: où), anchor: "west", nom)
}

// Un vecteur de Fresnel et son nom, posé à la fraction `place` du vecteur.
// `ancre` est le point du nom qui touche le vecteur : « south » le met au-dessus.
#let vecteur(de, vers, nom, couleur: black, ancre: "south", place: 50%, écart: 0.08) = {
    import cetz.draw: *
    line(de, vers, stroke: 0.8pt + couleur, mark: (end: "stealth", fill: couleur, scale: 0.5))
    content((de, place, vers), anchor: ancre, padding: écart, text(9pt, couleur, nom))
}

// Le prolongement en tirets de l'axe de référence des phases.
#let axe(de, longueur: 0.4) = cetz.draw.line(
    de,
    (rel: (longueur, 0)),
    stroke: (dash: "dashed", thickness: 0.6pt),
    mark: (end: "stealth", fill: black, stroke: (dash: "solid"), scale: 0.5),
)

#let rouge = rgb("#d00000")
#let bleu = rgb("#0000d0")
#let vert = rgb("#008a00")

// Un diagramme, centré sur la ligne : il suit la lettre de la proposition.
#let fresnel(dessin) = box(baseline: 50%, canvas(length: 1cm, dessin))
