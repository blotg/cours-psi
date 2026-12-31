// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// -- Chronogrammes et caractéristiques ----------------------------------------

#let axe = (stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.6))

// Un chronogramme : l'axe des temps passe par y = 0, celui des ordonnées va de
// `y.at(0)` à `y.at(1)`. `courbes` est une liste de lignes brisées, `x` et
// `graduations` des couples (position, étiquette). `bas` est l'ordonnée des
// étiquettes de l'axe des temps, à baisser si la courbe passe dessous.
#let chronogramme(
    nom, courbes, fin: 4, y: (0, 1.5), x: (), graduations: (), bas: 0, taille: 0.6cm, nom-à-gauche: false,
) = canvas(length: taille, {
    import cetz.draw: *
    line((0, y.at(0)), (0, y.at(1)), ..axe)
    line((0, 0), (fin, 0), ..axe)
    content((fin, 0.1), anchor: "south", padding: 0.08, $t$)
    if nom-à-gauche {
        content((-0.1, y.at(1)), anchor: "north-east", padding: 0.05, nom)
    } else {
        content((0.15, y.at(1) + 0.1), anchor: "north-west", padding: 0.05, nom)
    }
    for (position, étiquette) in x {
        line((position, -0.12), (position, 0.12), stroke: 0.5pt)
        content((position, bas - 0.12), anchor: "north", padding: 0.1, étiquette)
    }
    for (position, étiquette) in graduations {
        line((-0.12, position), (0.12, position), stroke: 0.5pt)
        content((-0.12, position), anchor: "east", padding: 0.1, étiquette)
    }
    for c in courbes { line(..c, stroke: 1pt) }
})

// La caractéristique d'un interrupteur, en trait épais.
#let caractéristique(type) = canvas(length: 0.62cm, {
    import cetz.draw: *
    line((-1.6, 0), (1.7, 0), ..axe)
    line((0, -1.3), (0, 1.7), ..axe)
    content((1.7, 0.05), anchor: "south", padding: 0.08, $u$)
    content((0.05, 1.6), anchor: "west", padding: 0.12, $i$)
    let tracé = (
        diode: ((-1.6, 0), (0, 0), (0, 1.5)),
        transistor: ((0, 1.5), (0, 0), (1.5, 0)),
        bidirectionnel: ((0, 1.5), (0, -1.3)),
    ).at(type)
    line(..tracé, stroke: 2pt)
    if type != "diode" {
        if type == "bidirectionnel" { line((0, 0), (1.5, 0), stroke: 2pt) }
        content((-0.1, 0.85), anchor: "east", padding: 0.08, text(9pt)[passant])
        content((0.1, -0.05), anchor: "north-west", padding: 0.08, text(9pt)[bloqué])
        arc((0.85, 0.2), start: 0deg, stop: 90deg, radius: (0.65, 0.65), stroke: 0.5pt, mark: (symbol: "stealth", fill: black, scale: 0.4))
    }
})

// -- Circuits -----------------------------------------------------------------

// Une tension : une flèche droite de `a` vers `b` et son nom, dont `côté` est
// l'ancre (« east » : le nom est à gauche de la flèche).
#let tension(a, b, nom, côté) = {
    import cetz.draw: *
    line(a, b, mark: (end: ">", fill: black), stroke: 0.6pt)
    // Un indice sous une flèche horizontale la toucherait.
    content((a, 50%, b), anchor: côté, padding: if côté == "south" { 0.22 } else { 0.13 }, nom)
}

// L'intensité dans un bout de fil, orienté de `a` vers `b` : la flèche est au
// milieu du fil. `côté` est l'ancre du nom (« south » : il est au-dessus). On ne
// passe pas par `fil(i: …)`, qui retourne la flèche quand le fil est court.
#let intensité(a, b, nom, côté: "south") = {
    import cetz.draw: *
    zap.wire(a, b)
    mark((a, 50%, b), b, symbol: ">", anchor: "center", fill: black, stroke: 0pt)
    content((a, 50%, b), anchor: côté, padding: 0.18, nom)
}

