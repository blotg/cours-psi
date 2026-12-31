// Outils et schémas communs aux entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// -- Circuits ----------------------------------------------------------------
// L'ALI, centré en (0, 0), a ses entrées en (-0,9 ; ±0,45) et sa sortie en
// (0,9 ; 0). L'entrée inverseuse est en haut, sauf avec `invert: true`.

// Un circuit à l'échelle compacte de ces entrainements.
#let montage(échelle: 0.72cm, corps) = {
    set text(9pt)
    circuit(length: échelle, {
        cetz.draw.set-style(zap: (label: (distance: 3pt)))
        corps
    })
}

#let _opposé = (nord: "south", sud: "north", est: "west", ouest: "east")

// Un point du circuit, avec ou sans nom.
#let point(p, nom: none, côté: "nord") = {
    zap.node("point", p)
    if nom != none { cetz.draw.content(p, anchor: _opposé.at(côté), padding: 0.13, nom) }
}

// La tension d'un point par rapport à la masse, dessinée à l'altitude `bas`.
#let tension(p, bas, nom, côté: "ouest") = {
    import cetz.draw: *
    let (x, y) = p
    zap.frame("masse", (x, bas))
    point(p)
    line((x, bas), (x, y - 0.1), mark: (end: "stealth", fill: blue, scale: 0.6), stroke: 0.6pt + blue)
    content((x, (y + bas) / 2), anchor: _opposé.at(côté), padding: 0.13, text(blue, nom))
}

// Une flèche de tension aux bornes d'un dipôle, de `a` vers `b`.
#let flèche(a, b, nom, côté: "nord", couleur: blue) = {
    import cetz.draw: *
    line(a, b, mark: (end: "stealth", fill: couleur, scale: 0.6), stroke: 0.6pt + couleur)
    content((a, 50%, b), anchor: _opposé.at(côté), padding: 0.1, text(couleur, nom))
}

// Le courant dans un fil : une pointe en `p`, tournée vers `sens`.
#let courant(p, sens, nom, côté: "nord") = {
    import cetz.draw: *
    let (dx, dy) = (droite: (1, 0), gauche: (-1, 0), haut: (0, 1), bas: (0, -1)).at(sens)
    let (x, y) = p
    mark((x + 0.12 * dx, y + 0.12 * dy), (x + dx, y + dy), symbol: "stealth", fill: black, stroke: 0pt, scale: 0.8)
    content(p, anchor: _opposé.at(côté), padding: 0.13, nom)
}

// Comparateur simple (17.3 et 17.6).
#let comparateur-simple = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -1.7
    wire((-0.9, 0.45), (-2.4, 0.45), (-2.4, bas))
    frame("masse", (-2.4, bas))
    wire((-0.9, -0.45), (-1.5, -0.45))
    tension((-1.5, -0.45), bas, $e$)
    wire((0.9, 0), (1.5, 0))
    tension((1.5, 0), bas, $s$, côté: "est")
})

// Comparateur à hystérésis non-inverseur (17.1, 17.4, 17.7 et 17.9).
// `référence` : le nom de la tension appliquée à l'entrée inverseuse, qui est
// sinon reliée à la masse.
#let comparateur-hystérésis(référence: none) = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -2
    if référence == none {
        wire((-0.9, 0.45), (-4.3, 0.45), (-4.3, bas))
        frame("masse", (-4.3, bas))
    } else {
        wire((-0.9, 0.45), (-4.3, 0.45))
        tension((-4.3, 0.45), bas, référence)
    }
    resistor("R", (-3.4, -0.45), (-1.4, -0.45), label: $R$)
    wire((-1.4, -0.45), (-0.9, -0.45))
    tension((-3.4, -0.45), bas, $e$)
    wire((-1.4, -0.45), (-1.4, -1.5))
    resistor("R'", (-1.4, -1.5), (1.4, -1.5), label: (content: $R'$, anchor: "south"))
    wire((1.4, -1.5), (1.4, 0))
    point((-1.4, -0.45))
    point((1.4, 0))
    wire((0.9, 0), (2.1, 0))
    tension((2.1, 0), bas, $s$, côté: "est")
})

// Le dipôle des entrainements 16.7, 16.10 et 16.13.
// `courants` : ajoute les intensités de l'entrainement 16.7.
#let dipôle-ALI(courants: false) = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -3.1
    let (xA, xB) = (-4.6, -1.8)
    wire((-0.9, 0.45), (xB, 0.45), (xB, 1.4), (1.5, 1.4), (1.5, 0))
    wire((0.9, 0), (1.5, 0))
    if not courants { wire((1.5, 0), (2, 0)) }
    wire((-0.9, -0.45), (xB, -0.45))
    resistor("R2", (xA, 0.45), (xB, 0.45), label: $R_2$)
    capacitor("C1", (xA, -0.45), (xB, -0.45), label: (content: $C_1$, anchor: "south"))
    wire((xA, 0.45), (xA, -0.45))
    wire((xA, 0), (xA - 1.1, 0))
    resistor("R1", (xB, -0.45), (xB, bas), label: $R_1$)
    frame("masse", (xB, bas))
    point((xB, 0.45))
    cetz.draw.content((xB, 0.45), anchor: "south-west", padding: 0.1)[B]
    point((xB, -0.45), nom: [C])
    point((xA, 0))
    cetz.draw.content((xA, 0), anchor: "north-east", padding: 0.1)[A]
    point((1.5, 0))
    tension((xA - 1.1, 0), bas, $v_"e"$)
    courant((xA - 0.55, 0), "droite", $i_"e"$)
    if courants {
        courant((xA + 0.4, 0.45), "gauche", $i_2$)
        courant((xA + 0.45, -0.45), "gauche", $i_C$, côté: "sud")
        courant((-1.35, 0.45), "droite", $i_-$, côté: "sud")
        courant((-1.35, -0.45), "droite", $i_+$, côté: "sud")
        courant((xB, bas + 0.35), "bas", $i_1$, côté: "est")
        courant((-0.1, 1.4), "droite", $i_3$)
    }
})

