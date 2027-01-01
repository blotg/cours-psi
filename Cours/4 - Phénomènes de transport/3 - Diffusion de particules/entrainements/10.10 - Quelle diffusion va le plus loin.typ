#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.10",
    titre: "Quelle diffusion va le plus loin ?",
    durée: 3,
    sans-calculatrice: true,
)

// Température (°C) et coefficient de diffusion (cm²/s) du carbone dans le fer.
#let mesures = ((25, 4e-17), (500, 3e-8), (800, 1.6e-6))
#let kelvins(θ) = θ + 273
#let points = mesures.map(((θ, D)) => (1000 / kelvins(θ), calc.log(D)))

// D en échelle logarithmique, en fonction de 1000/T gradué vers la gauche.
#let graphe(points: ()) = canvas(length: 1cm, {
    import cetz.draw: *
    let (large, haut) = (6.2, 4.4)
    let X(x) = (4.4 - x) / 3.8 * large
    let Y(y) = (y + 22) / 20 * haut
    let grille = 0.4pt + luma(75%)
    for x in (4, 3.5, 3, 2.5, 2, 1.5, 1) {
        line((X(x), 0), (X(x), haut), stroke: grille)
        content((X(x), -0.22), text(8pt)[#num(x)])
    }
    for y in range(-21, -2, step: 2) {
        line((0, Y(y)), (large, Y(y)), stroke: grille)
        content((-0.1, Y(y)), anchor: "east", text(8pt)[$10^#y$])
    }
    rect((0, 0), (large, haut), stroke: 0.6pt)
    content((large / 2, -0.62), text(9pt)[$1000 slash T$ (#unit("/K"))])
    content((-1.05, haut / 2), angle: 90deg, text(9pt)[$D$ (#unit("cm^2/s"))])
    if points.len() > 0 {
        let p = points.map(((x, y)) => (X(x), Y(y)))
        line(..p, stroke: 0.8pt + blue)
        for q in p { circle(q, radius: 0.06, fill: blue, stroke: none) }
    }
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        En raisonnant en ordres de grandeur, l'équation de diffusion fait le lien entre un temps caractéristique $tau$ et une longueur caractéristique de diffusion $L$ : on a $L = sqrt(D tau)$.

        L'acier est un alliage d'insertion constitué principalement de fer et de carbone à hauteur de #quan[0.02 %] à #quan[2 %] en masse. Il est important de contrôler précisément le taux de carbone car c'est essentiellement celui-ci qui confère à l'acier ses propriétés remarquables.

        On donne les coefficients de diffusion du carbone dans le fer à différentes températures :
        #table(
            columns: 4,
            align: center + horizon,
            stroke: 0.5pt + luma(50%),
            inset: 0.45em,
            [$Theta$ (#unit("°C"))], [25], [500], [800],
            [$D$ (#unit("cm^2/s"))], num("4e-17"), num("3e-8"), num("1.6e-6"),
        )

        #question(réponse: [#graphe(points: points)])[
            Reporter les valeurs expérimentales sur le graphique ci-contre, représentant le coefficient de diffusion en fonction de $1000/T$, où $T$ est la température exprimée en kelvins.
        ][
            #graphe(points: points)

            Attention à l'orientation de l'axe des abscisses : $1000/T$ y est décroissant, donc $T$ y est croissante.
        ]
    ],
    graphe(),
)

#question(réponse: [ⓑ])[
    Quel modèle vous semble le plus approprié ($A$ et $B$ sont des constantes positives) ?
    #choix[$A e^D = -B/T$][$ln(D) = A - B/T$][$A e^D = +B/T$][$ln(D) = A + B/T$]
][
    Réponse ⓑ. L'échelle verticale est logarithmique et les points sont à peu près alignés : $ln(D)$ est une fonction affine de $1/T$. De plus, $D$ augmente quand $1/T$ diminue, donc la pente est négative.
]

#let (T1, T3) = (kelvins(25), kelvins(800))
#let (ln1, ln3) = (calc.ln(4e-17), calc.ln(1.6e-6))
#question(réponse: [$B approx #quan[1e4 K]$])[
    Évaluer numériquement l'ordre de grandeur de $B$ si $D$ est exprimé en #unit("cm^2/s") et $T$ en kelvins.
][
    Entre les points à #quan[25 °C] (#quan[298 K]) et à #quan[800 °C] (#quan[1073 K]) :
    $ B = -(ln D_3 - ln D_1)/(1/T_3 - 1/T_1) = -((#num(calc.round(ln3, digits: 1))) - (#num(calc.round(ln1, digits: 1))))/(#num(1 / T3, chiffres: 2) - #num(1 / T1, chiffres: 2)) approx #quan[1e4 K] $
    On aurait aussi pu faire une régression linéaire.
]

Lorsque l'on fabrique une pièce d'acier, on observe localement des modifications de la structure cristallographique du fer. On obtient une structure granulaire, les grains se distinguant par des teneurs différentes en carbone. Les paramètres de maille ont pour dimension caractéristique $a approx #quan[1e-10 m]$ et les grains ont pour taille caractéristique $d approx #quan[10 um]$. Lors de ces transitions de phase, les atomes de carbone migrent par diffusion de façon à occuper les nouveaux interstices disponibles.

Évaluer la distance caractéristique (en mètres) sur laquelle est sensible le processus de diffusion au bout d'une heure :

// Le corrigé du cahier donne 3,6·10⁻¹⁰ m à 25 °C (puis 4·10⁻⁹ m) et conclut à
// 25 °C comme à 500 °C à une migration « à l'échelle d'une maille » : les
// valeurs et les commentaires sont repris ici.
#set par(justify: false)
#let L(D) = qty(calc.sqrt(D * 1e-4 * 3600), "m", chiffres: 1)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$L approx #L(4e-17)$])[à #quan[25 °C]][
        On convertit $D$ en #unit("m^2/s") :
        $ L & = sqrt(#num("4e-21") times 3600) \ & approx #L(4e-17) $
        C'est quelques dizaines de mailles, très inférieur à la taille d'un grain : le carbone ne migre pas.
    ],
    question(réponse: [$L approx #L(3e-8)$])[à #quan[500 °C]][
        $ L & = sqrt(#num("3e-12") times 3600) \ & approx #L(3e-8) $
        C'est une dizaine de fois la taille d'un grain : le carbone change de grain.
    ],
    question(réponse: [$L approx #L(1.6e-6)$])[à #quan[800 °C]][
        $ L & = sqrt(#num("1.6e-10") times 3600) \ & approx #L(1.6e-6) $
        Le carbone migre sur un grand nombre de grains.
    ],
)
