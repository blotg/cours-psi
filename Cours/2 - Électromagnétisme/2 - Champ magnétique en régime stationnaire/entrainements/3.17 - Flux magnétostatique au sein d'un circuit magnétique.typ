#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.17",
    titre: "Flux magnétostatique au sein d'un circuit magnétique",
    durée: 2,
    sans-calculatrice: true,
)

// L'unité du dessin est a/2 ; la profondeur, fuyante, est décalée de (1, 1).
#let circuit-magnétique = canvas(length: 0.31cm, {
    import cetz.draw: *
    let (clair, foncé) = (rgb("#b9b9ff"), rgb("#8484f5"))
    let trait = 0.6pt
    // Les faces du dessus et de droite, puis la face avant.
    line((0, 8), (1, 9), (17, 9), (16, 8), close: true, fill: foncé, stroke: trait)
    line((16, 8), (17, 9), (17, 1), (16, 0), close: true, fill: foncé, stroke: trait)
    rect((0, 0), (16, 8), fill: clair, stroke: trait)
    for x in (2, 9) {
        rect((x, 2), (x + 5, 6), fill: foncé, stroke: trait)
        rect((x + 1, 3), (x + 5, 6), fill: white, stroke: trait)
    }
    // Les lignes de champ : elles montent dans la colonne bobinée.
    let tirets = (dash: "dashed", thickness: 0.8pt)
    rect((0.4, 0.4), (15.6, 7.6), stroke: tirets)
    rect((1.6, 1.6), (8, 6.4), stroke: tirets)
    for (p, q) in (
        ((0.4, 6.3), (0.4, 7)), ((6, 7.6), (6.8, 7.6)), ((12.5, 7.6), (13.3, 7.6)),
        ((15.6, 3), (15.6, 2.3)), ((5.6, 0.4), (4.8, 0.4)), ((12.4, 0.4), (11.6, 0.4)),
        ((5, 6.4), (5.8, 6.4)), ((8, 2.9), (8, 2.2)), ((5.4, 1.6), (4.6, 1.6)),
    ) { pointe(p, q, échelle: 0.6) }
    // Les sections, hachurées, et leur orientation.
    let section(x, y, couleur, s) = {
        line((x, y), (x + 2, y), (x + 3, y + 1), (x + 1, y + 1), close: true, stroke: 0.6pt + couleur, fill: couleur.transparentize(60%))
        line((x + 1.5, y + 0.5), (x + 1.5, y + 0.5 + 1.7 * s), ..trait-fléché(couleur: couleur, épaisseur: 1.2pt, échelle: 0.7))
    }
    let (vert, violet) = (rgb("#1b7f1b"), rgb("#8a0f8a"))
    section(0, 4.6, red, 1)
    section(7, 4, vert, -1)
    section(14, 4, violet, -1)
    let étiquette(p, couleur, nom) = content(p, text(8.5pt, couleur, nom))
    étiquette((4.6, 5.2), red, $(S)$)
    étiquette((11.4, 5.2), vert, $(S_1)$)
    étiquette((12.6, 3.7), violet, $(S_2)$)
    // La bobine : le courant va vers la droite sur la face avant.
    for i in range(8) {
        let y = 2.2 + i * 0.3
        line((0, y), (2, y), (3, y + 1), stroke: 0.9pt + red)
    }
    line((-2, 2.2), (0, 2.2), stroke: 0.9pt + red)
    pointe((-1.5, 2.2), (-0.7, 2.2), couleur: red, échelle: 0.6)
    line((-2, 5.3), (0, 5.3), stroke: 0.9pt + red)
    content((-1.2, 2.1), anchor: "north", padding: 0.2, text(red, $I$))
})

#let (μr, a, N, I, ℓ) = (4000, 0.2, 1000, 0.2, 2.5)
#let B = 4e-7 * calc.pi * μr * N * I / ℓ
#let φ = B * a * a

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        // Cahier : ℓ = 10 cm était la longueur du solénoïde, d'où un champ de 10 T,
        // hors d'atteinte du fer, qui sature vers 2 T. Dans un circuit magnétique
        // fermé, c'est la longueur du circuit qui intervient. Avec les proportions
        // du dessin (colonnes de 20 cm), on trouve environ 2,5 m.
        Dans le circuit magnétique représenté ci-contre, de perméabilité relative $mu_r = #num("4000")$, chaque colonne possède une section carrée de côté $a = #quan[20 cm]$. Celle de gauche est bobinée, formant un solénoïde de $N = #num("1000")$ spires jointives.

        Le circuit est alimenté par un courant d'intensité $I = #quan[200 mA]$. Le champ magnétostatique produit est guidé dans le circuit selon les lignes fléchées en tirets et a pour intensité $B = mu_0 mu_r N I slash ell$ dans la colonne de gauche, où $ell = #quan[2.5 m]$ est la longueur équivalente du circuit.
    ],
    circuit-magnétique,
)

#question(réponse: [$B approx #qty(B, "T", chiffres: 1)$])[
    Calculer avec un chiffre significatif la valeur du champ magnétostatique au sein du solénoïde.
][
    $ B = mu_0 mu_r (N I)/ell = 4 pi times 10^(-7) thin #unit("H/m") times #num("4000") times (#num("1000") times #quan[0.2 A])/#quan[2.5 m] approx #qty(B, "T", chiffres: 1) $
]

// Cahier : φ = NBS (4·10² Wb), qui compte N fois le flux d'une spire. La
// conservation du flux porte sur le flux à travers une section : φ = BS.
#question(réponse: [$phi = #qty(φ, "Wb", chiffres: 2)$])[
    Le flux magnétostatique à travers $(S)$, section de la colonne de gauche, s'exprime comme $phi = B S$. Calculer $phi$.
][
    $ phi = B a^2 = #qty(B, "T", chiffres: 1) times (#quan[0.2 m])^2 = #qty(φ, "Wb", chiffres: 2) $
]

// Cahier : 3·10² Wb.
#question(réponse: [$phi_1 = #qty(0.75 * φ, "Wb", chiffres: 2)$])[
    Sachant que le flux $phi_2$ traversant $(S_2)$ vérifie $4 phi_2 = phi$, calculer le flux $phi_1$ traversant $(S_1)$.
][
    Le champ magnétique est à flux conservatif et il est guidé par le circuit : le flux qui monte par la colonne de gauche redescend par les deux autres. Donc $phi = phi_1 + phi_2$, soit
    $ phi_1 = phi - phi/4 = 3/4 phi = 3/4 times #qty(φ, "Wb", chiffres: 2) = #qty(0.75 * φ, "Wb", chiffres: 2) $
]