// -- Courbes -----------------------------------------------------------------

#let _trait-courbe = 0.9pt + red
#let _pointe = (end: "stealth", fill: black, scale: 0.6)

// Une caractéristique s(e) d'ALI saturé. `seuils` : la tension de bascule, ou
// les deux d'un cycle d'hystérésis. `inverseur` : s est basse quand e est grande.
#let caractéristique(seuils: (0,), inverseur: false, nom: none) = canvas(length: 0.8cm, {
    import cetz.draw: *
    set-style(content: (padding: 0.08))
    let (L, S) = (1.25, 0.9)
    line((-1.5, 0), (1.55, 0), mark: _pointe, stroke: 0.5pt)
    line((0, -1.2), (0, 1.3), mark: _pointe, stroke: 0.5pt)
    content((1.55, 0), anchor: "north", text(9pt, $e$))
    content((0, 1.3), anchor: "west", text(9pt, $s$))
    let signe = if inverseur { -1 } else { 1 }
    let (e1, e2) = (seuils.first(), seuils.last())
    line((-L, -signe * S), (e2, -signe * S), (e2, signe * S), stroke: _trait-courbe)
    line((L, signe * S), (e1, signe * S), (e1, -signe * S), stroke: _trait-courbe)
    if seuils.len() == 2 {
        // Le sens de parcours du cycle.
        let pointe(p, d) = {
            let (x, y) = p
            let (dx, dy) = d
            mark((x + 0.1 * dx, y + 0.1 * dy), (x + dx, y + dy), symbol: "stealth", fill: red, stroke: 0pt, scale: 0.8)
        }
        pointe(((e1 + e2) / 2 - 0.3, -signe * S), (1, 0))
        pointe(((e1 + e2) / 2 + 0.3, signe * S), (-1, 0))
        pointe((e2, 0.25 * signe), (0, signe))
        pointe((e1, -0.25 * signe), (0, -signe))
    }
    if nom != none { content((0, -1.55), nom) }
})

// La légende d'un chronogramme : `noms` en traits interrompus puis plein.
#let légende(interrompu, plein) = {
    set text(9pt)
    let trait(style) = box(baseline: -0.25em, canvas(length: 1cm, cetz.draw.line((0, 0), (0.55, 0), stroke: style)))
    [#trait((paint: blue, thickness: 1pt, dash: "densely-dotted")) #interrompu #h(1em) #trait(_trait-courbe) #plein]
}

// Un chronogramme : la sinusoïde ou toute fonction en rouge, un signal affine
// par morceaux (liste de points) en traits interrompus bleus.
#let chronogramme(
    plein: none,
    interrompu: none,
    domaine: (-1.25, 1.25),
    haut: 1.4,
    x: 1cm,
    y: 0.8cm,
    axe: $t$,
    ordonnée: none,
    nom: none,
    grille: none,
) = canvas(length: 1cm, {
    import cetz.draw: *
    let (kx, ky) = (x / 1cm, y / 1cm)
    let P(t, u) = (t * kx, u * ky)
    let (a, b) = domaine
    if grille != none {
        // Un carreau est divisé en six.
        for i in range(int(6 * a), int(6 * b) + 1) {
            let gris = if calc.rem(i, 6) == 0 { 0.6pt + luma(60%) } else { 0.3pt + luma(87%) }
            line(P(i / 6, -haut), P(i / 6, haut), stroke: gris)
        }
        for i in range(-int(calc.round(6 * haut)), int(calc.round(6 * haut)) + 1) {
            let gris = if calc.rem(i, 6) == 0 { 0.6pt + luma(60%) } else { 0.3pt + luma(87%) }
            line(P(a, i / 6), P(b, i / 6), stroke: gris)
        }
    }
    line(P(a, 0), (b * kx + 0.2, 0), mark: _pointe, stroke: 0.5pt)
    line(P(0, -haut), (0, haut * ky + 0.15), mark: _pointe, stroke: 0.5pt)
    content((b * kx + 0.2, 0), anchor: "north", padding: 0.08, text(9pt, axe))
    if ordonnée != none { content((0, haut * ky + 0.1), anchor: "west", padding: 0.12, text(9pt, ordonnée)) }
    if type(plein) == function {
        let n = 160
        line(..range(n + 1).map(i => { let t = a + (b - a) * i / n; P(t, plein(t)) }), stroke: _trait-courbe)
    } else if plein != none {
        line(..plein.map(p => P(..p)), stroke: _trait-courbe)
    }
    if interrompu != none {
        line(..interrompu.map(p => P(..p)), stroke: (paint: blue, thickness: 1pt, dash: "densely-dotted"))
    }
    if nom != none { content((0, -haut * ky - 0.1), anchor: "north", nom) }
})

// Un créneau ±1 (ou ±`ampl`) sur `domaine`, donné par ses instants de bascule.
#let créneau(départ, bascules, domaine: (-1.25, 1.25), ampl: 1) = {
    let points = ((domaine.at(0), départ * ampl),)
    let état = départ
    for t in bascules {
        points.push((t, état * ampl))
        état = -état
        points.push((t, état * ampl))
    }
    points.push((domaine.at(1), état * ampl))
    points
}
