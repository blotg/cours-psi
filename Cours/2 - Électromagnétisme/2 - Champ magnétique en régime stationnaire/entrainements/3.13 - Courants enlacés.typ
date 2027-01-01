#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.13",
    titre: "Courants enlacés",
    durée: 1,
)

#let rouge = 0.9pt + red
#let bleu = 1.3pt + blue

// Un fil vertical qui traverse un contour horizontal. La flèche du contour est
// sur sa partie arrière : vu de dessus, il tourne dans le sens direct.
#let schéma-a = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (1.5, 0.4)
    let P(t) = (a * calc.cos(t), b * calc.sin(t))
    arc(P(0deg), start: 0deg, stop: 180deg, radius: (a, b), stroke: rouge)
    pointe(P(130deg), P(137deg), couleur: red)
    // Le fil passe devant l'arrière du contour, et derrière l'avant.
    line((0, -1), (0, 1.15), stroke: 4pt + white)
    line((0, -1), (0, 1.15), stroke: bleu)
    pointe((0, 0.5), (0, 0.85), couleur: blue)
    arc(P(180deg), start: 180deg, stop: 360deg, radius: (a, b), stroke: 4pt + white)
    arc(P(180deg), start: 180deg, stop: 360deg, radius: (a, b), stroke: rouge)
    content((0.05, 0.95), anchor: "west", padding: 0.08, text(blue, $I$))
    content((-0.75, 0.45), anchor: "south", padding: 0.08, text(red, $(C)$))
})

// Un contour plan quelconque, parcouru dans le sens direct.
#let contour(C) = {
    import cetz.draw: *
    let P(t) = (t, 1 + 0.09 * calc.cos(2 * t - 40deg) + 0.05 * calc.cos(3 * t + 60deg))
    line(..range(72).map(i => P(5deg * i)), close: true, stroke: rouge)
    pointe(P(38deg), P(46deg), couleur: red)
    content(P(42deg), anchor: "south-west", padding: 0.06, text(red, C))
}

#let schéma-b = canvas(length: 0.8cm, {
    import cetz.draw: *
    contour($(C)$)
    sortant((-1.75, 0), rayon: 0.2)
    content((-1.75, 0.2), anchor: "south", padding: 0.08, text(blue, $I$))
})

#let schéma-c = canvas(length: 0.8cm, {
    import cetz.draw: *
    contour($(C)$)
    entrant((-0.25, 0), rayon: 0.2)
    content((-0.25, 0.2), anchor: "south", padding: 0.08, text(blue, $I$))
})

// Le fil s'enroule quatre fois autour du contour, de rayon 1 : à la distance
// 1 + δ cos 4φ de l'axe et à la cote −δ sin 4φ. Il passe donc derrière le
// contour en entrant dans le cercle, et devant en en sortant.
#let schéma-d = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (R, δ) = (1, 0.26)
    let P(φ) = (φ, R + δ * calc.cos(4 * φ))
    let tronçon(φ1, φ2, trait) = line(..range(25).map(i => P(φ1 + (φ2 - φ1) * i / 24)), stroke: trait)
    // Le quart de tour k : dedans en 90k + 45°, dehors en 90k.
    for k in range(4) { tronçon(90deg * k, 90deg * k + 45deg, bleu) }
    circle((0, 0), radius: R, stroke: 4.5pt + white)
    circle((0, 0), radius: R, stroke: rouge)
    for k in range(4) {
        tronçon(90deg * k + 58deg, 90deg * k + 77deg, 4.5pt + white)
        tronçon(90deg * k + 45deg, 90deg * k + 90deg, bleu)
        pointe(P(90deg * k + 86deg), P(90deg * k + 94deg), couleur: blue)
        pointe((90deg * k + 38deg, R), (90deg * k + 46deg, R), couleur: red)
    }
    content((-0.95, 0.95), anchor: "south-east", padding: 0.02, text(blue, $I$))
    content((0.95, -0.95), anchor: "north-west", padding: 0.02, text(red, $(C)$))
})

Pour chaque cas, exprimer l'intensité $I_"enl"$ des courants enlacés par le contour $(C)$ en fonction de l'intensité du courant $I$. Attention aux signes !

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.6em,
    align: (x, y) => if y == 0 { center + horizon } else { left },
    schéma-a, schéma-b, schéma-c, schéma-d,
    question(réponse: [$I_"enl" = I$])[][
        Vu de dessus, le contour tourne dans le sens direct : sa normale est vers le haut, comme le courant. $I_"enl" = I$.
    ],
    question(réponse: [$I_"enl" = 0$])[][
        Le contour n'enlace pas le fil : $I_"enl" = 0$, quels que soient l'orientation du contour et le sens de $I$.
    ],
    question(réponse: [$I_"enl" = -I$])[][
        La normale au contour est vers l'avant et le courant va vers l'arrière : $I_"enl" = -I$.
    ],
    question(réponse: [$I_"enl" = 4 I$])[][
        Le fil traverse quatre fois le disque délimité par le contour, dans le sens de la normale : $I_"enl" = 4 I$.
    ],
)
