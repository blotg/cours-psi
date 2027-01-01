#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "21.1",
    titre: "Lignes de champ",
    durée: 1,
)

#let tirets = (dash: "dashed", thickness: 0.5pt)

// Des pointes de flèche seules, chacune donnée par un petit segment.
#let flèches(..paires) = {
    import cetz.draw: *
    for (a, b) in paires.pos() { line(a, b, mark: pointe, stroke: none) }
}

// a) Le contacteur. Le courant passe derrière le barreau de gauche vers la
// droite, donc devant de droite à gauche : le champ y descend.
#let schéma-contacteur(lignes: false) = canvas(length: 0.56cm, {
    import cetz.draw: *
    let e = 0.2
    contacteur(e)
    if lignes {
        for d in (0.25, 0.5, 0.75) {
            let (x1, x2, y1, y2) = (d, largeur-C + e + 1 - d, d, hauteur-C - d)
            rect((x1, y1), (x2, y2), stroke: tirets)
            flèches(((x1, 2.8), (x1, 2.5)), ((2.3, y1), (2.7, y1)), ((x2, 2.4), (x2, 2.7)), ((2.7, y2), (2.3, y2)))
        }
    }
})

// b) La machine : une spire, courant sortant en haut et rentrant en bas.
#let schéma-machine(lignes: false) = canvas(length: 0.68cm, {
    import cetz.draw: *
    machine
    courant((0, rayon-fil))
    courant((0, -rayon-fil), sortant: false)
    if lignes {
        for s in (1, -1) {
            for (θ, haut, creux) in ((20deg, 2.08, 0.35), (42deg, 1.96, 0.5), (64deg, 1.83, 0.55)) {
                let p(θ, r) = (r * calc.cos(θ), s * r * calc.sin(θ))
                let droite = p(θ, rayon-rotor)
                let gauche = p(180deg - θ, rayon-rotor)
                // Dans le rotor, puis à travers l'entrefer, puis dans le stator.
                bezier(gauche, droite, p(180deg - θ, rayon-rotor - creux), p(θ, rayon-rotor - creux), stroke: tirets)
                line(droite, p(θ, rayon-intérieur), stroke: tirets)
                line(gauche, p(180deg - θ, rayon-intérieur), stroke: tirets)
                let milieu = (rayon-intérieur + haut) / 2 + 0.05
                hobby(
                    p(θ, rayon-intérieur), p(θ + 8deg, milieu), p(90deg - (90deg - θ) * 0.45, haut), p(90deg, haut),
                    p(90deg + (90deg - θ) * 0.45, haut), p(172deg - θ, milieu), p(180deg - θ, rayon-intérieur),
                    stroke: tirets,
                )
                flèches(
                    (p(θ, rayon-rotor - 0.1), p(θ, rayon-intérieur + 0.05)),
                    (p(180deg - θ, rayon-intérieur + 0.1), p(180deg - θ, rayon-rotor - 0.05)),
                    ((0.1, s * haut), (-0.1, s * haut)),
                )
                let y = 0.25 * p(θ, rayon-rotor).at(1) + 0.75 * p(θ, rayon-rotor - creux).at(1)
                flèches(((-0.1, y), (0.1, y)))
            }
        }
    }
})

// c) Un circuit à un seul entrefer. Le courant passe devant le barreau de gauche
// vers la droite : le champ y monte.
#let schéma-entrefer(lignes: false) = canvas(length: 0.52cm, {
    import cetz.draw: *
    let (m, e) = (1.1, 0.15) // demi-longueur droite, demi-entrefer
    merge-path(close: true, fill: fer, stroke: trait, {
        line((4, e), (4, m))
        arc((4, m), start: 0deg, stop: 180deg, radius: 2)
        line((0, m), (0, -m))
        arc((0, -m), start: 180deg, stop: 360deg, radius: 2)
        line((4, -m), (4, -e))
        line((4, -e), (3, -e))
        line((3, -e), (3, -m))
        arc((3, -m), start: 360deg, stop: 180deg, radius: 1)
        line((1, -m), (1, m))
        arc((1, m), start: 180deg, stop: 0deg, radius: 1)
        line((3, m), (3, e))
    })
    bobine((x, y) => (x, y), -1.2)
    line((-1, 1.2), (-0.4, 1.2), mark: pointe, stroke: fil-bobine)
    if lignes {
        for d in (0.25, 0.5, 0.75) {
            line((d, -m), (d, m), stroke: tirets)
            line((4 - d, -m), (4 - d, m), stroke: tirets)
            arc((4 - d, m), start: 0deg, stop: 180deg, radius: 2 - d, stroke: tirets)
            arc((d, -m), start: 180deg, stop: 360deg, radius: 2 - d, stroke: tirets)
            flèches(
                ((d, -0.1), (d, 0.2)), ((4 - d, 0.1), (4 - d, -0.2)),
                ((1.9, m + 2 - d), (2.1, m + 2 - d)), ((2.1, -m - 2 + d), (1.9, -m - 2 + d)),
            )
        }
    }
})

// d) Le tore. Le courant passe derrière vers l'intérieur, devant vers
// l'extérieur : le champ tourne dans le sens trigonométrique.
#let schéma-tore(lignes: false) = canvas(length: 0.66cm, {
    import cetz.draw: *
    let (Ri, Re) = (1.18, 2.18)
    let P(x, y) = ((Re - x) * calc.cos(y * 25deg), (Re - x) * calc.sin(y * 25deg))
    circle((0, 0), radius: Re, fill: fer, stroke: trait)
    circle((0, 0), radius: Ri, fill: white, stroke: trait)
    bobine(P, -1.2)
    line(P(-1, -1.2), P(-0.4, -1.2), mark: pointe, stroke: fil-bobine)
    if lignes {
        for r in (1.43, 1.68, 1.93) {
            circle((0, 0), radius: r, stroke: tirets)
            for θ in (0deg, 90deg, 180deg, 270deg) {
                let p(θ) = (r * calc.cos(θ), r * calc.sin(θ))
                flèches((p(θ - 5deg), p(θ + 3deg)))
            }
        }
    }
})

Les lignes de champ « tournent » autour des courants et sont guidées par les matériaux ferromagnétiques. Dessiner l'allure des lignes de champ pour les machines ci-dessous en les orientant de manière cohérente avec le choix d'orientation du courant (dans le sens de la main droite).

#set par(justify: false)
#let cas(schéma, corrigé) = question(réponse: schéma(lignes: true))[#box(baseline: 100% - 1em, schéma())][
    #schéma(lignes: true)

    #corrigé
]
#grid(
    columns: (1fr,) * 4,
    column-gutter: 0.8em,
    cas(schéma-contacteur)[
        Les lignes de champ sont guidées par le matériau ferromagnétique : elles n'en sortent que dans les entrefers, perpendiculairement à l'interface, donc horizontalement.
    ],
    cas(schéma-machine)[
        Les lignes de champ ne sortent du matériau que dans l'entrefer, perpendiculairement à l'interface : elles y sont radiales.
    ],
    cas(schéma-entrefer)[
        Les lignes de champ ne sortent du matériau que dans l'entrefer, perpendiculairement à l'interface.
    ],
    cas(schéma-tore)[
        Le matériau n'a pas d'entrefer : les lignes de champ n'en sortent pas.
    ],
)
