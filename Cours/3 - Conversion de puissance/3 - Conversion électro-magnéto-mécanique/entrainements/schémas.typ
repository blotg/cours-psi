// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

#let fer = luma(75%)
#let trait = 0.6pt
#let fil-bobine = 0.9pt
#let pointe = (end: "stealth", fill: black, scale: 0.6)

// Une bobine de 4 spires enroulée sur un barreau d'épaisseur 1. `P(x, y)` place
// un point : x est compté depuis la face du barreau d'où viennent les fils, y le
// long du barreau. Le fil arrive en y0 et passe DERRIÈRE le barreau ; les spires
// repassent devant et avancent dans le sens de `sens` ; le dernier brin ressort
// devant.
#let bobine(P, y0, sens: 1, pas: 0.6) = {
    import cetz.draw: *
    let q(x, y) = P(x, y0 + sens * y * pas / 0.6)
    let trait = fil-bobine
    line(q(-1, 0), q(0, 0), stroke: trait)
    for k in range(4) {
        let d = 0.6 * k
        // Sortie de derrière, puis retour par devant.
        bezier(q(1, d), q(1.46, d + 0.29), q(1.25, d + 0.06), q(1.46, d + 0.15), stroke: trait)
        bezier(q(1.46, d + 0.29), q(0.5, d + 0.6), q(1.46, d + 0.5), q(1, d + 0.6), stroke: trait)
        if k < 3 {
            bezier(q(0.5, d + 0.6), q(-0.37, d + 0.47), q(0.1, d + 0.6), q(-0.37, d + 0.56), stroke: trait)
            bezier(q(-0.37, d + 0.47), q(0, d + 0.4), q(-0.37, d + 0.42), q(-0.15, d + 0.4), stroke: trait)
        } else {
            line(q(0.5, d + 0.6), q(-1, d + 0.6), stroke: trait)
        }
    }
}

// Le contacteur : un « C » bobiné et un « I », séparés par deux entrefers.
#let largeur-C = 4
#let hauteur-C = 5
#let contacteur(entrefer) = {
    import cetz.draw: *
    line(
        (0, 0), (largeur-C, 0), (largeur-C, 1), (1, 1), (1, hauteur-C - 1),
        (largeur-C, hauteur-C - 1), (largeur-C, hauteur-C), (0, hauteur-C),
        close: true, fill: fer, stroke: trait,
    )
    rect((largeur-C + entrefer, 0), (rel: (1, hauteur-C)), fill: fer, stroke: trait)
    bobine((x, y) => (x, y), 3.8, sens: -1)
    // Le courant entre par le fil du haut.
    line((-1, 3.8), (-0.4, 3.8), mark: pointe, stroke: fil-bobine)
}

// Un courant perpendiculaire au plan de la figure, vers le lecteur ou non.
#let courant(position, sortant: true) = {
    import cetz.draw: *
    circle(position, radius: 0.13, fill: white, stroke: 0.8pt)
    if sortant {
        circle(position, radius: 0.04, fill: black)
    } else {
        for a in (45deg, 135deg) {
            line((rel: (a, 0.13), to: position), (rel: (a, -0.13), to: position), stroke: 0.8pt)
        }
    }
}

// La machine synchrone vue en coupe : stator, entrefer et rotor.
#let (rayon-rotor, rayon-intérieur, rayon-fil, rayon-stator) = (1.25, 1.42, 1.57, 2.2)
#let machine = {
    import cetz.draw: *
    circle((0, 0), radius: rayon-stator, fill: fer, stroke: trait)
    circle((0, 0), radius: rayon-intérieur, fill: white, stroke: trait)
    circle((0, 0), radius: rayon-rotor, fill: fer, stroke: trait)
}

// Le modèle équivalent de l'induit : une source à gauche, r et L en série, puis
// ce que l'on branche à droite.
// `charge` : "ouvert", "fil", "source" (moteur : la source de droite s'appelle
// `u`) ou une impédance (son nom). `source: none` laisse deux bornes à gauche, de
// tension `u-gauche`. `bobine-avant` dessine L avant r.
#let induit(source: $E_"em"$, charge: "ouvert", i: $I$, u: $U$, u-gauche: none, bobine-avant: false) = circuit(length: 0.64cm, {
    import zap: *
    import cetz.draw: *
    let (l, h) = (4.75, 2.5)
    // Une tension : flèche montante, `demi` étant sa demi-longueur, et son nom.
    let tension(x, demi, nom, côté) = {
        line((x, h / 2 - demi), (x, h / 2 + demi), mark: (end: ">", fill: black), stroke: 0.6pt)
        content((x, h / 2), anchor: côté, padding: 0.13, nom)
    }
    if source != none {
        vsource("E", (0, 0), (0, h))
        tension(-0.8, 0.45, source, "east")
    } else {
        tension(0, 0.9, u-gauche, "east")
    }
    let (x1, x2) = (1.8, 3.6)
    if bobine-avant {
        inductor("L", (0, h), (x1, h), label: $L$, variant: "ieee")
        resistor("r", (x1, h), (x2, h), label: $r$)
    } else {
        resistor("r", (0, h), (x1, h), label: $r$)
        inductor("L", (x1, h), (x2, h), label: $L$, variant: "ieee")
    }
    // `distance: 0pt` : au-delà de la moitié du fil, zap retourne la flèche.
    fil((x2, h), (l, h), i: (content: i, distance: 0pt))
    wire((0, 0), (l, 0))
    if charge == "ouvert" {
        tension(l, 0.9, u, "west")
    } else if charge == "fil" {
        wire((l, 0), (l, h))
        tension(l + 0.3, 0.65, u, "west")
    } else if charge == "source" {
        vsource("Ec", (l, 0), (l, h))
        tension(l + 0.8, 0.45, u, "west")
    } else {
        resistor("Z", (l, h), (l, 0))
        content((l - 0.25, h / 2), anchor: "east", padding: 0.1, charge)
        tension(l + 0.5, 0.85, u, "west")
    }
})
