#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.9",
    titre: "Représentation d'un signal",
    durée: 1,
)

// Les trois signaux, calculés avec les expressions de l'énoncé.
#let signal(moyenne, amplitude, T, φ) = t => moyenne + amplitude * calc.cos(2 * calc.pi * t / T + φ)
#let courbes = (
    (signal(2, 1, 5, 0), red.darken(10%), none),
    (signal(0, 0.5, 4, calc.pi / 2), blue, (3pt, 2pt)),
    (signal(0, 0.5, 2.5, calc.pi / 2), green.darken(30%), (0.8pt, 1.6pt)),
)
#let graphe = canvas(length: 1cm, {
    import cetz.draw: *
    let (X, Y) = (t => 0.8 * t, E => 0.8 * E)
    for t in range(2, 9, step: 2) { line((X(t), Y(-1)), (X(t), Y(3.3)), stroke: 0.4pt + luma(75%)) }
    for E in range(-1, 4) { line((0, Y(E)), (X(8), Y(E)), stroke: 0.4pt + luma(75%)) }
    for t in range(0, 9, step: 2) { content((X(t), Y(-1) - 0.22), text(8pt)[#t]) }
    for E in range(-1, 4) { content((-0.12, Y(E)), anchor: "east", text(8pt)[$#E$]) }
    let axe = (mark: (end: "stealth", fill: black, scale: 0.5), stroke: 0.6pt)
    line((0, Y(-1)), (0, Y(3.5)), ..axe)
    line((0, Y(-1)), (X(8.4), Y(-1)), ..axe)
    content((X(8.4) + 0.1, Y(-1)), anchor: "west", text(9pt)[$t$ (#unit("s"))])
    content((0.12, Y(3.5) + 0.05), anchor: "west", text(9pt)[$E(x_0, t)$])
    for (f, couleur, tirets) in courbes {
        let points = range(241).map(i => (X(8 * i / 240), Y(f(8 * i / 240))))
        line(..points, stroke: (paint: couleur, thickness: 1.1pt, dash: tirets))
    }
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        #set list(spacing: 1em)
        On considère trois signaux :
        - signal n° 1 : $E(x_0, t) = 2 + cos(2 pi t/T_1)$ avec $T_1 = #quan[5 s]$ ;
        - signal n° 2 : $E(x_0, t) = #num("0.5") cos(2 pi t/T_2 + pi/2)$ avec $T_2 = #quan[4 s]$ ;
        - signal n° 3 : $E(x_0, t) = #num("0.5") cos(2 pi t/T_3 + pi/2)$ avec $T_3 = #quan[2.5 s]$.
        On donne ci-contre leurs représentations graphiques (à $x_0$ fixé, en fonction du temps).

        #question(réponse: [Signal n° 1])[À quel signal la courbe en trait plein est-elle associée ?][
            Au signal n° 1 : c'est le seul dont la valeur moyenne n'est pas nulle.
        ]
        #question(réponse: [Signal n° 2])[À quel signal la courbe en tirets est-elle associée ?][
            Au signal n° 2 : sa période est de #quan[4 s].
        ]
        #question(réponse: [Signal n° 3])[À quel signal la courbe en pointillés est-elle associée ?][
            Au signal n° 3 : sa période est de #quan[2.5 s].
        ]
    ],
    graphe,
)
