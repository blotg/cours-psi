#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "11.10",
    titre: "Igloo de survie",
    durée: 2,
    sans-calculatrice: true,
)

#let tirets = (dash: "dashed", thickness: 0.5pt)
#let cote = (mark: (symbol: "stealth", fill: black, scale: 0.5), stroke: 0.5pt)

#let cube = canvas(length: 0.8cm, {
    import cetz.draw: *
    // Le sommet avant gauche, et les trois arêtes qui en partent.
    let (u, v, w) = ((1.95, -0.2), (0.7, 0.55), (0, 2))
    let P(i, j, k) = (i * u.at(0) + j * v.at(0), i * u.at(1) + j * v.at(1) + k * w.at(1))
    line(P(0, 0, 0), P(1, 0, 0), P(1, 1, 0), P(1, 1, 1), P(0, 1, 1), P(0, 0, 1), close: true, stroke: 0.6pt)
    line(P(0, 0, 1), P(1, 0, 1), P(1, 1, 1), stroke: 0.6pt)
    line(P(1, 0, 0), P(1, 0, 1), stroke: 0.6pt)
    for Q in (P(0, 0, 0), P(1, 1, 0), P(0, 1, 1)) { line(P(0, 1, 0), Q, stroke: tirets) }
    line((-0.18, 0), (-0.18, 2), ..cote)
    content((-0.4, 1), $a$)
    line((-0.02, -0.18), (1.93, -0.38), ..cote)
    content((0.9, -0.52), $a$)
    line((2.1, -0.3), (2.8, 0.25), ..cote)
    content((2.65, -0.15), $a$)
})

#let cylindre = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b, h) = (1.4, 0.38, 1.4)
    circle((0, h), radius: (a, b), stroke: 0.6pt)
    arc((a, 0), start: 0deg, stop: 180deg, radius: (a, b), stroke: tirets)
    arc((-a, 0), start: 180deg, stop: 360deg, radius: (a, b), stroke: 0.6pt)
    line((-a, 0), (-a, h), stroke: 0.6pt)
    line((a, 0), (a, h), stroke: 0.6pt)
    line((a + 0.2, 0), (a + 0.2, h), ..cote)
    content((a + 0.25, h / 2), anchor: "west", padding: 0.05, $R_"cyl"$)
    circle((0, 0), radius: 0.03, fill: black)
    line((0, 0), (a * calc.cos(40deg), b * calc.sin(40deg)), ..cote)
    content((0.45, 0.68), $R_"cyl"$)
})

#let hémisphère = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (1.55, 0.42)
    arc((a, 0), start: 0deg, stop: 180deg, radius: a, stroke: 0.6pt)
    arc((-a, 0), start: 180deg, stop: 360deg, radius: (a, b), stroke: 0.6pt)
    arc((a, 0), start: 0deg, stop: 180deg, radius: (a, b), stroke: tirets)
    // Un méridien.
    let y0 = -b * calc.sin(70deg)
    arc((0, a), start: 90deg, stop: 180deg, radius: (a * calc.cos(70deg), a - y0), stroke: tirets)
    circle((0, 0), radius: 0.03, fill: black)
    line((0, 0), (a * calc.cos(45deg), a * calc.sin(45deg)), ..cote)
    content((0.3, 0.95), $R_"sph"$)
})

Un alpiniste, surpris par le mauvais temps, décide de construire un igloo de survie. Le volume de son igloo doit valoir #quan[1 m^3] ; il le construit avec des blocs de neige d'épaisseur $e = #quan[10 cm]$ et de conductivité thermique $lambda_"neige" = #quan[0.2 W/m/K]$. Il hésite entre trois formes d'igloo : un igloo cubique, un igloo cylindrique dont la hauteur est égale à son rayon et un igloo hémisphérique.

#block(width: 100%, below: 1em, align(center, grid(
    columns: 3,
    column-gutter: 4em,
    row-gutter: 0.4em,
    align: center + bottom,
    cube, cylindre, hémisphère,
    [Igloo cubique], [Igloo cylindrique], [Igloo hémisphérique],
)))

