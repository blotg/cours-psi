#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.6",
    titre: "Force de pression dans une vague",
    durée: 1,
)

// La surface libre h et le fond f, et la tranche comprise entre x et x + dx.
#let vague = canvas(length: 0.8cm, {
    import cetz.draw: *
    let h(x) = 3 + 0.17 * calc.sin(2.2 * x)
    let f(x) = 0.95 + 0.17 * calc.sin(2.2 * x + 1.2)
    let (large, x1, x2) = (6.2, 3.1, 3.85)
    let courbe(y, couleur) = line(
        ..range(0, 63).map(i => (large * i / 62, y(large * i / 62))),
        stroke: 1.2pt + couleur,
    )
    let axe = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line((-0.3, 0), (large + 0.3, 0), ..axe)
    line((0, -0.3), (0, 3.9), ..axe)
    content((large + 0.5, 0), $x$)
    content((0, 4.12), $z$)
    for (x, nom, ancre) in ((x1, $x$, "north"), (x2, $x + dd(x)$, "north-west")) {
        line((x, 0), (x, h(x)), stroke: (dash: "dotted", thickness: 0.7pt))
        content((if ancre == "north" { x } else { x - 0.3 }, -0.13), anchor: ancre, nom)
    }
    courbe(h, blue)
    courbe(f, red)
    content((large + 0.1, h(large)), anchor: "west", text(blue, $h(x, t)$))
    content((large + 0.1, f(large)), anchor: "west", text(red, $f(x)$))
    content((1.9, 3.75), $p_0 = #quan[1 bar]$)
    line((4.9, 4.1), (4.9, 3.4), ..axe)
    content((5.2, 3.75), $va(g)$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On souhaite exprimer la résultante des forces de pression dans une vague.

        On considère une vague modélisée par un écoulement unidimensionnel, le long de l'axe $(O x)$. La vitesse de l'eau, de masse volumique $mu$, est supposée de la forme $va(v) = v(x, t) ex$.

        La largeur de l'écoulement est supposée constante et égale à $L$. Le fond marin est situé à la cote $z_"fond" = f(x)$ et la surface libre de l'eau est située à la cote #box($z_(S_"libre") = h(x, t)$). L'air ambiant est à la pression standard $p_0$ et le champ de pesanteur est uniforme, de norme $g$.
    ],
    vague,
)

#question(réponse: [$p(x, z, t) = p_0 + mu g (h(x, t) - z)$])[
    On suppose que la pression dans le fluide est de type hydrostatique, c'est-à-dire que la pression $p("M")$ en un point M vaut $p_0 + mu g times Delta H$, où $Delta H$ est la hauteur de la colonne de fluide au-dessus du point M. Donner l'expression de la pression $p(x, z, t)$ en un point de l'eau, en fonction de $mu$, $g$, $h(x, t)$ et $z$.
][
    // Cahier : « h(x, z, t) − z » ; h ne dépend pas de z.
    La hauteur de la colonne de fluide vaut $Delta H = h(x, t) - z$, donc $p(x, z, t) = p_0 + mu g (h(x, t) - z)$.
]

#question(réponse: [$dd(V) = (h(x, t) - f(x)) L dd(x)$])[
    On considère désormais une tranche de fluide située entre $x$ et $x + dd(x)$. Donner l'expression du volume élémentaire $dd(V)$ de ce système, en fonction de $L$, $dd(x)$, $h(x, t)$ et $f(x)$.
][
    La section verticale de la tranche a pour aire $(h(x, t) - f(x)) L$, donc $dd(V) = (h(x, t) - f(x)) L dd(x)$.
]

#question(réponse: [$dd(F_x) = -mu g pdv(h, x) (h(x, t) - f(x)) L dd(x)$])[
    On rappelle que l'expression de la résultante des forces de pression $va(dd(F))$ agissant sur un volume élémentaire est #box($va(dd(F)) = -grad p times dd(V)$). En déduire l'expression de la résultante des forces de pression $dd(F_x)$ selon $(O x)$, qui s'exerce sur une tranche d'épaisseur $dd(x)$.
][
    $ dd(F_x) = -pdv(p, x) dd(V) = -mu g pdv(h, x) (h(x, t) - f(x)) L dd(x) $
    $pdv(p, x)$ ne dépend pas de $z$ : on peut donc prendre toute la tranche comme volume élémentaire.
]
