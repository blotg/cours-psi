// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// Une formule haute parmi des propositions sur plusieurs lignes : un peu d'air au-
// dessus et en dessous, que choix() ne prévoit pas.
#let haute(formule) = box(inset: (y: 0.35em), formule)

// Un couple rédox : cpl("Cu^2+", "Cu").
#let cpl(a, b) = box[#ce(a)\/#ce(b)]

// -- Courbes intensité-potentiel ---------------------------------------------
//
// Une courbe est une somme de branches. Chacune est une fonction E → i, nulle
// jusqu'à `seuil`, qui passe ensuite par le point `repère` = (E, i) : c'est lui
// qui dit si elle est anodique (à droite du seuil, i > 0) ou cathodique (à
// gauche, i < 0). Les lectures demandées sont donc exactes sur le dessin.
// `pente` : part linéaire du départ, non nulle pour un système rapide.
// `palier` : valeur absolue du courant limite de diffusion.
#let branche(seuil, repère, exposant: 2, pente: 0, palier: none) = E => {
    let (E1, i1) = repère
    let u = (E - seuil) / (E1 - seuil)
    if u <= 0 { return 0 }
    let i = i1 * (pente * u + (1 - pente) * calc.pow(u, exposant))
    if palier == none { i } else { i / calc.root(1 + calc.pow(i / palier, 4), 4) }
}

// Les points de la courbe entre deux potentiels, coupée aux courants extrêmes.
#let points-courbe(branches, étendue, limites, n: 400) = {
    let f(E) = branches.map(b => b(E)).sum()
    let (E0, E1) = étendue
    let (bas, haut) = limites
    let points = ()
    let avant = none
    for k in range(n + 1) {
        let E = E0 + (E1 - E0) * k / n
        let i = f(E)
        let ici = (E, i)
        if avant != none {
            // Le segment sort du cadre, ou y entre : on ajoute le point du bord.
            for bord in (bas, haut) {
                let (Ea, ia) = avant
                if (ia - bord) * (i - bord) < 0 {
                    points.push((Ea + (E - Ea) * (bord - ia) / (i - ia), bord))
                }
            }
        }
        if i >= bas and i <= haut { points.push(ici) }
        avant = ici
    }
    points
}

// Une réaction écrite de part et d'autre du point (x, y) d'une courbe, la flèche
// centrée sur ce point : `sens: 1` vers la droite, -1 vers la gauche.
#let réaction(p, gauche, droite, sens: 1, taille: 8pt, demi: 0.28) = {
    import cetz.draw: *
    let (x, y) = p
    let (a, b) = if sens > 0 { ((x - demi, y), (x + demi, y)) } else { ((x + demi, y), (x - demi, y)) }
    line(a, b, mark: (end: "stealth", fill: black, scale: 0.55), stroke: 0.5pt)
    content((x - demi - 0.08, y), anchor: "east", text(taille, gauche))
    content((x + demi + 0.08, y), anchor: "west", text(taille, droite))
}

// Le graphe : axes, quadrillage, courbes. En coordonnées réelles, `échelle`
// donnant les cm par unité.
// `pas` : maille du quadrillage, `none` pour s'en passer.
// `courbes` : tableau de (branches: (…), de: E, à: E, couleur: …, tirets: …).
// `fond`, `dessin` : ce qu'on trace dessous ou dessus, en fonction de P, qui
// convertit (E, i) en coordonnées du dessin.
#let graphe-iE(
    E: (-0.2, 0.7),
    i: (-5, 5),
    échelle: (4, 0.3),
    pas: none,
    noms: ($E$, $i$),
    axe-i: 0,
    courbes: (),
    fond: P => (),
    dessin: P => (),
) = canvas(length: 1cm, {
    import cetz.draw: *
    let (sx, sy) = échelle
    let P(e, j) = ((e - axe-i) * sx, j * sy)
    let (E0, E1) = E
    let (i0, i1) = i
    fond(P)
    if pas != none {
        let (pE, pi) = pas
        let grille = 0.4pt + luma(80%)
        for k in range(calc.ceil(E0 / pE - 1e-6), calc.floor(E1 / pE + 1e-6) + 1) {
            line(P(k * pE, i0), P(k * pE, i1), stroke: grille)
        }
        for k in range(calc.ceil(i0 / pi - 1e-6), calc.floor(i1 / pi + 1e-6) + 1) {
            line(P(E0, k * pi), P(E1, k * pi), stroke: grille)
        }
    }
    let axe = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line(P(E0, 0), (rel: (0.3, 0), to: P(E1, 0)), ..axe)
    line(P(axe-i, i0), (rel: (0, 0.3), to: P(axe-i, i1)), ..axe)
    content((rel: (0.35, 0), to: P(E1, 0)), anchor: "west", text(9pt, noms.at(0)))
    content((rel: (0.1, 0.25), to: P(axe-i, i1)), anchor: "west", text(9pt, noms.at(1)))
    for c in courbes {
        let points = points-courbe(c.branches, (c.de, c.à), i)
        line(
            ..points.map(((e, j)) => P(e, j)),
            stroke: (
                paint: c.at("couleur", default: blue),
                thickness: if c.at("tirets", default: false) { 0.7pt } else { 1.1pt },
                dash: if c.at("tirets", default: false) { "dashed" } else { none },
            ),
        )
    }
    dessin(P)
})

