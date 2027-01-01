#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.21",
    titre: "Effet de pointe",
    durée: 2,
    sans-calculatrice: true,
)

// La carte est calculée, en mètres : l'individu est assimilé à un demi-ellipsoïde
// conducteur (hauteur H, rayon b) posé sur le sol et plongé dans un champ qui vaut
// 100 V/m loin de lui. Le potentiel est connu en coordonnées ellipsoïdales (ξ, η) :
// V = E₀ z (1 − λ Q(ξ)/ξ), et ρ² X(ξ) est constant le long d'une ligne de champ.
#let (H, b, E0) = (1.9, 0.4, 100)
#let c = calc.sqrt(H * H - b * b)
#let ξ0 = H / c
#let arcoth(x) = calc.ln((x + 1) / (x - 1)) / 2
#let λ = ξ0 / (ξ0 * arcoth(ξ0) - 1)
#let ξ(ρ, z) = calc.max(
    ξ0,
    (calc.sqrt(ρ * ρ + calc.pow(z + c, 2)) + calc.sqrt(ρ * ρ + calc.pow(z - c, 2))) / (2 * c),
)
#let potentiel(ρ, z) = {
    let x = ξ(ρ, z)
    E0 * z * (1 - λ * (arcoth(x) - 1 / x))
}
#let flux(ρ, z) = {
    let x = ξ(ρ, z)
    ρ * ρ * (1 - λ * (arcoth(x) - x / (x * x - 1)))
}
// Résout f(x) = valeur, f croissante sur [bas, haut].
#let dichotomie(f, valeur, bas, haut) = {
    for _ in range(30) {
        let milieu = (bas + haut) / 2
        if f(milieu) < valeur { bas = milieu } else { haut = milieu }
    }
    (bas + haut) / 2
}
#let surface(z) = if z >= H { 0 } else { b * calc.sqrt(1 - calc.pow(z / H, 2)) }
#let équipotentielle(V) = range(-24, 25).map(i => i / 10).map(x => (x, dichotomie(z => potentiel(calc.abs(x), z), V, 0, 6)))
#let ligne-de-champ(départ) = {
    let points = ()
    for i in range(73) {
        let z = 3.6 - i / 20
        // La ligne est arrivée sur l'individu.
        if flux(surface(z), z) >= départ * départ { break }
        points.push((dichotomie(ρ => flux(ρ, z), départ * départ, surface(z), 4), z))
    }
    points
}

#let carte = canvas(length: 1.12cm, {
    import cetz.draw: *
    let vert = rgb("#5aab5a")
    for i in range(13) { line((-2.4 + 0.4 * i, 0), (-2.4 + 0.4 * i, 3.6), stroke: (paint: luma(55%), dash: "dotted", thickness: 0.6pt)) }
    for i in range(1, 10) { line((-2.4, 0.4 * i), (2.4, 0.4 * i), stroke: (paint: luma(55%), dash: "dotted", thickness: 0.6pt)) }
    rect((-2.4, -0.3), (2.4, 0), fill: luma(80%), stroke: none)
    for départ in (0.8, 1.6, 2.4) {
        let points = ligne-de-champ(départ)
        for s in (-1, 1) { line(..points.map(((x, z)) => (s * x, z)), stroke: 1.1pt + vert) }
    }
    line((0, 3.6), (0, H), stroke: 1.1pt + vert)
    let tirets = (paint: red, dash: "dashed", thickness: 1pt)
    for V in (100, 200, 300) {
        let points = équipotentielle(V)
        line(..points, stroke: tirets)
        content(points.first(), anchor: "east", padding: 0.08, text(red, $plus.minus #qty(V, "V")$))
    }
    line((-2.4, 0), (2.4, 0), stroke: tirets)
    content((-2.4, 0), anchor: "east", padding: 0.08, text(red, quan[0 V]))
    // L'individu, haut de 1,85 m.
    circle((0, 1.6), radius: 0.25, fill: black)
    rect((-0.2, 0.75), (0.2, 1.31), radius: 0.05, fill: black)
    for s in (-1, 1) {
        rect((s * 0.02, 0), (s * 0.2, 0.85), fill: black, stroke: none)
        rect((s * 0.24, 0.68), (s * 0.32, 1.28), radius: 0.04, fill: black, stroke: none)
    }
    let charge-négative(x, z) = {
        circle((x, z), radius: 0.095, fill: rgb("#b3b3ff"), stroke: 0.5pt)
        line((x - 0.055, z), (x + 0.055, z), stroke: 0.6pt)
    }
    for (x, z) in ((0.22, 1.9), (0.36, 1.4), (0.45, 1.0), (0.33, 0.4), ..range(5).map(i => (0.6 + 0.4 * i, 0.1))) {
        for s in (-1, 1) { charge-négative(s * x, z) }
    }
    for (x, z, nom, ancre) in ((-2.4, 1.5, "A", "west"), (0, 2.2, "B", "east")) {
        circle((x, z), radius: 0.055, fill: black)
        content((x, z), anchor: ancre, padding: 0.1, box(fill: white, inset: 0.5pt, nom))
    }
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un individu porte une charge négative, ce qui modifie localement les propriétés du champ électrique. La figure ci-contre représente qualitativement les lignes de champ en trait plein tandis que les (surfaces) équipotentielles sont illustrées en tirets. L'échelle du schéma est : 1 division $<->$ #quan[40 cm].

        #question(réponse: [ⓐ])[
            Comment sont orientées les lignes de champ électrique ?
            #choix[vers l'individu][sortant de l'individu]
        ][
            Réponse ⓐ. Les lignes de champ électrique sont orientées vers les charges négatives.
        ]

        #question(réponse: [Positif])[
            Quel est le signe des valeurs de potentiel électrique des équipotentielles représentées ?
        ][
            Positif. Comme $va(E) = -grad V$, le champ électrique pointe vers les potentiels décroissants : le potentiel augmente quand on s'éloigne de l'individu et du sol, où il est nul.
        ]

        #question(réponse: [Environ $#quan[1e2 V/m]$])[
            Évaluer l'ordre de grandeur du champ en A.
        ][
            En A, le champ est vertical. Les équipotentielles #quan[100 V] et #quan[200 V] y sont séparées d'environ #num("2.5") divisions, soit $#num("2.5") times #quan[40 cm] = #quan[1.0 m]$ :
            $ E("A") approx (#quan[200 V] - #quan[100 V])/#quan[1.0 m] = #quan[1e2 V/m] $
        ]
    ],
    carte,
)

#question(réponse: [ⓑ])[
    Indiquer par une analyse de la carte de champ, et sans aucun calcul, laquelle de ces propositions est vraisemblable :
    #choix[$va(E)("B") > va(E)("A")$][$norm(va(E)("B")) > norm(va(E)("A"))$][$va(E)("B") = va(E)("A")$][$norm(va(E)("B")) < norm(va(E)("A"))$]
][
    Réponse ⓑ. Les équipotentielles sont plus resserrées en B qu'en A, donc le champ électrique y est plus intense : c'est l'effet de pointe. La proposition ⓐ n'a pas de sens : on ne compare pas deux vecteurs, seulement leurs normes.
]
