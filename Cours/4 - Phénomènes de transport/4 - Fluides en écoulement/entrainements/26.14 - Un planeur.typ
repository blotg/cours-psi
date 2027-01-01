#import "@local/prepa:0.1.1": *
#import "schémas.typ": silhouette

#show: entrainement.with(
    numéro: "26.14",
    titre: "Un planeur",
    durée: 3,
)

// Le planeur descend selon son axe, incliné de α₀ sous l'horizontale (que le
// cahier dessine inclinée de 2°).
#let planeur = canvas(length: 0.8cm, {
    import cetz.draw: *
    let α = 22deg
    let rouge = rgb("#d81e05")
    let force = (mark: (end: "stealth", fill: rouge, scale: 0.6), stroke: 0.8pt + rouge)
    line((-2.4, 0), (2.4, 0), stroke: (dash: "dashed", thickness: 0.5pt))
    line((0, 0), (90deg - α, 1.15), ..force)
    line((0, 0), (0, -1.15), ..force)
    line((180deg - α, 1.5), (180deg - α, 2.45), ..force)
    silhouette(-α, hélice: false)
    content((90deg - α, 1.45), text(rouge, $va(F)_"p"$))
    content((0, -1.45), text(rouge, $va(P)$))
    content((-2.55, 1.12), text(rouge, $va(F)_"t"$))
    arc((1.05, 0), start: 0deg, stop: -α, radius: 1.05, mark: (end: "stealth", fill: black, scale: 0.4), stroke: 0.5pt)
    content((-α / 2, 1.38), $alpha_0$)
    line((-α, 1.75), (-α, 2.5), stroke: 1.4pt + blue, mark: (end: "stealth", fill: blue, scale: 0.7))
    content((2.2, -1.22), text(blue, $va(v)$))
})

// La polaire : trois arcs raccordés, à tangente verticale en B et horizontale
// en D. Entre B et D, un quart d'ellipse de centre (4, 2) et de demi-axes 2 et 3 ;
// C est le point où sa tangente passe par O.
#let arc-BD(t) = (4 - 2 * calc.cos(t), 2 + 3 * calc.sin(t))
#let tC = calc.acos(6 / calc.sqrt(160)) - calc.atan(1 / 3)
#let polaire(tangente: false) = canvas(length: 0.4cm, {
    import cetz.draw: *
    let content(où, nom) = cetz.draw.content(où, text(9pt, nom))
    let axe = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line((-0.8, 0), (6, 0), ..axe)
    line((0, -0.9), (0, 5.7), ..axe)
    content((5.9, -0.6), $C_"t"$)
    content((0.8, 5.4), $C_"p"$)
    content((-0.45, 0.5))[O]
    let bas(z) = (2 + 0.1529 * calc.pow(2 - z, 1.7095), z)
    line(
        ..range(1, 31).map(i => bas(-1 + i / 10)),
        ..range(0, 31).map(i => arc-BD(i * 3deg)),
        ..range(0, 21).map(i => (4 + i / 20, 5 - calc.pow(i / 20, 2))),
        stroke: 1.2pt,
    )
    // Les points, repérés par un trait perpendiculaire à la courbe.
    let (xC, yC) = arc-BD(tC)
    for (point, angle, ancre, nom) in (
        ((2.5, 0), 25deg, (0.65, 0.55), "A"),
        ((2, 2), 0deg, (0.75, 0), "B"),
        ((xC, yC), -32deg, (0.75, -0.45), "C"),
        ((4, 5), 90deg, (0.05, -0.75), "D"),
    ) {
        line((rel: (angle, 0.25), to: point), (rel: (angle + 180deg, 0.25), to: point), stroke: 0.8pt)
        content((rel: ancre, to: point), nom)
    }
    if tangente { line((0, 0), (xC * 1.4, yC * 1.4), stroke: 0.7pt + blue) }
})

On étudie un planeur, ou un avion en panne moteur. La norme de sa vitesse est notée $v$. On suppose qu'il n'y a pas de vent. On note $mu$ la masse volumique de l'air et $S$ la surface alaire du planeur. On admet que le pilote permet à son planeur d'avoir un mouvement rectiligne uniforme descendant faisant un angle $alpha_0$ par rapport à l'horizontale.

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Le planeur est soumis à trois forces :
        - Le poids $va(P)$, selon la verticale descendante, de norme $m g$.
        - La force de portance $va(F)_"p"$, perpendiculaire à la vitesse du planeur, de norme $F_"p" = 1/2 mu S C_"p" v^2$, où $C_"p"$ est le coefficient de portance.
        - La force de trainée $va(F)_"t"$, opposée à la vitesse du planeur, de norme $F_"t" = 1/2 mu S C_"t" v^2$, où $C_"t"$ est le coefficient de trainée.
    ],
    planeur,
)

#question(réponse: [$va(F)_"p" + va(F)_"t" + va(P) = va(0)$])[
    Quelle équation relie les différentes forces, lors du mouvement rectiligne uniforme descendant ?
][
    L'accélération est nulle, donc la loi de la quantité de mouvement donne $va(F)_"p" + va(F)_"t" + va(P) = va(0)$.
]

#set par(justify: false)
#grid(
    columns: (1fr, 1.15fr, 0.75fr),
    column-gutter: 1em,
    question(réponse: [$F_"t" = m g sin(alpha_0)$])[Projeter ces forces selon l'axe du mouvement. En déduire l'expression de $F_"t"$ en fonction de $m$, $g$ et $alpha_0$.][
        Dans le sens de $va(v)$ : $m g sin(alpha_0) - F_"t" = 0$, donc $F_"t" = m g sin(alpha_0)$.
    ],
    question(réponse: [$F_"p" = m g cos(alpha_0)$])[Projeter ces forces selon un axe perpendiculaire au mouvement. En déduire l'expression de $F_"p"$ en fonction de $m$, $g$ et $alpha_0$.][
        Dans le sens de $va(F)_"p"$ : $F_"p" - m g cos(alpha_0) = 0$, donc $F_"p" = m g cos(alpha_0)$.
    ],
    question(réponse: [$tan alpha_0 = C_"t"/C_"p"$])[En déduire une relation entre $tan alpha_0$ et le rapport $C_"t"/C_"p"$.][
        $tan alpha_0 = F_"t"/F_"p" = C_"t"/C_"p"$
    ],
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        En réalité, $C_"t"$ et $C_"p"$ dépendent de l'orientation de l'aile dans l'écoulement d'air, _via_ un angle, noté $i$ et appelé _incidence_. On donne ci-contre l'allure du graphe $C_"p" = f(C_"t")$, appelé _polaire Eiffel_. L'incidence varie lorsque l'on se déplace sur ce graphe. Les points A, B, C et D correspondent donc à des incidences différentes.

        #question(réponse: [Le point C])[
            En quel point de cette polaire doit-on se placer afin de planer le plus loin possible, c'est-à-dire d'avoir un angle $alpha_0$ le plus petit possible ?
        ][
            #grid(
                columns: (1fr, auto),
                column-gutter: 1em,
                [
                    Il faut minimiser $C_"t"/C_"p"$, donc maximiser la pente $C_"p"/C_"t"$ de la droite qui joint l'origine au point de la polaire. Cette pente est maximale quand la droite est tangente à la polaire : c'est le point C.
                ],
                polaire(tangente: true),
            )
        ]
    ],
    polaire(),
)
