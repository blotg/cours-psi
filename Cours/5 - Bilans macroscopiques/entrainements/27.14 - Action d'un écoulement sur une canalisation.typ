#import "@local/prepa:0.1.1": *
#import "schémas.typ": accolade, contour, rouge, vert

#show: entrainement.with(
    numéro: "27.14",
    titre: "Action d'un écoulement sur une canalisation",
    durée: 4,
)

#let convergent = canvas(length: 0.8cm, {
    import cetz.draw: *
    // La canalisation se resserre : demi-hauteur y(x), de x = 0 à x = fin.
    let fin = 6.6
    let y(x) = 0.85 + 1.6 * calc.pow((fin - x) / fin, 2)
    let bord(x1, x2, signe, retrait: 0) = range(0, 13).map(i => {
        let x = x1 + (x2 - x1) * i / 12
        (x, signe * (y(x) - retrait))
    })
    for s in (1, -1) { line(..bord(0, fin, s), stroke: 1pt) }
    line((0, 0), (fin + 0.45, 0), mark: (end: "stealth", fill: black, scale: 0.6), stroke: (thickness: 0.8pt, dash: "dashed"))
    content((fin + 0.3, -0.28), $x$)
    let morceau(x1, x2, couleur) = line(
        ..bord(x1, x2, 1, retrait: 0.16), ..bord(x1, x2, -1, retrait: 0.16).rev(),
        close: true, ..contour(couleur),
    )
    let (a, b, c, d) = (0.4, 1.65, 4.95, 6.4)
    morceau(a, b - 0.05, vert)
    morceau(b + 0.05, c - 0.05, rouge)
    morceau(c + 0.05, d, vert)
    content((1, 0.4), text(vert)[(1)])
    content((3.3, 0.4), text(rouge)[(S)])
    content((5.7, 0.35), text(vert)[(2)])
    accolade((b, 1.95), (d, 1.95))[$("S"^*)$ à $t + dd(t)$]
    accolade((a, -2.45), (c, -2.45), dessous: true)[$("S"^*)$ à $t$]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie l'écoulement unidimensionnel, supposé parfait, stationnaire, incompressible et homogène, d'un fluide dans une canalisation à symétrie cylindrique. On note $("S"^*)$ le système fermé représenté sur le schéma.

        On notera $P_1$, $S_1$ et $v_1$ les pression, surface et vitesse en amont et $P_2$, $S_2$ et $v_2$ les pression, surface et vitesse en aval de l'écoulement.

        #question(réponse: [$P_1 S_1 ex$])[
            Exprimer la force pressante qui s'exerce sur $("S"^*)$ en amont.
        ][
            L'écoulement est unidimensionnel, donc la pression est uniforme sur toute section droite de la canalisation. En amont, la force pressante est motrice : $P_1 S_1 ex$.
        ]

        #question(réponse: [$-P_2 S_2 ex$])[
            Exprimer la force pressante qui s'exerce sur $("S"^*)$ en aval.
        ][
            De même, en aval, la force pressante est résistante : $-P_2 S_2 ex$.
        ]

        #question(réponse: [$-va(F)$])[
            On note $va(F)$ la force exercée par $("S"^*)$ sur la canalisation. Quelle force exerce la canalisation sur $("S"^*)$ ?
        ][
            $-va(F)$, d'après le principe des actions réciproques (troisième loi de Newton).
        ]
    ],
    convergent,
)

// Cahier : la quantité de mouvement « qui sort de (S*) », puis « qui entre
// dans (S*) » ; or (S*) est un système fermé, c'est (S) que le fluide traverse.
#question(réponse: [$D_m va(v_2) dd(t)$])[
    On note $D_m$ le débit massique entrant et sortant de la canalisation. Exprimer la quantité de mouvement qui sort de (S) pendant une durée élémentaire $dd(t)$.
][
    La masse élémentaire $D_m dd(t)$ sort en aval à la vitesse $va(v_2)$ pendant la durée $dd(t)$ : elle emporte la quantité de mouvement $D_m va(v_2) dd(t)$.
]

#question(réponse: [$D_m va(v_1) dd(t)$])[
    Exprimer la quantité de mouvement qui entre dans (S) pendant la même durée élémentaire $dd(t)$.
][
    La masse élémentaire $D_m dd(t)$ entre en amont à la vitesse $va(v_1)$ pendant la durée $dd(t)$ : elle apporte la quantité de mouvement $D_m va(v_1) dd(t)$.
]

#question(réponse: [$va(F) = (P_1 S_1 - P_2 S_2) ex$])[
    Par application du théorème de la quantité de mouvement $dv(va(p)^*, t) = sum va(F)_"ext"$ à $("S"^*)$, exprimer $va(F)$ si l'écoulement est lent et horizontal. _On ne prendra en compte dans cette question que les forces horizontales._
][
    // Cahier : « … = P₁S₁ - P₂S₂ - F puisque v₁ et v₂ peuvent être négligées » ;
    // cette approximation ne sert qu'à l'étape suivante.
    En régime stationnaire, la quantité de mouvement de (S) ne varie pas, donc $dv(va(p)^*, t) = D_m (va(v_2) - va(v_1))$. Le théorème de la quantité de mouvement donne
    $ D_m (va(v_2) - va(v_1)) = P_1 S_1 ex - P_2 S_2 ex - va(F) $
    L'écoulement est lent : on néglige le membre de gauche, et $va(F) = (P_1 S_1 - P_2 S_2) ex$.
]

#question(réponse: [$F = #quan[200 N]$])[
    La formule de Bernoulli assure que $P_1 = P_2 = P$. Calculer $F = norm(va(F))$ si $P = #quan[2 bar]$ et $S_2 = S_1 slash 2 = #quan[10 cm^2]$.
][
    $F = P (S_1 - S_2) = P S_2 = #num("2e5") times #num("10e-4") = #quan[200 N]$
]
