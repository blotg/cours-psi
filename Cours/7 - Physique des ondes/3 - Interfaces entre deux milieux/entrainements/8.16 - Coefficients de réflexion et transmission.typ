#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "8.16",
    titre: "Coefficients de réflexion et transmission",
    durée: 1,
)

// Les trois champs à un instant donné ; l'interface est en x = 0.
#let graphe = canvas(length: 1cm, {
    import cetz.draw: *
    let (ux, uy) = (0.62, 0.4)
    let (X, Y) = (x => x * ux, y => y * uy)
    let grille = 0.4pt + luma(75%)
    let axe = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    let (bas, haut) = (Y(-4.5), Y(4.5))
    for x in range(-5, 6) {
        line((X(x), bas), (X(x), haut), stroke: grille)
        content((X(x), bas - 0.22), text(8pt)[$#x$])
    }
    for y in range(-4, 5) {
        line((X(-5), Y(y)), (X(5), Y(y)), stroke: grille)
        content((X(-5) - 0.1, Y(y)), anchor: "east", text(8pt)[$#y$])
    }
    line((X(-5), bas), (X(5) + 0.35, bas), ..axe)
    line((X(-5), bas), (X(-5), haut + 0.35), ..axe)
    line((0, bas), (0, haut), stroke: 1pt)
    content((X(0), bas - 0.6), text(9pt)[$x$ (#unit("m"))])
    content((X(-5) - 0.7, 0), angle: 90deg, text(9pt)[champs électriques (#unit("V/m"))])
    content((X(-2.5), haut + 0.2), text(9pt)[vide])
    content((X(2.5), haut + 0.2), text(9pt)[plasma])
    let courbe(f, de, à, trait) = line(
        ..range(101).map(i => {
            let x = de + (à - de) * i / 100
            (X(x), Y(f(x)))
        }),
        stroke: trait,
    )
    let traits = (
        (thickness: 1pt, paint: blue),
        (thickness: 1pt, paint: red, dash: "dashed"),
        (thickness: 1.2pt, paint: green.darken(25%), dash: "densely-dotted"),
    )
    courbe(x => 3 * calc.cos(calc.pi * x), -5, 0, traits.at(0))
    courbe(x => calc.cos(calc.pi * x), -5, 0, traits.at(1))
    courbe(x => 4 * calc.cos(calc.pi * x / 2), 0, 5, traits.at(2))
    // La légende, sous le graphe.
    for (i, nom) in ($E_i$, $E_r$, $E_t$).enumerate() {
        let x = X(-3.4) + i * 1.6
        line((x, bas - 1), (x + 0.7, bas - 1), stroke: traits.at(i))
        content((x + 0.8, bas - 1), anchor: "west", text(9pt, nom))
    }
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un dioptre en $x = 0$ sépare du vide d'indice $n_1 = 1$ pour $x < 0$ d'un plasma d'indice réel $n_2$ pour $x > 0$. On rappelle les coefficients de réflexion et de transmission en amplitude $(r, t)$ :
        $ r = (E_r (x = 0))/(E_i (x = 0)) = (n_1 - n_2)/(n_1 + n_2) quad "et" quad t = (E_t (x = 0))/(E_i (x = 0)) = (2 n_1)/(n_1 + n_2) $
        et en puissance $(R, T)$ : $R = |r|^2$ et $T = |t|^2 n_2/n_1$.

        #question(réponse: [$lambda_1 = #quan[2 m]$ et $lambda_2 = #quan[4 m]$])[
            Donner la longueur d'onde dans chaque domaine.
        ][
            On lit $lambda_1 = #quan[2 m]$ dans le vide et $lambda_2 = #quan[4 m]$ dans le plasma.
        ]

        #question(réponse: [$r = 1/3$ et $t = 4/3$])[
            À l'aide du graphique, évaluer $r$ et $t$.
        ][
            On lit les champs en $x = 0$ : $r = E_r/E_i = 1/3$ et $t = E_t/E_i = 4/3$.
        ]

        #question(réponse: [$n_2 = 1/2$])[
            En déduire l'indice $n_2$ du plasma.
        ][
            $r = (1 - n_2)/(1 + n_2) = 1/3$, donc $3 - 3 n_2 = 1 + n_2$ et $n_2 = 1/2$. On retrouve cette valeur avec $t = 2/(1 + n_2) = 4/3$, ou avec les longueurs d'onde : $n_2/n_1 = lambda_1/lambda_2 = 1/2$.
        ]

        #question(réponse: [$R = 1/9$ et $T = 8/9$])[
            Calculer les coefficients $R$ et $T$.
        ][
            $R = |r|^2 = 1/9$ et $T = |t|^2 n_2/n_1 = 16/9 times 1/2 = 8/9$. On vérifie que $R + T = 1$.
        ]
    ],
    graphe,
)
