#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.11",
    titre: "Écoulement laminaire dans une conduite",
    durée: 2,
)

// Coupe de la conduite par un plan qui contient son axe.
#let conduite = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (large, R, r, paroi) = (6, 0.9, 0.42, 0.3)
    let cote = (mark: (symbol: "stealth", fill: black, scale: 0.5), stroke: 0.5pt)
    for s in (1, -1) {
        rect((0, s * R), (large, s * (R + paroi)), fill: luma(88%), stroke: none)
        line((0, s * R), (large, s * R), stroke: 1pt)
    }
    line((0, 0), (large + 0.3, 0), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((large + 0.45, 0), anchor: "west", $z$)
    line((0.7, 0), (0.7, -R), ..cote)
    content((0.45, -R / 2), $R$)
    line((2.6, 0), (2.6, r), ..cote)
    content((2.38, r / 2 + 0.03), $r$)
    circle((2.6, r), radius: 0.045, fill: black)
    line((2.6, r), (3.4, r), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.8pt)
    content((3.5, r + 0.05), anchor: "west", $va(v) = v(r) ez$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie un écoulement visqueux et laminaire d'un fluide de viscosité dynamique $eta$ dans une conduite cylindrique de rayon $R$. La conduite est immobile et d'axe $(O z)$.
    ],
    conduite,
)

#question(réponse: [ⓑ])[
    Le champ des vitesses est supposé du type $va(v)(r) = v(r) ez$. Laquelle des propositions suivantes, concernant la vitesse au niveau de la paroi $v(r = R)$, est-elle correcte ?
    #choix(colonnes: 1)[Elle est égale à la vitesse au centre de l'écoulement $v(r = 0)$.][Elle est égale à la vitesse de la paroi, c'est-à-dire nulle : on a $v(r = R) = 0$.][Elle est de signe opposé à la vitesse au centre de l'écoulement : on a $v(r = R) < 0$ lorsque $v(r = 0) > 0$.][Elle n'est jamais nulle : on a $v(r = R) != 0$.]
][
    Réponse ⓑ. Le fluide est visqueux, donc il adhère à la paroi (condition d'adhérence). Comme celle-ci est immobile, $v(r = R) = 0$.
]

#question(réponse: [$S = 2 pi r_0 L$])[
    On considère désormais le système constitué par le fluide à l'intérieur d'un cylindre de rayon $r_0 < R$ et de longueur $L$. La force $F(r_0)$ exercée par le fluide extérieur (situé dans la région $r > r_0$) sur le système a pour expression :
    $ F(r_0) = eta S times (dv(v, r))_(r = r_0) $
    où $S$ est la surface de contact sur laquelle se répartissent les contraintes de viscosité. Exprimer $S$.
][
    C'est la surface latérale d'un cylindre de rayon $r_0$ et de longueur $L$ : $S = 2 pi r_0 L$.
]

#question(réponse: [$F(r_0) = -4 pi eta A L r_0^2$])[
    On admet que l'expression du champ des vitesses est $v(r) = A(R^2 - r^2)$. Déterminer l'expression de la force $F(r_0)$ en fonction de $A$, $r_0$, $L$ et $eta$.
][
    $(dv(v, r))_(r = r_0) = -2 A r_0$, donc $F(r_0) = eta times 2 pi r_0 L times (-2 A r_0) = -4 pi eta A L r_0^2$. Pour $A > 0$, le fluide extérieur, plus lent, freine le système.
]

#question(réponse: [$F_0 = 4 pi eta A L R^2$])[
    Donner l'expression de la force $F_0$ exercée sur la conduite par tout le fluide qui y est contenu.
][
    $F(R)$ est la force exercée par la conduite sur le fluide. D'après le principe des actions réciproques, $F_0 = -F(R) = 4 pi eta A L R^2$.
]