// Un repère sur l'axe des potentiels : un trait, et son étiquette d'un côté.
#let repère-E(p, étiquette, côté: "south", écart: 0.14) = {
    import cetz.draw: *
    let (x, y) = p
    line((x, y - 0.1), (x, y + 0.1), stroke: 0.8pt)
    let s = if côté == "south" { -1 } else { 1 }
    content((x, y + s * écart), anchor: if s < 0 { "north" } else { "south" }, text(8pt, étiquette))
}

// Un numéro cerclé, pour désigner une partie d'une courbe ou un domaine. Celui de
// la police (①) déborde de sa chasse : on le redessine, comme les lettres de choix.
#let rond(n, fond: none) = context if target() == "html" { str.from-unicode(0x2460 + n - 1) } else {
    box(
        width: 1.15em,
        height: 1.15em,
        radius: 50%,
        stroke: 0.4pt,
        fill: fond,
        align(center + bottom, block(inset: (bottom: 0.3em), text(size: 0.8em, bottom-edge: "baseline", str(n)))),
    )
}

// Le même sur un dessin, posé en p sur un fond blanc.
#let repérage(p, n) = {
    import cetz.draw: *
    content(p, text(8.5pt, rond(n, fond: white)))
}

// La courbe d'un couple rapide Ox/Red, qui coupe l'axe au potentiel `seuil` et
// atteint ±i1 à une distance w de ce potentiel.
#let couple-rapide(seuil, w, i1, pente: 0.18, exposant: 2.4) = (
    branche(seuil, (seuil + w, i1), pente: pente, exposant: exposant),
    branche(seuil, (seuil - w, -i1), pente: pente, exposant: exposant),
)

// -- Piles -------------------------------------------------------------------
//
// Deux béchers, un pont salin, une résistance. Chaque demi-pile est décrite par
// (métal, solution, électrode: couleur, liquide: couleur). `courant` : la flèche
// et le nom de I, sur la branche "gauche" ou "droite" ; dans les deux cas le
// courant sort de l'électrode de gauche.
#let pile(gauche, droite, pont: none, dipôle: none, courant: "gauche") = canvas(length: 0.8cm, {
    import cetz.draw: *
    let trait = 0.7pt
    let (large, haut, niveau) = (2.5, 1.75, 1.25)
    let écart = 0.55
    let électrodes = (0.5, large + écart + large - 0.5)
    for (x0, demi) in ((0, gauche), (large + écart, droite)) {
        rect((x0, 0), (x0 + large, niveau), fill: demi.liquide, stroke: none)
        line((x0, niveau), (x0 + large, niveau), stroke: 0.4pt)
        content((x0 + large / 2, 0.02), anchor: "south", padding: 0.06, text(7.5pt, demi.solution))
    }
    // Le pont salin, un U renversé, puis les électrodes.
    let (a, b) = (large - 0.52, large + écart + 0.52)
    let (e, bas, coude) = (0.24, 0.5, 2.1)
    line(
        (a - e / 2, bas), (a - e / 2, coude + e), (b + e / 2, coude + e), (b + e / 2, bas), (b - e / 2, bas),
        (b - e / 2, coude), (a + e / 2, coude), (a + e / 2, bas), close: true, fill: luma(96%), stroke: trait,
    )
    if pont != none { content(((a + b) / 2, coude + e + 0.06), anchor: "south", text(7.5pt, pont)) }
    for (x, demi) in électrodes.zip((gauche, droite)) {
        rect((x - 0.16, 0.5), (x + 0.16, 2.35), fill: demi.électrode, stroke: 0.5pt)
    }
    content((électrodes.at(0) - 0.28, 2.2), anchor: "east", gauche.métal)
    content((électrodes.at(1) + 0.28, 2.2), anchor: "west", droite.métal)
    for x0 in (0, large + écart) {
        line((x0, haut), (x0, 0), (x0 + large, 0), (x0 + large, haut), stroke: trait)
    }
    // Le circuit extérieur.
    let y = 3.35
    let milieu = large + écart / 2
    line((électrodes.at(0), 2.35), (électrodes.at(0), y), (milieu - 0.6, y), stroke: trait)
    line((électrodes.at(1), 2.35), (électrodes.at(1), y), (milieu + 0.6, y), stroke: trait)
    rect((milieu - 0.6, y - 0.2), (milieu + 0.6, y + 0.2), stroke: trait, name: "R")
    if dipôle != none { content("R", text(9pt, dipôle)) }
    let flèche = (stroke: none, mark: (end: "stealth", fill: black, scale: 0.8))
    if courant == "gauche" {
        let x = (électrodes.at(0) + milieu - 0.6) / 2
        line((x - 0.2, y), (x + 0.2, y), ..flèche)
        content((x, y + 0.2), anchor: "south", $I$)
    } else {
        let x = électrodes.at(1)
        line((x, y - 0.3), (x, y - 0.7), ..flèche)
        content((x + 0.2, y - 0.5), anchor: "west", $I$)
    }
})

