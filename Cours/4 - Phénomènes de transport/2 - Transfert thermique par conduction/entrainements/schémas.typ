// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

#let _rose = rgb("#fbcaca")
#let _rose-foncé = rgb("#f8aeae")
#let _bleu = rgb("#ccccff")

// Des hachures à 45° dans le rectangle de coins opposés (x0, y0) et (x1, y1).
// `sens: -1` rend le symétrique du dessin par rapport à l'axe (Ox).
#let _hachures(coin, coin-opposé, pas: 0.3, sens: 1) = {
    import cetz.draw: line
    let ((x0, y0), (x1, y1)) = (coin, coin-opposé)
    // Chaque trait est la partie de la droite y = x + c intérieure au rectangle.
    let c = y0 - x1 + pas
    while c < y1 - x0 {
        let (début, fin) = (calc.max(x0, y0 - c), calc.min(x1, y1 - c))
        line((début, sens * (début + c)), (fin, sens * (fin + c)), stroke: 0.4pt + luma(30%))
        c += pas
    }
}

// Un conducteur cylindrique de section S d'axe (Ox), dont on isole une portion.
// `repères` : les abscisses de ses deux faces ; `longueur` : la cote portée
// au-dessus ; `détails` : ce que chaque schéma ajoute.
#let _cylindre(repères, longueur, détails) = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (0.3, 0.65)
    let (début, x1, x2, fin) = (0, 1.5, 4, 6)
    let gris = luma(94%)
    // Le conducteur, puis la portion étudiée par-dessus.
    circle((début, 0), radius: (a, b), fill: gris, stroke: none)
    rect((début, -b), (fin, b), fill: gris, stroke: none)
    circle((fin, 0), radius: (a, b), fill: gris, stroke: (dash: "dotted", thickness: 0.5pt))
    content((fin, 0), $S$)
    circle((x1, 0), radius: (a, b), fill: _rose, stroke: none)
    rect((x1, -b), (x2, b), fill: _rose, stroke: none)
    circle((x2, 0), radius: (a, b), fill: _rose-foncé, stroke: 0.6pt)
    arc((x1, b), start: 90deg, stop: 270deg, radius: (a, b), stroke: 0.6pt)
    arc((x1, -b), start: -90deg, stop: 90deg, radius: (a, b), stroke: (dash: "dotted", thickness: 0.5pt))
    line((x1, b), (x2, b), stroke: 0.6pt)
    line((x1, -b), (x2, -b), stroke: 0.6pt)
    // L'axe et les repères.
    line((début, -b - 0.25), (fin + 0.6, -b - 0.25), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((fin + 0.6, -b - 0.25), anchor: "north", padding: 0.12, $x$)
    for (x, nom) in ((x1, repères.at(0)), (x2, repères.at(1))) {
        line((x, -b - 0.2), (x, -b - 0.3), stroke: 0.6pt)
        content((x, -b - 0.6), nom)
    }
    line((x1, b + 0.2), (x2, b + 0.2), mark: (symbol: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content(((x1 + x2) / 2, b + 0.5), longueur)
    détails
})

// La tranche comprise entre x et x + dx.
#let tranche = _cylindre(($x$, $x + dd(x)$), $dd(x)$, {
    import cetz.draw: *
    line((0.2, 0), (rel: (0.6, 0)), mark: (end: "stealth", fill: black, scale: 0.5), stroke: 0.6pt)
    content((0.5, 0.3), $ex$)
})

// La barre de longueur L entre deux thermostats.
#let barre = _cylindre(([O], $L$), $L$, {
    import cetz.draw: *
    content((0.65, 0), $T_1$)
    content((4.9, 0), $T_2$)
})

// La vitre, entre l'extérieur (à gauche) et l'intérieur (à droite).
#let vitre = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (e, l, h) = (1.1, 1.5, 2.1)
    let gris = luma(90%)
    rect((-l, 0), (0, h), fill: _bleu, stroke: none)
    rect((e, 0), (e + l, h), fill: _rose, stroke: none)
    rect((0, 0), (e, h), fill: gris, stroke: 0.5pt)
    _hachures((0, 0), (e, h))
    let étiquette(y, corps) = content((e / 2, y), box(fill: gris, inset: 1.5pt, corps))
    content((-l / 2, 1.75))[Ext]
    étiquette(1.75)[vitre]
    content((e + l / 2, 1.75))[Int]
    content((-l / 2, 0.95), $T_1$)
    étiquette(0.95, $R_"th"$)
    content((e + l / 2, 0.95), $T_2$)
    line((-l - 0.2, 0), (e + l + 0.3, 0), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((e + l + 0.3, 0), anchor: "west", padding: 0.1, $x$)
    for (x, nom) in ((0, $0$), (e, $L$)) {
        line((x, 0.05), (x, -0.08), stroke: 0.6pt)
        content((x, -0.35), nom)
    }
})
