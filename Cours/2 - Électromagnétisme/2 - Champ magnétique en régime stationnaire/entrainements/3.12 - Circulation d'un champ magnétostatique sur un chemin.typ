#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.12",
    titre: "Circulation d'un champ magnétostatique sur un chemin",
    durée: 2,
)

// Le quadrillage de pas d, les lignes de champ, puis le chemin et ses points.
#let schéma(lignes, chemin, points, B) = canvas(length: 0.36cm, {
    import cetz.draw: *
    quadrillage((0, 0), (13, 10))
    lignes
    content(B, text(blue, $va(B)$))
    chemin
    for (p, nom, ancre) in points {
        circle(p, radius: 0.18, fill: red, stroke: none)
        content(p, anchor: ancre, padding: 0.25, text(red, nom))
    }
    let cote = trait-fléché(double: true, échelle: 0.35, épaisseur: 0.5pt)
    line((12, 10.35), (13, 10.35), ..cote)
    content((12.5, 10.4), anchor: "south", padding: 0.1, $d$)
    line((13.35, 9), (13.35, 10), ..cote)
    content((13.4, 9.5), anchor: "west", padding: 0.15, $d$)
})

#let bleu = 0.7pt + blue
#let rouge = 1.6pt + red

#let schéma-a = schéma(
    for x in (2, 5, 8, 11) {
        cetz.draw.line((x, 10), (x, 0), stroke: bleu)
        pointe((x, 5.2), (x, 4.6), couleur: blue, échelle: 0.6)
    },
    cetz.draw.line((2, 7), (10, 7), (10, 3), stroke: rouge),
    (((2, 7), [A], "east"), ((10, 7), [B], "south"), ((10, 3), [C], "north")),
    (4, 1.2),
)

#let schéma-b = schéma(
    for y in (2, 4, 6, 8) {
        cetz.draw.line((13, y), (0, y), stroke: bleu)
        pointe((6.8, y), (6.2, y), couleur: blue, échelle: 0.6)
    },
    cetz.draw.line((1, 8), (9, 4), (3, 1), stroke: rouge),
    (((1, 8), [A], "south"), ((9, 4), [B], "north-west"), ((3, 1), [C], "east")),
    (12, 7),
)

// Le centre est en (6,5 ; 5) : A et B sont à 3,5 d du centre, C à 1,5 d.
#let schéma-c = schéma(
    for r in (0.8, 1.5, 4.5) {
        cetz.draw.circle((6.5, 5), radius: r, stroke: bleu)
        pointe((6.3, 5 + r), (6.8, 5 + r), couleur: blue, échelle: 0.6)
    },
    {
        cetz.draw.arc((10, 5), start: 0deg, stop: -180deg, radius: 3.5, stroke: rouge)
        cetz.draw.line((3, 5), (5, 5), stroke: rouge)
    },
    (((10, 5), [A], "south"), ((3, 5), [B], "south"), ((5, 5), [C], "south-east")),
    (8.5, 7.9),
)

La circulation $cal(C) = integral_((Gamma)) va(B) dot va(dd(ell))$ du champ magnétostatique $va(B)$ le long d'un chemin orienté $(Gamma)$ dépend de l'orientation de ce chemin. Pour chaque cas, exprimer $cal(C)$ le long du chemin $overparen("ABC")$ en fonction du pas $d$ du quadrillage. Sur chaque ligne de champ, la norme $B$ du champ est supposée uniforme.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1.2em,
    row-gutter: 0.6em,
    align: (x, y) => if y == 0 { center } else { left },
    schéma-a, schéma-b, schéma-c,
    question(réponse: [$cal(C) = 4 B d$])[][
        Le chemin AB est perpendiculaire aux lignes de champ : $cal(C)_"AB" = 0$.

        Le chemin BC leur est parallèle et de même sens, sur une longueur $4 d$ : $cal(C)_"BC" = 4 B d$.

        Donc $cal(C) = 4 B d$.
    ],
    question(réponse: [$cal(C) = -2 B d$])[][
        Seule compte la projection du chemin sur la direction du champ, dirigé vers la gauche.

        De A à B, on avance de $8 d$ vers la droite : $cal(C)_"AB" = -8 B d$.

        De B à C, on avance de $6 d$ vers la gauche : $cal(C)_"BC" = 6 B d$.

        Donc $cal(C) = -2 B d$.
    ],
    question(réponse: [$cal(C) = (7 pi)/2 B d$])[][
        Le chemin AB est un demi-cercle de rayon $7/2 d$, parcouru dans le sens du champ : $cal(C)_"AB" = (7 pi)/2 B d$.

        Le chemin BC est perpendiculaire aux lignes de champ : $cal(C)_"BC" = 0$.

        Donc $cal(C) = (7 pi)/2 B d$.
    ],
)