// -- Électrolyse de l'entrainement 31.11 -------------------------------------
//
// L'allure des courbes, sans respecter l'échelle des potentiels, comme le dit
// l'énoncé : la clé est l'abscisse sur le dessin. `tensions: true` ajoute les
// tensions de seuil.
#let courbes-électrolyse(tensions: false) = canvas(length: 0.95cm, {
    import cetz.draw: *
    let noir = (stroke: 1.2pt)
    let axe = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line((-4.4, 0), (7.6, 0), ..axe)
    content((7.65, 0), anchor: "west", [$E$ (V)])
    line((0, -1.6), (0, 1.15), ..axe)
    content((0, 1.18), anchor: "south", $i$)
    let point(x, étiquette) = {
        circle((x, 0), radius: 0.06, fill: black)
        content((x, 0.12), anchor: "south", text(9pt, étiquette))
    }
    // Une branche cathodique partant de x, et sa réaction à la hauteur y.
    let réduction(x, y, produit, réactif) = {
        let f(u) = -1.55 * calc.pow(u, 1.45)
        line(..range(21).map(k => (x - 0.75 * k / 20, f(k / 20))), ..noir)
        let u = calc.pow(-y / 1.55, 1 / 1.45)
        réaction((x - 0.75 * u, y), produit, réactif, sens: -1, taille: 9pt)
    }
    line((-3.4, 0), (-2.4, 0), ..noir)
    point(-3.4)[A]
    point(-2.4, num("-0.20"))
    réduction(-3.4, -0.85, ce("H2"), ce("H+"))
    point(-1.45, num("-0.15"))
    réduction(-1.45, -1.3, ce("Pb"), ce("Pb^2+"))
    point(1.5, num("0.30"))
    réduction(1.5, -0.85, ce("Cu"), ce("Cu^2+"))
    point(3.1, num("0.60"))
    réduction(3.1, -1.3, ce("Ag"), ce("Ag+"))
    point(4.2, num("1.05"))
    line((4.2, 0), (6.4, 0), ..noir)
    line(..range(21).map(k => (6.4 + 0.7 * k / 20, 1.1 * calc.pow(k / 20, 1.3))), ..noir)
    réaction((6.4 + 0.7 * calc.pow(0.95 / 1.1, 1 / 1.3), 0.95), ce("H2O"), ce("O2"), taille: 9pt)
    if tensions {
        let cote = (mark: (symbol: "stealth", fill: red, scale: 0.6), stroke: 0.7pt + red)
        for (x, y, nom, ancre) in ((3.1, -0.2, $U_"s,Ag"$, "north"), (1.5, 0.6, $U_"s,Cu"$, "south")) {
            line((x, y), (6.4, y), ..cote)
            content(((x + 6.4) / 2 + 0.3, y), anchor: ancre, padding: 0.06, text(9pt, red, nom))
        }
        for x in (1.5, 6.4) { line((x, 0), (x, 0.6), stroke: (paint: red, thickness: 0.5pt, dash: "dotted")) }
        for x in (3.1, 6.4) { line((x, 0), (x, -0.2), stroke: (paint: red, thickness: 0.5pt, dash: "dotted")) }
    }
})
