#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.17",
    titre: "Signe d'une circulation électrostatique le long d'un chemin",
    durée: 1,
)

// Dix lignes de champ convergent vers q. A et B sont à la même distance de q,
// C et D aussi ; B et C sont sur la même ligne de champ.
#let chemins = canvas(length: 0.8cm, {
    import cetz.draw: *
    let polaire(r, θ) = (r * calc.cos(θ), r * calc.sin(θ))
    let (petit, grand) = (0.95, 1.6)
    for i in range(10) {
        let θ = i * 36deg
        line(polaire(1.9, θ), (0, 0), stroke: 0.6pt + blue)
        line(polaire(1.5, θ), polaire(1.25, θ), stroke: none, mark: (end: ">", fill: blue, stroke: blue, scale: 0.55))
    }
    let rouge = rgb("#ff5555")
    let (A, B, C, D) = (polaire(petit, 0deg), polaire(petit, 72deg), polaire(grand, 72deg), polaire(grand, -36deg))
    let arc-de-cercle(r, début, fin) = range(0, 31).map(i => polaire(r, début + (fin - début) * i / 30))
    line(..arc-de-cercle(petit, 0deg, 72deg), ..arc-de-cercle(grand, 72deg, -36deg), A, stroke: 1.6pt + rouge)
    for (point, nom, ancre) in ((A, "A", "north-east"), (B, "B", "east"), (C, "C", "south-east"), (D, "D", "north")) {
        circle(point, radius: 0.1, fill: rouge, stroke: none)
        content(point, anchor: ancre, padding: 0.13, box(fill: white, inset: 0.5pt, text(rouge, nom)))
    }
    circle((0, 0), radius: 0.09, fill: black)
    content((-0.12, -0.05), anchor: "north-east", padding: 0.08, box(fill: white, inset: 0.5pt, $q$))
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Les lignes du champ électrique $va(E)$ produit par une charge ponctuelle $q$ négative convergent vers cette charge. La circulation $cal(C) = integral va(E) dot va(dd(ell))$ le long d'un chemin orienté dépend de l'orientation de ce chemin.

        Pour chaque chemin orienté, indiquer si la circulation $cal(C)$ est positive, négative ou nulle.

        #set par(justify: false)
        #grid(
            columns: (1fr, 1fr, 1fr, 1fr),
            column-gutter: 0.8em,
            question(réponse: [Nulle])[$"A" -> "B"$][Nulle : le chemin est orthogonal à $va(E)$.],
            question(réponse: [Négative])[$"B" -> "C"$][Négative : le chemin s'éloigne de $q$, dans le sens opposé à $va(E)$.],
            question(réponse: [Nulle])[$"C" -> "D"$][Nulle : le chemin est orthogonal à $va(E)$.],
            question(réponse: [Positive])[$"D" -> "A"$][Positive : le chemin se rapproche de $q$, comme $va(E)$.],
        )
    ],
    chemins,
)
