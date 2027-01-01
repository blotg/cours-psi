#import "@local/prepa:0.1.1": *
#import "schémas.typ": accolade, contour, rouge, vert

#show: entrainement.with(
    numéro: "27.9",
    titre: "Puissance d'une installation",
    durée: 4,
)

#let hydrolienne = canvas(length: 0.75cm, {
    import cetz.draw: *
    // Le tube de courant s'évase de la demi-hauteur a à la demi-hauteur b,
    // entre x1 et x2. `retrait` : le contour du système, juste à l'intérieur.
    let (a, b, x1, x2) = (0.7, 1.9, 2, 5.6)
    let bord(signe, retrait: 0) = range(0, 21).map(i => {
        let u = i / 20
        (x1 + u * (x2 - x1), signe * (a + (b - a) * (1 - calc.cos(u * 180deg)) / 2 - retrait))
    })
    for s in (1, -1) {
        line((0, s * a), ..bord(s), (7.6, s * b), stroke: 1pt)
    }
    // L'hélice, vue par la tranche.
    for s in (1, -1) {
        merge-path(close: true, fill: luma(70%), stroke: 0.6pt, {
            bezier((3.8, 0), (3.8, s * 1.12), (3.6, s * 0.55), (3.4, s * 1.12))
            bezier((3.8, s * 1.12), (3.8, 0), (4.2, s * 1.12), (4, s * 0.55))
        })
    }
    line((0, 0), (8, 0), mark: (end: "stealth", fill: black, scale: 0.6), stroke: (thickness: 0.6pt, dash: "dashed"))
    content((7.95, -0.28), $x$)
    let r = 0.16
    line(..bord(1, retrait: r), ..bord(-1, retrait: r).rev(), close: true, ..contour(rouge))
    rect((0.55, -a + r), (x1 - 0.14, a - r), ..contour(vert))
    rect((x2 + 0.14, -b + r), (x2 + 0.95, b - r), ..contour(vert))
    content((1.2, 0.27), text(vert)[(1)])
    content((4.8, 0.45), text(rouge)[(S)])
    content((x2 + 0.55, 0.27), text(vert)[(2)])
    accolade((x1, b + 0.2), (x2 + 0.95, b + 0.2))[$("S"^*)$ à $t + dd(t)$]
    accolade((0.55, -b - 0.2), (x2, -b - 0.2), dessous: true)[$("S"^*)$ à $t$]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Une hélice d'hydrolienne est placée dans un écoulement d'eau unidimensionnel à symétrie cylindrique. On note $("S"^*)$ le système fermé représenté sur le schéma. Dans la suite, $P_1$, $P_2$, $S_1$ et $S_2$ représentent les pressions et sections des systèmes (1) et (2). On a, de plus, $P_1 = P_2$.

        #question(réponse: [ⓒ])[
            La pression autour du tube de courant est supposée uniforme. Que vaut la résultante des forces pressantes qui s'exercent sur $("S"^*)$ ?
            #choix[$va(F) = (P_1 S_1 - P_2 S_2) ex$][$va(F) = (P_2 S_2 - P_1 S_1) ex$][$va(F) = va(0)$]
        ][
            // Cahier : « La force volumique s'écrit -grad P. La pression étant
            // uniforme, la résultante est nulle. » Or la pression n'est pas
            // uniforme dans le fluide (elle chute à la traversée de l'hélice) :
            // elle ne l'est que sur la surface de (S*).
            Réponse ⓒ. La pression est la même en tout point de la surface fermée qui délimite $("S"^*)$ : la résultante des forces pressantes est nulle.
        ]
    ],
    hydrolienne,
)

// Cahier : « Les forces pressantes étant nulles, elles ne travaillent pas. »
// Une résultante nulle ne suffit pas : (S*) se déforme, v₁ ≠ v₂. Et la question ne
// demandait pas l'expression la plus simple, alors que ⓐ et ⓑ sont nulles aussi.
#question(réponse: [ⓒ])[
    Quelle puissance développent ces forces ? Donner l'expression la plus simple.
    #choix[$cal(P)(va(F_P)) = P_1 S_1 v_1 - P_2 S_2 v_2$][$cal(P)(va(F_P)) = P_2 S_2 v_2 - P_1 S_1 v_1$][$cal(P)(va(F_P)) = 0$]
][
    Réponse ⓒ. Les forces pressantes latérales sont orthogonales à la vitesse, donc seules celles exercées en amont et en aval travaillent : leur puissance est $P_1 S_1 v_1 - P_2 S_2 v_2$ (expression ⓐ). Elle est nulle, car $P_1 = P_2$ et $S_1 v_1 = S_2 v_2$ (l'écoulement est incompressible).
]

#question(réponse: [$-cal(P)$])[
    On note $cal(P)$ la puissance reçue par l'hélice. Quelle puissance est reçue par $("S"^*)$ ?
][
    L'énergie reçue par l'hélice est cédée par l'eau : $("S"^*)$ reçoit la puissance $-cal(P)$.
]

// Cahier : l'énergie cinétique « qui sort de (S*) », puis « qui entre dans
// (S*) » ; or (S*) est un système fermé, c'est (S) que l'eau traverse.
#question(réponse: [$1/2 D_m v_2^2 dd(t)$])[
    On note $D_m$ le débit massique, l'écoulement étant stationnaire. Exprimer l'énergie cinétique qui sort de (S) pendant une durée élémentaire $dd(t)$.
][
    La masse élémentaire $D_m dd(t)$ sort en aval à la vitesse $v_2$ pendant la durée $dd(t)$ : elle emporte l'énergie cinétique $1/2 D_m v_2^2 dd(t)$.
]

#question(réponse: [$1/2 D_m v_1^2 dd(t)$])[
    Exprimer l'énergie cinétique qui entre dans (S) pendant une durée élémentaire $dd(t)$.
][
    La masse élémentaire $D_m dd(t)$ entre en amont à la vitesse $v_1$ pendant la durée $dd(t)$ : elle apporte l'énergie cinétique $1/2 D_m v_1^2 dd(t)$.
]

#question(réponse: [$cal(P) = 1/2 D_m (v_1^2 - v_2^2)$])[
    Par application du théorème de la puissance cinétique $dv(E_c^*, t) = sum cal(P)_"ext"$ à $("S"^*)$, exprimer $cal(P)$ si l'écoulement est horizontal. _On rappelle que les actions intérieures ne travaillent pas lorsqu'on suppose l'écoulement parfait et incompressible._
][
    En régime stationnaire, l'énergie cinétique de (S) ne varie pas, donc $dv(E_c^*, t) = 1/2 D_m (v_2^2 - v_1^2)$. Le poids et les forces pressantes ne travaillent pas : le théorème de la puissance cinétique donne $1/2 D_m (v_2^2 - v_1^2) = -cal(P)$. Donc
    $ cal(P) = 1/2 D_m (v_1^2 - v_2^2) $
]

#question(réponse: [$cal(P) approx #quan[100 W]$])[
    On suppose $v_2 << v_1$ et on donne $v_1 = #quan[1.00 m/s]$ et $D_m = #quan[200 kg/s]$. Calculer $cal(P)$.
][
    $cal(P) approx 1/2 D_m v_1^2 = 1/2 times 200 times #num("1.00")^2 = #quan[100 W]$
]
