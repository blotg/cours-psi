#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.1",
    titre: "Flux de particules à travers une surface élémentaire",
    durée: 1,
)

#let schéma-surface = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (0.4, 0.8)
    let (dx, dy) = (1.7, 0.85)
    // Les deux points de chaque ellipse où la tangente est parallèle à v :
    // c'est de là que partent les génératrices du cylindre oblique.
    let t = calc.atan(-b * dx / (a * dy))
    let bord(t, décalage: (0, 0)) = (a * calc.cos(t) + décalage.at(0), b * calc.sin(t) + décalage.at(1))
    let (bas, haut) = (t, t + 180deg)
    let rose = rgb("#fbcaca")
    circle((0, 0), radius: (a, b), fill: rose, stroke: none)
    line(
        bord(bas), bord(bas, décalage: (dx, dy)), bord(haut, décalage: (dx, dy)), bord(haut),
        close: true, fill: rose, stroke: none,
    )
    circle((dx, dy), radius: (a, b), fill: rgb("#f8aeae"), stroke: 0.6pt)
    for u in (bas, haut) { line(bord(u), bord(u, décalage: (dx, dy)), stroke: 0.6pt) }
    arc(bord(haut), start: haut, stop: haut + 180deg, radius: (a, b), stroke: 0.6pt)
    arc(bord(bas), start: bas, stop: bas + 180deg, radius: (a, b), stroke: (dash: "dashed", thickness: 0.5pt))
    // Vitesses des particules, et le déplacement v dt.
    let flèche(couleur) = (mark: (end: "stealth", fill: couleur, scale: 0.6), stroke: 0.8pt + couleur)
    for (x, y) in ((-0.15, 0), (0.4, 0.75), (0.15, -0.5), (1.05, 0.2), (dx, dy)) {
        line((x, y), (rel: (0.8, 0.4)), ..flèche(blue))
    }
    line((0, 1.05), (rel: (dx, dy)), ..flèche(black))
    content((0.75, 1.75), $va(v) dd(t)$)
    // L'élément de surface et l'angle.
    line((dx, dy), (rel: (1.15, 0)), ..flèche(black))
    content((dx + 1.15, dy - 0.32), $va(dd(S))$)
    arc((dx + 0.65, dy), start: 0deg, stop: 26.6deg, radius: 0.65, stroke: 0.5pt)
    content((dx + 0.95, dy + 0.21), text(9pt, $theta$))
    circle((dx, dy), radius: 0.04, fill: black)
    content((dx - 0.05, dy + 0.3))[M]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère des particules de vitesse $va(v)$ traversant un élément de surface $va(dd(S))$ faisant un angle $theta$ avec $va(v)$. Le nombre de particules par unité de volume est noté $n("M", t)$. On souhaite évaluer le nombre (algébrique) de particules traversant la surface $va(dd(S))$ orientée.

        #question(réponse: [$dd(tau) = va(v) dot va(dd(S)) dd(t)$])[
            Exprimer, en fonction de $va(dd(S))$, $va(v)$ et $dd(t)$, le volume élémentaire $dd(tau)$ où se situaient initialement les particules traversant la surface considérée entre $t$ et $t+dd(t)$.
        ][
            C'est un cylindre oblique de base $dd(S)$ et de hauteur $v dd(t) cos theta$, donc
            $ dd(tau) = dd(S) times v dd(t) times cos theta = va(v) dot va(dd(S)) dd(t) $
        ]

        #question(réponse: [$dd(N, 2) = n va(v) dot va(dd(S)) dd(t)$])[
            En déduire le nombre $dd(N, 2)$ de particules traversant la surface considérée entre $t$ et $t+dd(t)$, en fonction de $n$, $va(dd(S))$, $va(v)$ et $dd(t)$.
        ][
            $dd(N, 2) = n dd(tau) = n va(v) dot va(dd(S)) dd(t)$
        ]
    ],
    schéma-surface,
)

Le flux de particules à travers une surface orientée donnée est le nombre algébrique de particules traversant cette surface par unité de temps.

#question(réponse: [$dd(Phi) = n va(v) dot va(dd(S))$])[
    En déduire le flux élémentaire $dd(Phi)$ de particules à travers $va(dd(S))$.
][
    Par définition, $dd(N, 2) = dd(Phi) dd(t)$, donc $dd(Phi) = n va(v) dot va(dd(S))$.
]

Le vecteur densité de courant de particules $va(j)$ est défini par $dd(Phi) = va(j) dot va(dd(S))$.

#question(réponse: [$va(j)("M", t) = n("M", t) va(v)("M", t)$])[
    Déduire des questions précédentes l'expression de $va(j)$.
][
    Par identification, $va(j)("M", t) = n("M", t) va(v)("M", t)$.
]

#question(réponse: [#unit("/m^2/s")])[
    Quelle est l'unité de la norme de $va(j)$ ?
][
    $n$ se mesure en #unit("/m^3") et $v$ en #unit("m/s"), donc $j$ se mesure en #unit("/m^2/s").
]
