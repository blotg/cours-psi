// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

#let rouge = rgb("#d00000")
#let bleu = rgb("#0000d0")
#let vert = rgb("#008a00")

// Un nombre décimal dans une petite fraction : sans cette classe, les blancs
// autour des + et des - y sont inégaux.
#let nb(x) = math.class("normal", num(x))

// -- Diagrammes de Fresnel ---------------------------------------------------

// Un diagramme, centré sur la ligne : il suit la lettre de la proposition.
#let fresnel(échelle: 1cm, dessin) = box(baseline: 50%, canvas(length: échelle, dessin))

// Un vecteur et son nom, posé à la fraction `place` du vecteur. `ancre` est le
// point du nom qui touche le vecteur : « south » le met au-dessus.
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

// Un angle orienté de `début` vers `fin`, et son nom au point `où`.
#let angle(centre, rayon, début, fin, nom, où) = {
    import cetz.draw: *
    arc(
        centre,
        start: début,
        stop: fin,
        radius: rayon,
        anchor: "origin",
        stroke: 0.6pt,
        mark: (end: "stealth", fill: black, scale: 0.45),
    )
    content(où, text(8.5pt, nom))
}

// -- Circuits ----------------------------------------------------------------

// La flèche d'une tension et son nom.
#let tension(de, vers, nom, ancre: "east") = {
    import cetz.draw: *
    line(de, vers, stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.6))
    content((de, 50%, vers), anchor: ancre, padding: 0.12, nom)
}

// R en série avec l'association de C et R en parallèle.
#let dipôle-AB = circuit(length: 0.8cm, {
    import zap: *
    resistor("R1", (0, 0), (2.2, 0), label: (content: $R$, distance: 4pt))
    capacitor("C", (2.2, 0), (2.2, -1.8), label: $C$)
    wire((2.2, 0), (3.7, 0))
    resistor("R2", (3.7, 0), (3.7, -1.8), label: $R$)
    wire((0, -1.8), (3.7, -1.8))
    node("A", (0, 0), label: (content: [A], anchor: "west", distance: 4pt))
    node("B", (0, -1.8), label: (content: [B], anchor: "west", distance: 4pt))
})

// L et R en série, le tout en parallèle avec R.
#let dipôle-ApBp = circuit(length: 0.8cm, {
    import zap: *
    inductor("L", (0, 0), (1.7, 0), label: (content: $L$, distance: 4pt))
    resistor("R1", (1.7, 0), (3.4, 0), label: (content: $R$, distance: 4pt))
    resistor("R2", (0, -1), (3.4, -1), label: (content: $R$, anchor: "south", distance: 3pt))
    wire((0, 0), (0, -1.8))
    wire((3.4, 0), (3.4, -1.8))
    node("A", (0, -1.8), label: (content: $upright(A)'$, anchor: "south", distance: 4pt))
    node("B", (3.4, -1.8), label: (content: $upright(B)'$, anchor: "south", distance: 4pt))
})