// Un interrupteur à semi-conducteurs, avec le sens des flèches de u et de i
// (« gauche » ou « droite »). Diode et transistor sont passants de gauche à
// droite ; l'interrupteur bidirectionnel est un transistor passant de gauche à
// droite et une diode tête-bêche. `diode-en-haut` : place de la diode.
#let interrupteur(type, u: "gauche", i: "droite", diode-en-haut: false) = circuit(length: 0.68cm, {
    import zap: *
    import cetz.draw: *
    // Diode et transistor : le courant est fléché côté droit s'il va à droite,
    // côté gauche sinon.
    let flèche-u(y, demi, côté) = if u == "gauche" {
        tension((demi, y), (-demi, y), $u$, côté)
    } else {
        tension((-demi, y), (demi, y), $u$, côté)
    }
    if type == "bidirectionnel" {
        let (yT, yD) = if diode-en-haut { (-0.55, 0.55) } else { (0.55, -0.55) }
        thyristor("Q", (-1.1, yT), (1.1, yT))
        diode("D", (1.1, yD), (-1.1, yD))
        wire((-1.1, -0.55), (-1.1, 0.55))
        wire((1.1, -0.55), (1.1, 0.55))
        intensité((-1.9, 0), (-1.1, 0), $i$)
        wire((1.1, 0), (1.6, 0))
        if diode-en-haut { flèche-u(1.2, 1, "south") } else { flèche-u(-1.2, 1, "north") }
    } else {
        if type == "diode" { diode("D", (-0.8, 0), (0.8, 0)) } else { thyristor("Q", (-0.8, 0), (0.8, 0)) }
        if i == "droite" {
            wire((-1.6, 0), (-0.8, 0))
            intensité((0.8, 0), (1.6, 0), $i$)
        } else {
            intensité((-0.8, 0), (-1.6, 0), $i$)
            wire((0.8, 0), (1.6, 0))
        }
        flèche-u(-0.7, 0.8, "north")
    }
})

// Hacheur à stockage inductif : K₁ relie la bobine à E, K₂ la relie à E′.
#let stockage-inductif(décor: true) = circuit(length: 0.68cm, {
    import zap: *
    import cetz.draw: *
    let (l, h) = (2.5, 2.4)
    vsource("E", (0, 0), (0, h))
    switch("K1", (0, h), (l, h), label: (content: $K_1$, distance: 3pt))
    switch("K2", (l, h), (2 * l, h), label: (content: $K_2$, distance: 3pt))
    vsource("E2", (2 * l, 0), (2 * l, h))
    wire((0, 0), (2 * l, 0))
    inductor("L", (l, h), (l, 0.5), variant: "ieee")
    if décor {
        intensité((l, 0.5), (l, 0), $i$, côté: "west")
        tension((-0.8, h / 2 - 0.45), (-0.8, h / 2 + 0.45), $E$, "east")
        tension((2 * l + 0.8, h / 2 + 0.45), (2 * l + 0.8, h / 2 - 0.45), $E'$, "west")
        tension((l - 0.45, 0.5), (l - 0.45, h - 0.5), $u_L$, "east")
    } else {
        wire((l, 0.5), (l, 0))
    }
})

// Le pont à quatre interrupteurs, entre une source de tension et une charge à
// dessiner entre (1.8, 0) et (xd, 0). Le nœud du haut est relié à K₁ (à gauche)
// et K₂ (à droite), celui du bas à K₄ (à gauche) et K₃ (à droite).
#let pont(xd, charge, noms: true, longueur: 0.6cm) = circuit(length: longueur, {
    import zap: *
    let (xg, h) = (1.8, 2.1)
    let étiquette(k) = if noms { (label: (content: $K_#k$, anchor: "south")) } else { (:) }
    vsource("E", (0, -h), (0, h))
    switch("K1", (xg, h), (xg, 0), ..étiquette(1))
    switch("K4", (xg, 0), (xg, -h), ..étiquette(4))
    switch("K2", (xd, 0), (xd, h), ..étiquette(2))
    switch("K3", (xd, -h), (xd, 0), ..étiquette(3))
    wire((0, h), (xd, h))
    wire((0, -h), (xd, -h))
    charge
})

// L'onduleur sur charge R-L des entrainements 22.7, 22.13 et 22.15.
#let onduleur-RL = pont(6.8, {
    import zap: *
    inductor("L", (1.8, 0), (3.9, 0), variant: "ieee")
    resistor("R", (4.7, 0), (6.8, 0))
    intensité((4.7, 0), (3.9, 0), $i$, côté: "north")
    tension((-0.85, -0.5), (-0.85, 0.5), $E$, "east")
    tension((2.35, 0.6), (3.6, 0.6), $u_L$, "south")
    tension((5, 0.6), (6.45, 0.6), $u_R$, "south")
    tension((2.35, -0.75), (6.45, -0.75), $u$, "north")
})
