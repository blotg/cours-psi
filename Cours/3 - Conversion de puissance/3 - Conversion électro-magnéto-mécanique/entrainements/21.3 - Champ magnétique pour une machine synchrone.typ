#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "21.3",
    titre: "Champ magnétique pour une machine synchrone",
    durée: 3,
)

#let p(θ, r) = (r * calc.cos(θ), r * calc.sin(θ))

#let schéma = canvas(length: 0.95cm, {
    import cetz.draw: *
    machine
    // Les axes, en trait mixte.
    let mixte = (dash: "dash-dotted", thickness: 0.5pt)
    line((-2.6, 0), (2.7, 0), stroke: mixte, mark: pointe)
    line((0, -2.6), (0, 2.7), stroke: mixte, mark: pointe)
    content((2.65, 0.25), $x$)
    content((0.25, 2.65), $y$)
    courant((0, 0))
    content((-0.28, -0.25))[O]
    content((0.25, -0.22), $z$)
    // La spire et son courant.
    courant((0, rayon-fil))
    courant((0, -rayon-fil), sortant: false)
    content((0.28, rayon-fil), $I$)
    // Une ligne de champ, qui tourne autour du courant du haut.
    let tirets = (dash: "dashed", thickness: 0.6pt)
    let (d, g) = (44deg, 136deg)
    bezier(p(g, rayon-rotor), p(d, rayon-rotor), p(g, 0.85), p(d, 0.85), stroke: tirets)
    line(p(d, rayon-rotor), p(d, rayon-intérieur), stroke: tirets)
    line(p(g, rayon-rotor), p(g, rayon-intérieur), stroke: tirets)
    hobby(p(d, rayon-intérieur), p(56deg, 1.72), p(90deg, 1.9), p(124deg, 1.72), p(g, rayon-intérieur), stroke: tirets)
    for (a, b) in (
        ((-0.1, 0.655), (0.1, 0.655)),
        (p(d, rayon-rotor - 0.1), p(d, rayon-intérieur + 0.05)),
        ((0.1, 1.9), (-0.12, 1.9)),
        (p(g, rayon-intérieur + 0.1), p(g, rayon-rotor - 0.05)),
    ) { line(a, b, mark: pointe, stroke: none) }
    // L'épaisseur de l'entrefer.
    let a = 14deg
    line(p(a, rayon-rotor), p(a, rayon-rotor - 0.35), mark: (start: "stealth", fill: black, scale: 0.4), stroke: 0.5pt)
    line(p(a, rayon-intérieur), p(a, rayon-intérieur + 0.35), mark: (start: "stealth", fill: black, scale: 0.4), stroke: 0.5pt)
    content(p(a + 7deg, rayon-intérieur + 0.28), $e$)
})

// Le champ en trois points symétriques, pour le corrigé.
#let symétries = canvas(length: 0.6cm, {
    import cetz.draw: *
    machine
    let r = (rayon-rotor + rayon-intérieur) / 2
    for θ in (30deg, -30deg) { line(p(θ, r - 0.3), p(θ, r + 0.45), mark: pointe, stroke: 0.8pt) }
    line(p(150deg, r + 0.45), p(150deg, r - 0.3), mark: pointe, stroke: 0.8pt)
    content(p(27deg, 2.3), anchor: "west", $va(B)(r, theta)$)
    content(p(-27deg, 2.3), anchor: "west", $va(B)(r, -theta)$)
    content(p(153deg, 2.3), anchor: "east", $va(B)(r, pi - theta)$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On cherche à déterminer le champ magnétique $va(B) = B er$, supposé radial, dans l'entrefer d'une machine synchrone. Le matériau ferromagnétique est doux, hors saturation et a une perméabilité magnétique infinie. La distribution de courant est supposée invariante par translation selon $ez$.

        On rappelle que les plans de symétrie (respectivement d'antisymétrie) de la distribution de courant sont des plans d'antisymétrie (respectivement de symétrie) du champ magnétique.

        #question(réponse: [Plan de symétrie])[
            Le plan $(O x z)$ est-il un plan de symétrie ou d'antisymétrie pour $va(B)$ ?
        ][
            Le plan $(O x z)$ est un plan d'antisymétrie de la distribution de courant. C'est donc un plan de symétrie du champ $va(B)$.
        ]

        #question(réponse: [Plan d'antisymétrie])[
            Le plan $(O y z)$ est-il un plan de symétrie ou d'antisymétrie pour $va(B)$ ?
        ][
            Le plan $(O y z)$ est un plan de symétrie de la distribution de courant. C'est donc un plan d'antisymétrie du champ $va(B)$.
        ]

        #question(réponse: [$B(r, -theta) = B(r, theta)$])[
            Exprimer $B(r, -theta)$ en fonction de $B(r, theta)$.
        ][
            #symétries

            $(O x z)$ est un plan de symétrie de $va(B)$, donc $B(r, -theta) = B(r, theta)$.
        ]

        #question(réponse: [$B(r, pi - theta) = -B(r, theta)$])[
            Exprimer $B(r, pi - theta)$ en fonction de $B(r, theta)$.
        ][
            $(O y z)$ est un plan d'antisymétrie de $va(B)$, donc $B(r, pi - theta) = -B(r, theta)$.
        ]

        #question(réponse: [$H_"ferro" = 0$])[
            Que vaut $H$ dans le matériau ferromagnétique ?
        ][
            $H_"ferro" = B_"ferro"/mu = 0$ car $B_"ferro"$ est fini et $mu$ infini.
        ]
    ],
    schéma,
)

#question(réponse: [$H_"entrefer" (theta) = I/(2 e)$])[
    Appliquer le théorème d'Ampère sur la ligne de champ représentée et déterminer $H$ dans l'entrefer pour $theta in [-pi/2, pi/2]$.
][
    // Cahier : H_entrefer(π − θ) = B_entrefer(π − θ)/µ ; dans l'air, c'est µ₀.
    On note $l_"stator"$ et $l_"rotor"$ les longueurs de cette ligne de champ dans le stator et dans le rotor. Elle sort du rotor en $theta$ et y rentre en $pi - theta$ :
    $ H_"ferro" l_"stator" - H_"entrefer" (pi - theta) e + H_"ferro" l_"rotor" + H_"entrefer" (theta) e = I $
    Or $H_"ferro" = 0$ et, d'après la question d), $H_"entrefer" (pi - theta) = B(pi - theta)/mu_0 = -B(theta)/mu_0 = -H_"entrefer" (theta)$. Ainsi, $H_"entrefer" (theta) = I/(2 e)$.
]

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$B = (mu_0 I)/(2 e)$])[Exprimer $B$ dans l'entrefer pour $theta in [-pi/2, pi/2]$.][
        L'entrefer est constitué d'air, donc
        $ B = mu_0 H = (mu_0 I)/(2 e) $
    ],
    question(réponse: [$B(theta) = -(mu_0 I)/(2 e)$])[Exprimer $B$ dans l'entrefer pour $theta in [pi/2, (3 pi)/2]$.][
        Dans ce cas, $pi - theta in [-pi/2, pi/2]$, donc, d'après d) et g),
        $ B(theta) = -B(pi - theta) = -(mu_0 I)/(2 e) $
    ],
)
