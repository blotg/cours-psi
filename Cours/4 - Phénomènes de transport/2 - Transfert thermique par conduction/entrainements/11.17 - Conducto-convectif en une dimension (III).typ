#import "@local/prepa:0.1.1": *
#import "schémas.typ": _bleu, _hachures, _rose, vitre

#show: entrainement.with(
    numéro: "11.17",
    titre: "Conducto-convectif en une dimension (III)",
    durée: 3,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère une vitre de section $S$ et de résistance thermique $R_"th"$ séparant l'extérieur de température $T_1$ et l'intérieur d'une maison (température $T_2$). Les échanges thermiques aux interfaces en $x = 0$ et $x = L$ sont régis par la relation de Newton. Si l'on prend en compte les effets conducto-convectifs aux deux interfaces, on obtient le système :
        $
            cases(
                phi = h_1 S (T_1 - T(0)),
                T(0) - T(L) = R_"th" phi,
                phi = h_2 S (T(L) - T_2)
            )
        $
    ],
    vitre,
)

// Le profil de température. T0 et TL sont les températures des faces de la
// vitre ; dans l'air, l'écart à T1 et T2 décroit exponentiellement.
#let profil(T0, TL) = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (l, e, h) = (1.9, 1, 2.6)
    let (T1, T2) = (0.4, 1.7)
    let δ = 0.14
    rect((-l, 0), (0, h), fill: _bleu, stroke: none)
    rect((e, 0), (e + l, h), fill: _rose, stroke: none)
    rect((0, 0), (e, h), fill: luma(90%), stroke: 0.5pt)
    _hachures((0, 0), (e, h))
    content((e / 2, 2.2), box(fill: luma(90%), inset: 1.5pt, $R_"th"$))
    line((-l - 0.2, 0), (e + l + 0.3, 0), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((e + l + 0.3, 0), anchor: "west", padding: 0.1, $x$)
    line((-l, -0.1), (-l, h + 0.3), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((-l, h + 0.2), anchor: "east", padding: 0.12, $T$)
    for (x, nom) in ((0, $0$), (e, $L$)) {
        line((x, 0.05), (x, -0.08), stroke: 0.6pt)
        content((x, -0.35), nom)
    }
    let pas = range(41).map(k => k * l / 40)
    line(
        ..pas.rev().map(d => (-d, T1 + (T0 - T1) * calc.exp(-d / δ))),
        ..pas.map(d => (e + d, T2 + (TL - T2) * calc.exp(-d / δ))),
        stroke: 1.2pt + red,
    )
    content((-l + 0.5, T1 + 0.35), $T_1$)
    content((e + l - 0.5, T2 + 0.35), $T_2$)
})

#question(réponse: [ⓑ])[
    Le profil de température est de la forme :
    #align(center, grid(
        columns: 4,
        column-gutter: (0.5em, 5em, 0.5em),
        align: horizon,
        [ⓐ], profil(0.4, 1.7),
        [ⓑ], profil(0.75, 1.45),
    ))
][
    Réponse ⓑ. Les transferts conducto-convectifs imposent un écart de température entre l'air et chaque face de la vitre : #box($T(0) eq.not T_1$) et $T(L) eq.not T_2$. Le premier graphique correspond au modèle qui les néglige.
]

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5em,
    grid.cell(breakable: false, question(réponse: [$T(0) = ((R_"th" h_1 S + h_1/h_2) T_1 + T_2)/(1 + h_1/h_2 + R_"th" h_1 S)$])[Quelle est l'expression de $T(0)$ ?][
        Le flux est le même aux deux interfaces : $h_1 S (T_1 - T(0)) = h_2 S (T(L) - T_2)$, donc $T(L) = T_2 + h_1/h_2 (T_1 - T(0))$. On injecte dans la deuxième équation, avec $phi = h_1 S (T_1 - T(0))$ :
        $ T(0) - T_2 - h_1/h_2 (T_1 - T(0)) = R_"th" h_1 S (T_1 - T(0)) $
        On isole $T(0)$ :
        $ T(0) = ((R_"th" h_1 S + h_1/h_2) T_1 + T_2)/(1 + h_1/h_2 + R_"th" h_1 S) $
    ]),
    grid.cell(breakable: false, question(réponse: [$T(L) = (T_1 + (R_"th" h_2 S + h_2/h_1) T_2)/(1 + h_2/h_1 + R_"th" h_2 S)$])[Quelle est l'expression de $T(L)$ ?][
        De même, $T(0) = T_1 - h_2/h_1 (T(L) - T_2)$. On injecte dans la deuxième équation, avec $phi = h_2 S (T(L) - T_2)$ :
        $ T_1 - h_2/h_1 (T(L) - T_2) - T(L) = R_"th" h_2 S (T(L) - T_2) $
        On isole $T(L)$ :
        $ T(L) = (T_1 + (R_"th" h_2 S + h_2/h_1) T_2)/(1 + h_2/h_1 + R_"th" h_2 S) $
    ]),
)
