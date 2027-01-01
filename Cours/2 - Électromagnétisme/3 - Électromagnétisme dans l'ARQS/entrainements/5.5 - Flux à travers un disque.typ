#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "5.5",
    titre: "Flux à travers un disque",
    durée: 1,
)

// Le champ règne dans le cylindre de rayon a ; le disque a pour rayon R.
#let cylindre = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, R, k, h) = (1.35, 1.8, 0.26, 1.7)
    let gris = luma(78%)
    circle((0, 0), radius: (a, a * k), fill: gris, stroke: none)
    rect((-a, 0), (a, h), fill: gris, stroke: none)
    circle((0, h), radius: (a, a * k), fill: gris, stroke: 0.5pt)
    circle((0, 0), radius: (a, a * k), stroke: 0.5pt)
    circle((0, 0), radius: (R, R * k), stroke: 1.4pt)
    let axe = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    line((0, 0), (0, 2.6), ..axe)
    line((0, 0), (1.95, -0.3), ..axe)
    line((0, 0), (-1.35, -0.62), ..axe)
    content((0, 2.6), anchor: "south", padding: 0.08, $z$)
    content((1.95, -0.3), anchor: "north", padding: 0.08, $y$)
    content((-1.35, -0.62), anchor: "north", padding: 0.08, $x$)
    line((0, 0), (a, 0), stroke: (dash: "dashed", thickness: 0.6pt))
    content((0.7, 0.18), $a$)
    let t = 225deg
    line((0, 0), (R * calc.cos(t), R * k * calc.sin(t)), stroke: (dash: "dashed", thickness: 1.2pt))
    content((-0.75, 0.05), $R$)
    content((-0.68, 0.95), $va(B)(t)$)
    content((1.45, 0.95), anchor: "west", $va(B) = va(0)$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère le système de coordonnées cylindriques $(r, theta, z)$ de base $(er, etheta, ez)$. Soit un champ magnétique uniforme
        $ va(B) = B_"m" cos(omega t) ez "si" r < a quad "et" quad va(B) = va(0) "si" r > a $
        Déterminer le flux $Phi$ du champ magnétique à travers un disque de rayon $R$ d'axe $z$ et de vecteur normal $ez$ si :
        #grid(
            columns: (1fr, 1fr),
            column-gutter: 1em,
            question(réponse: [$Phi = B_"m" cos(omega t) times pi R^2$])[$R < a$][
                Le champ est uniforme sur tout le disque : $Phi = B_"m" cos(omega t) times pi R^2$.
            ],
            question(réponse: [$Phi = B_"m" cos(omega t) times pi a^2$])[$R > a$][
                Le champ est nul pour $r > a$ : $Phi = B_"m" cos(omega t) times pi a^2$.
            ],
        )
    ],
    cylindre,
)

On considère maintenant un champ magnétique $va(B') = B_0 (1 - r/a) ez$ si $r < a$ et $va(B') = va(0)$ si $r > a$. On désire exprimer son flux $Phi'$ aussi à travers le disque de rayon $R$ d'axe $z$ et de vecteur normal $ez$.

#question(réponse: auto)[
    Quelle sera l'expression de l'élément de surface $dd(S)$ du disque à considérer pour calculer le flux de $va(B')$ ?
][
    $dd(S) = r dd(theta) dd(r)$
]

Déterminer $Phi'$ si :
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$Phi' = 2 pi B_0 (R^2/2 - R^3/(3 a))$])[$R < a$][
        $
            Phi' & = integral_(r=0)^R integral_(theta=0)^(2 pi) B_0 (1 - r/a) r dd(theta) dd(r) \
                 & = 2 pi B_0 integral_0^R (r - r^2/a) dd(r) \
                 & = 2 pi B_0 (R^2/2 - R^3/(3 a))
        $
    ],
    question(réponse: [$Phi' = (pi a^2 B_0)/3$])[$R > a$][
        On s'arrête à $r = a$, puisque le champ est nul au-delà :
        $
            Phi' & = 2 pi B_0 integral_0^a (r - r^2/a) dd(r) \
                 & = 2 pi B_0 (a^2/2 - a^2/3) \
                 & = (pi a^2 B_0)/3
        $
    ],
)
