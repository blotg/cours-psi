#import "@local/prepa:0.1.1": *
#import "schémas.typ": branche, cpl, graphe-iE, repère-E, réaction

#show: entrainement.with(
    numéro: "30.8",
    titre: "Détermination d'un courant de corrosion",
    durée: 1,
)

// Cahier : le point du couple H⁺/H₂ est placé à 0 V ; à pH = 4, il est à −0,24 V.
//
// 0,25 V par carreau. Les courants sont opposés à −1 V : ±4 carreaux.
#let diagramme(solution: false) = graphe-iE(
    E: (-2.5, 0.25),
    i: (-6, 6),
    échelle: (2.1, 0.24),
    pas: (0.25, 1),
    noms: ([$E$ (V)], $i$),
    courbes: (
        (branches: (branche(-2.4, (-0.85, 6), exposant: 3.98),), de: -2.4, à: -0.5, couleur: olive),
        (branches: (branche(-0.34, (-1.1, -6), exposant: 2.87),), de: -1.5, à: -0.24),
    ),
    dessin: P => {
        import cetz.draw: *
        for (e, nom) in ((-2, "-2"), (-1.5, "-1.5")) { repère-E(P(e, 0), num(nom)) }
        repère-E(P(-0.5, 0), num("-0.5"), côté: "north")
        // Dans la solution, le trait rouge passe en −1 V : l'étiquette s'écarte.
        repère-E(P(-1, 0), if solution [] else { num("-1") }, côté: "north")
        if solution { content((rel: (0.05, 0.1), to: P(-1, 0)), anchor: "south-west", text(8pt, num("-1"))) }
        content((rel: (0.08, -0.1), to: P(0, 0)), anchor: "north-west", text(8pt)[0])
        for e in (-2.4, -0.24) { circle(P(e, 0), radius: 0.06, fill: black) }
        if solution {
            line(P(0, 4), P(-1, 4), P(-1, -4), P(0, -4), stroke: 0.8pt + red)
            content((rel: (-0.08, 0.02), to: P(0, 4)), anchor: "south-east", text(9pt, red, $i_c$))
            content((rel: (-0.08, -0.02), to: P(0, -4)), anchor: "north-east", text(9pt, red, $-i_c$))
        } else {
            réaction(P(-0.895, 5), ce("Mg"), ce("Mg^2+"))
            réaction(P(-0.96, -3.3), ce("H2"), ce("H+"), sens: -1)
        }
    },
)

#let n = 1e5 * 1e-6 / (8.314 * 298)
#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Une lame de magnésium est plongée dans une solution aqueuse acidifiée, maintenue à $"pH" = 4$. Le magnésium (couple #cpl("Mg^2+", "Mg")) est alors corrodé par les ions #ce("H+") (couple #cpl("H+", "H2")).

        #question(réponse: auto)[Écrire l'équation de la réaction de corrosion.][
            #ce("Mg + 2 H+ = Mg^2+ + H2")
        ]

        // Cahier : « pour lequel il y a égalité des courants anodique et cathodique ».
        #question(réponse: [$E_c = #quan[-1 V]$])[Déterminer graphiquement le potentiel de corrosion, pour lequel les courants anodique et cathodique sont opposés.][
            On lit $E_c = #quan[-1 V]$ :
            #diagramme(solution: true)
        ]
    ],
    diagramme(),
)

#question(réponse: [$Q = 2 n cal(F)$])[
    En raisonnant sur la demi-équation électronique appropriée, exprimer la charge électrique échangée lorsqu'il y a production de $n$ moles de dihydrogène.
][
    La demi-équation est #ce("2 H+ + 2 e^- = H2") : il faut deux moles d'électrons par mole de dihydrogène, donc $Q = 2 n cal(F)$.
]

#question(réponse: [$Q = #qty(2 * n * 96500, "C", chiffres: 2)$])[
    À #quan[25 °C] et sous #quan[1.0 bar], la réaction produit #quan[1.0 mL] de dihydrogène (gaz parfait) en dix minutes. Calculer numériquement la charge échangée pendant cette durée.
][
    $
        n = (P V)/(R T) = (#num("1.0e5") times #num("1.0e-6"))/(#num("8.314") times 298) = #qty(n, "mol", chiffres: 2) quad "donc" quad Q = 2 n cal(F) = #qty(2 * n * 96500, "C", chiffres: 2)
    $
]

#question(réponse: [$i_c = #qty(calc.round(2 * n * 96500 / 600 * 1000), "mA")$])[
    En déduire la valeur numérique du courant de corrosion.
][
    $i_c = Q/(Delta t) = #num("7.8")/600 = #qty(calc.round(2 * n * 96500 / 600 * 1000), "mA")$
]