Pour les calculs numériques, on prendra : $1/root(3, pi) approx #num("0.7")$ et $root(3, 3/(2 pi)) approx #num("0.8")$. Pour que le volume intérieur des igloos soit de #quan[1 m^3],

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$R_"cyl" approx #quan[0.7 m]$])[quel doit être le rayon de l'igloo cylindrique ?][
        $V = pi R_"cyl"^2 times R_"cyl" = pi R_"cyl"^3$, donc $R_"cyl" = root(3, V/pi) approx #quan[0.7 m]$.
    ],
    question(réponse: [$R_"sph" approx #quan[0.8 m]$])[quel doit être le rayon de l'igloo hémisphérique ?][
        $V = 2/3 pi R_"sph"^3$, donc $R_"sph" = root(3, (3 V)/(2 pi)) approx #quan[0.8 m]$.
    ],
)

#let I(a, b, α) = $integral_#num(a)^#num(b) dd(r)/(#α lambda r^2)$
#question(réponse: [Cubique : ⓒ ; cylindrique : ⓐ ; hémisphérique : ⓑ])[
    On souhaite déterminer la résistance thermique de chaque igloo. Associer à chaque igloo l'expression de sa résistance thermique.
    #choix(I("0.7", "0.8", $3 pi$), I("0.8", "0.9", $2 pi$), I("1", "1.1", $5$))
][
    L'igloo cubique correspond à ⓒ, le cylindrique à ⓐ et l'hémisphérique à ⓑ.

    Une couche d'épaisseur $dd(r)$ et de surface $S(r)$ a pour résistance thermique $dd(r)/(lambda S(r))$, et ces couches sont en série. On cherche donc la surface d'échange avec l'air, sans le sol :
    // Pour le cube, r est l'arête et l'intégrale du cahier est une
    // approximation : l'arête extérieure passe de 1 m à 1,2 m, et non 1,1 m.
    - cube d'arête $r$ : $S(r) = 5 r^2$ ;
    - cylindre de rayon $r$ et de hauteur $r$ : $S(r) = pi r^2 + 2 pi r times r = 3 pi r^2$ ;
    - demi-sphère de rayon $r$ : $S(r) = 2 pi r^2$.
]

#let (λ, e) = (0.2, 0.1)
#let G(α, a) = α * λ * a * (a + e) / e
// `digits` tronque sans arrondir : on arrondit d'abord.
#let dixième(x) = num(calc.round(x, digits: 1), digits: 1)
#let G-sph = G(2 * calc.pi, 0.8)
// Cahier : 1/10,4 et 1/8,9 K/W, avec π ≈ 3,1.
#question(réponse: [L'igloo hémisphérique])[
    Après avoir calculé chacune des intégrales précédentes, quel igloo présente une résistance thermique approximative de $1/#num("8.9") thin #unit("K/W")$ ?
][
    Toutes les résistances thermiques sont de la forme
    $ R_"th" = integral_a^(a+e) dd(r)/(alpha lambda r^2) = 1/(alpha lambda) (1/a - 1/(a+e)) = e/(alpha lambda a (a+e)) $
    On trouve $1/#dixième(G(5, 1)) thin #unit("K/W")$ pour le cube, $1/#dixième(G(3 * calc.pi, 0.7)) thin #unit("K/W")$ pour le cylindre et $1/#dixième(G-sph) thin #unit("K/W")$ pour l'hémisphère. C'est l'igloo hémisphérique, le mieux isolé des trois.
]

#question(réponse: [#quan[11 °C]])[
    L'alpiniste dégage une puissance thermique de $phi = #quan[100 W]$. En déduire la différence de température entre l'intérieur de l'igloo hémisphérique et l'extérieur en régime stationnaire.
][
    $Delta T = R_"th" phi = #qty(calc.round(1 / G-sph, digits: 2), "K/W") times #quan[100 W] = #qty(calc.round(100 / G-sph), "K")$, soit un écart de #quan[11 °C].
]
