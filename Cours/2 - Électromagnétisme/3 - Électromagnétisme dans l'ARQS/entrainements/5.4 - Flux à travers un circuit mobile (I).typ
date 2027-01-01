#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "5.4",
    titre: "Flux à travers un circuit mobile (I)",
    durée: 1,
)

// Le circuit de côté ℓ, dont le côté droit est en xc, et la zone de champ entre
// 0 et a. Le côté du haut est parcouru vers la droite : la normale est −ez.
// `complet: false` : seulement le circuit et la zone, pour le corrigé.
#let dessin(xc, complet: true, échelle: 0.8cm) = canvas(length: échelle, {
    import cetz.draw: *
    let (l, a) = (0.75, 2.1)
    let (bas, haut) = (0.75, 1.5)
    let flèche = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    let cote = (mark: (symbol: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    let gauche = if complet { -2.2 } else { calc.min(xc - l, 0) - 0.15 }
    rect((0, 0), (a, 2.1), fill: luma(85%), stroke: none)
    line((gauche, 0), (a + (if complet { 0.25 } else { 0.95 }), 0), ..flèche)
    line((0, 0), (0, 2.3), ..flèche)
    rect((xc - l, bas), (xc, haut), stroke: 1.1pt)
    line((xc - l, haut), (xc - 0.2, haut), stroke: none, mark: (end: ">", fill: black, scale: 0.8))
    line((xc, bas), (xc, 0), stroke: (dash: "dotted", thickness: 0.8pt))
    content((xc, 0), anchor: "north", padding: 0.12, $x_"c"$)
    if complet {
        content((a + 0.25, 0), anchor: "west", padding: 0.08, $x$)
        content((0, 2.3), anchor: "south", padding: 0.08, $y$)
        circle((0, 0), radius: 0.16, fill: white, stroke: 0.5pt)
        circle((0, 0), radius: 0.04, fill: black)
        content((-0.1, -0.12), anchor: "north-east", $z$)
        content((0.12, 0.12), anchor: "south-west")[O]
        circle((0.8, 1.05), radius: 0.2, stroke: 0.5pt)
        circle((0.8, 1.05), radius: 0.045, fill: black)
        content((1.05, 1.05), anchor: "west", $va(B)$)
        line((xc - l, haut + 0.25), (xc, haut + 0.25), ..cote)
        content((xc - l / 2, haut + 0.3), anchor: "south", $ell$)
        line((xc, 1.12), (xc + 0.6, 1.12), stroke: 1.1pt + blue, mark: (end: ">", fill: blue, scale: 0.8))
        content((xc + 0.65, 1.12), anchor: "west", text(blue, $va(v)$))
        line((0, -0.4), (a, -0.4), ..cote)
        content((a / 2, -0.45), anchor: "north", $a$)
    }
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère un circuit carré de côté $ell$ se déplaçant à la vitesse $va(v) = v ex$ et dont le côté droit est repéré par l'abscisse $x_"c"$. Un champ magnétique uniforme $va(B) = B ez$ règne dans la zone comprise entre $x = 0$ et $x = a > ell$. On oriente le circuit tel que $va(n) = -ez$.

        Exprimer le flux du champ magnétique $Phi = integral.double_S va(B) dot va(dd(S))$ en fonction de $B$, $x_"c"$, $ell$ et $a$ si :

        #set par(justify: false)
        #grid(
            columns: (0.8fr, 1fr, 1fr, 1.2fr),
            column-gutter: 0.8em,
            question(réponse: [$Phi = 0$])[$x_"c" < 0$][
                $Phi = 0$ : le circuit est hors de la zone.
            ],
            question(réponse: [$Phi = -B x_"c" ell$])[$0 < x_"c" < ell$][
                $Phi = -B x_"c" ell$
                #dessin(0.45, complet: false, échelle: 0.6cm)
            ],
            question(réponse: [$Phi = -B ell^2$])[$ell < x_"c" < a$][
                $Phi = -B ell^2$
                #dessin(1.6, complet: false, échelle: 0.6cm)
            ],
            question(réponse: [$Phi = -B (a - (x_"c" - ell)) ell$])[$a < x_"c" < a + ell$][
                $Phi = -B (a - (x_"c" - ell)) ell$
                #dessin(2.4, complet: false, échelle: 0.6cm)
            ],
        )
        En déduire la dérivée du flux par rapport au temps en fonction de $B$, $v$ et $ell$ si :
        #grid(
            columns: (0.8fr, 1fr, 1fr, 1.2fr),
            column-gutter: 0.8em,
            question(réponse: auto)[$x_"c" < 0$][$dv(Phi, t) = 0$],
            question(réponse: [$dv(Phi, t) = -B v ell$])[$0 < x_"c" < ell$][
                $dv(x_"c", t) = v$, donc $dv(Phi, t) = -B v ell$.
            ],
            question(réponse: auto)[$ell < x_"c" < a$][$dv(Phi, t) = 0$],
            question(réponse: auto)[$a < x_"c" < a + ell$][$dv(Phi, t) = B v ell$],
        )
    ],
    dessin(-1.45),
)
