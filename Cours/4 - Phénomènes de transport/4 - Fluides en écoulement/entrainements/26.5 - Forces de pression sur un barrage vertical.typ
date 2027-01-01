#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.5",
    titre: "Forces de pression sur un barrage vertical",
    durée: 1,
)

// Vue de dessus : l'air à gauche (x < 0), l'eau à droite.
#let barrage = canvas(length: 0.8cm, {
    import cetz.draw: *
    let L = 2.6
    let flèche = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.8pt)
    rect((0.4, 0), (2.4, L), fill: rgb("#e3e3ff"), stroke: none)
    rect((0, 0), (0.4, L), fill: black)
    content((-0.8, L - 0.35))[air]
    content((1.4, L - 0.35))[eau]
    content((0.2, L + 0.75))[barrage]
    line((0.2, L + 0.5), (0.2, L + 0.08), ..flèche)
    line((2.75, 0), (2.75, L), mark: (symbol: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((2.85, L / 2), anchor: "west", $L$)
    // La base, ez vers le lecteur.
    let O = (-1.9, 0.25)
    line(O, (rel: (0.85, 0), to: O), ..flèche)
    line(O, (rel: (0, 0.85), to: O), ..flèche)
    circle(O, radius: 0.14, fill: white, stroke: 0.7pt)
    circle(O, radius: 0.045, fill: black)
    content((rel: (0.85, -0.3), to: O), ex)
    content((rel: (0, 1.1), to: O), ey)
    content((rel: (-0.4, 0), to: O), ez)
    content((0.5, -0.55))[_Vue de dessus_]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère un barrage assimilé à un mur vertical de hauteur $h$ et de largeur $L$ muni d'un repère orthonormé direct. Il est en contact à gauche avec de l'air à la pression uniforme #box($p_0 = #quan[1 bar]$), à droite avec de l'eau au repos de masse volumique $mu$.

        La pression dans l'eau est donnée en fonction de l'altitude $z$ par la relation $p(z) = p_0 - mu g z$. Dans ce cas, l'origine de l'axe ascendant $(O z)$ est prise à l'interface eau/air. Le barrage est défini sur l'intervalle $z in [-h, 0]$.

        La force de pression qu'un fluide exerce sur la surface $S$ du barrage s'écrit :
        $ va(F)_"p" = F_"p" va(u) = (integral.double_S p("M") dd(S)) va(u) = (integral.double_S p(y, z) dd(y) dd(z)) va(u) $
        où $va(u)$ est un vecteur unitaire, perpendiculaire à la surface du barrage, orienté du fluide vers le barrage.

        #question(réponse: [$va(F_1) = p_0 h L ex$])[
            Exprimer la résultante des forces de pression $va(F_1)$ de l'air sur le barrage.
        ][
            Pour l'air, $va(u) = ex$ et la pression est uniforme : $va(F_1) = p_0 S ex = p_0 h L ex$.
        ]
    ],
    barrage,
)

#question(réponse: [$va(F_2) = -(p_0 + (mu g h)/2) h L ex$])[
    Exprimer la résultante des forces de pression $va(F_2)$ de l'eau sur le barrage.
][
    Pour l'eau, $va(u) = -ex$ et
    $ F_2 = integral_0^L dd(y) integral_(-h)^0 (p_0 - mu g z) dd(z) = L [p_0 z - mu g z^2/2]_(-h)^0 = (p_0 + (mu g h)/2) h L $
    donc $va(F_2) = -(p_0 + (mu g h)/2) h L ex$.
]

#question(réponse: [$va(F) = -(mu g h^2)/2 L ex$])[
    En déduire la résultante de force de pression $va(F)$ agissant sur le barrage.
][
    $ va(F) = va(F_1) + va(F_2) = -(mu g h^2)/2 L ex $
    Elle est dirigée de l'eau vers l'air.
]
