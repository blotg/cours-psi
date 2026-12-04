#import "@local/prepa:0.1.1": *

#show: exercice.with(
    titre: "Résistance à film métallique",
    ouvert: true,
    difficulté: 2,
)

Les résistances utilisées en travaux pratiques (photographie de droite) sont des résistances à film métallique. Elles sont constituées d'un cylindre en céramique recouvert d'un film de nickel-chrome ($gamma = #quan[1e6 S/m]$) de #quan[100 nm] d'épaisseur, découpé en hélice. Le pas de l'hélice est ajusté pour obtenir la résistance désirée.

#grid(
    columns: (1fr, 1fr),
    align: horizon,
    canvas({
        import cetz.draw: *
        // fils de connexion
        line((-4, 0), (-2.6, 0), stroke: 1.5pt + gray)
        line((2.6, 0), (4, 0), stroke: 1.5pt + gray)
        // cylindre de céramique
        rect((-2.2, -0.7), (2.2, 0.7), fill: rgb("#f3ead8"))
        // film métallique découpé en hélice
        let pas = 0.55
        let rainure = 0.12
        let pente = 0.3
        for k in range(8) {
            let x = -2.2 + k * pas
            line(
                (x, -0.7),
                (x + pas - rainure, -0.7),
                (x + pas - rainure + pente, 0.7),
                (x + pente, 0.7),
                close: true,
                fill: gray.darken(30%),
                stroke: none,
            )
        }
        // embouts, par-dessus les extrémités du film
        rect((-2.6, -0.85), (-2.2, 0.85), fill: gray.lighten(40%))
        rect((2.2, -0.85), (2.6, 0.85), fill: gray.lighten(40%))
        // étiquettes
        line((0.9, 0.7), (1.3, 1.5))
        content((1.3, 1.5), [film métallique], anchor: "south", padding: .2em)
        line((-0.6, -0.7), (-0.9, -1.5))
        content((-0.9, -1.5), [céramique], anchor: "north", padding: .2em)
        line((-2.4, 0.85), (-2.9, 1.5))
        content((-2.9, 1.5), [embout], anchor: "south", padding: .2em)
        line((3.4, 0), (3.6, -0.8))
        content((3.6, -0.8), [fil], anchor: "north", padding: .2em)
        // pas de l'hélice
        line((-2.2 + 3 * pas, -0.95), (-2.2 + 4 * pas, -0.95), mark: (symbol: ">>", fill: black))
        content((-2.2 + 3.5 * pas, -0.95), [pas], anchor: "north", padding: .2em)
    }),
    image("images/résistance échelle.jpg", width: 100%),
)

#question(
    coups-de-pouce: (
        "Mesurer la longueur et le diamètre du cylindre sur la photographie.",
        "Exprimer la résistance en fonction de la conductivité, de la longueur et de la section du ruban que forme le film une fois déroulé.",
        "Exprimer la longueur du ruban en fonction du pas, du rayon et de la longueur du cylindre.",
    ),
)[
    Quel pas l'hélice doit-elle avoir pour obtenir une résistance de #quan[1 kΩ] ?
][
    #let r = 2e-3
    #let h = 16e-3
    #let e = 100e-9
    #let gamma-film = 1e6
    #let R = 1e3
    #let l = calc.sqrt((2 * calc.pi * r * h) / (e * R * gamma-film))

    D'après la photographie, le cylindre a une longueur $h = #quan[16 mm]$ et un diamètre d'environ #quan[4 mm], soit un rayon $r = #quan[2 mm]$.

    L'hélice déroulée est un ruban de largeur $l$ (le pas, en négligeant la largeur de la rainure), de longueur $L$ et d'épaisseur $e$. Le ruban recouvre toute la surface latérale du cylindre, donc $l L = 2 pi r h$, d'où $L = (2 pi r h)/l$.

    La résistance est $R = L/(gamma e l) = (2 pi r h)/(gamma e l^2)$ d'où
    $ l = sqrt((2 pi r h)/(gamma e R)) = #qty(l, "m", chiffres: 2) $
    L'hélice fait alors une dizaine de tours sur les #quan[16 mm] du cylindre.
]
