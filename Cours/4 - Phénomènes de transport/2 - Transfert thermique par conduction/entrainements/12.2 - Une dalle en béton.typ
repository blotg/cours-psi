#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.2",
    titre: "Une dalle en béton",
    durée: 3,
)

#let dalle = canvas(length: 0.8cm, {
    import cetz.draw: *
    let axe = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    let (l, e) = (2.8, 1.4)
    rect((0, 0), (l, e), fill: luma(85%), stroke: none)
    line((0, 0), (l, 0), stroke: 0.8pt)
    line((0, e), (l, e), stroke: 0.6pt)
    line((-0.2, 0), (-0.2, e + 0.7), ..axe)
    content((-0.2, e + 0.6), anchor: "west", padding: 0.12, $x$)
    for (y, nom) in ((0, $0$), (e, $e$)) {
        line((-0.3, y), (-0.1, y), stroke: 0.6pt)
        content((-0.35, y), anchor: "east", padding: 0.05, nom)
    }
    for (x, y, nom) in ((0.7, 0, "A"), (1.4, 0.5, "B"), (2.1, e, "C")) {
        circle((x, y), radius: 0.055, fill: black)
        content((x + 0.05, y - 0.05), anchor: "north-west", padding: 0.06, nom)
    }
    // La base : ez sort du plan de la figure.
    let O = (4.4, 0.4)
    line(O, (rel: (0, 0.8), to: O), ..axe)
    content((rel: (0, 0.7), to: O), anchor: "west", padding: 0.12, $ex$)
    line(O, (rel: (-0.8, 0), to: O), ..axe)
    content((rel: (-0.8, 0), to: O), anchor: "north", padding: 0.12, $ey$)
    circle(O, radius: 0.12, fill: white, stroke: 0.6pt)
    circle(O, radius: 0.03, fill: black)
    content(O, anchor: "north-west", padding: 0.15, $ez$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère une dalle en béton d'épaisseur $e = #quan[20 cm]$ et de conductivité thermique #box($lambda = #quan[1.2 W/m/K]$) séparant deux pièces d'une habitation. La température de la face inférieure contenant A est $T_"A" = #quan[8 °C]$ et celle de la face supérieure contenant C est $T_"C" = #quan[18 °C]$. La température en un point $"M"(x, y, z)$ du béton ne dépend que de $x$ en régime stationnaire. Le vecteur densité de courant thermique en M est $va(j)_"th" ("M") = -lambda dv(T, x) ex$.
    ],
    dalle,
)

#question(réponse: [ⓑ et ⓔ])[
    Parmi les propositions suivantes, lesquelles sont vraies ?
    #choix(colonnes: 3)[$va(j)_"th" ("A") dot ex > 0$][$va(j)_"th" ("B") dot ex < 0$][$va(j)_"th" ("C") dot ex = 0$][$va(j)_"th" ("A") dot ey > 0$][$va(j)_"th" ("B") dot ey = 0$][$va(j)_"th" ("C") dot ey < 0$]
][
    Réponses ⓑ et ⓔ. En régime stationnaire, le profil de température dans la dalle est affine, donc, en tout point du béton,
    $ va(j)_"th" = -lambda (T_"C" - T_"A")/e ex quad "avec" quad (T_"C" - T_"A")/e = #quan[50 K/m] > 0 $
    La chaleur descend, de la face chaude vers la face froide.
]

#question(réponse: [$norm(va(j)_"th" ("B")) = #qty(calc.round(1.2 * 10 / 0.2), "W/m^2")$])[
    Calculer $norm(va(j)_"th" ("B"))$.
][
    $ norm(va(j)_"th" ("B")) = lambda abs(T_"C" - T_"A")/e = #quan[1.2 W/m/K] times #quan[10 K]/#quan[0.20 m] = #qty(calc.round(1.2 * 10 / 0.2), "W/m^2") $
]
