#import "@local/prepa:0.1.1": *
#import "schémas.typ": branche, cpl, graphe-iE, haute, réaction

#show: entrainement.with(
    numéro: "30.2",
    titre: "Détermination d'un surpotentiel",
    durée: 2,
    sans-calculatrice: true,
)

// L'axe des courants est placé à 0,4 V ; la courbe décolle à 1,35 V.
#let courbe = graphe-iE(
    E: (0.4, 1.8),
    i: (0, 5),
    échelle: (3.6, 0.36),
    noms: ([$E$ (V)], $i$),
    axe-i: 0.4,
    courbes: ((branches: (branche(1.35, (1.7, 5), exposant: 1.7),), de: 0.4, à: 1.75, couleur: black),),
    dessin: P => {
        import cetz.draw: *
        for k in range(5, 18) {
            line((rel: (0, -0.07), to: P(k / 10, 0)), (rel: (0, 0.07), to: P(k / 10, 0)), stroke: 0.5pt)
        }
        for (e, nom) in ((0.5, "0.5"), (1, "1"), (1.5, "1.5")) {
            content((rel: (0, -0.14), to: P(e, 0)), anchor: "north", text(8pt, num(nom)))
        }
        réaction(P(1.632, 3.5), [X], [Y])
    },
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        À l'aide d'un montage à trois électrodes, on mesure la courbe ci-contre dans une solution de $"pH" = 4$ dans laquelle la seule espèce électroactive est l'eau. On rappelle les couples de l'eau : #cpl("H2O", "H2") (potentiel standard #quan[0 V]) et #cpl("O2", "H2O") (potentiel standard #quan[1.23 V]).

        #question(réponse: [#cpl("O2", "H2O")])[Quel couple de l'eau est responsable de la courbe observée ?][
            Le courant est positif : c'est une oxydation. Le couple est donc celui dont l'eau est le réducteur, #cpl("O2", "H2O").
        ]
    ],
    courbe,
)

#question(réponse: [ⓐ])[
    En déduire les espèces X et Y à faire apparaitre sur la courbe.
    #choix[$ce("H2O") --> ce("O2")$][$ce("O2") --> ce("H2O")$][$ce("H2") --> ce("H2O")$][$ce("H2O") --> ce("H2")$]
][
    Réponse ⓐ. L'eau est oxydée en dioxygène.
]

#let (H2, O2, H, eau) = ($p_ce("H2")$, $p_ce("O2")$, $ce("[H+]")$, $ce("[H2O]")$)
#question(réponse: [ⓔ])[
    Exprimer le potentiel de Nernst du couple.
    #choix(colonnes: 3)[#haute($display(E^circ + #num("0.06")/4 log[#H2/p^circ (#eau/c^circ)^2])$)][#haute($display(E^circ + #num("0.06")/4 log[p^circ/#H2 #H/c^circ])$)][#haute($display(E^circ + #num("0.06")/2 log[p^circ/#H2 (#H/c^circ)^2])$)][#haute($display(E^circ + #num("0.06")/4 log[#O2/p^circ (#H/c^circ)^4 (c^circ/#eau)^2])$)][#haute($display(E^circ + #num("0.06")/4 log[#O2/p^circ (#H/c^circ)^4])$)][#haute($display(E^circ + #num("0.06")/2 log[p^circ/#O2 (#H/c^circ)^2])$)]
][
    // Cahier : demi-équation « O₂ + H⁺ + 4 e⁻ = 2 H₂O ».
    Réponse ⓔ. La demi-équation du couple est #ce("O2 + 4 H+ + 4 e^- = 2 H2O"). L'activité de l'eau, le solvant, vaut 1.
]

#question(réponse: [$E = #quan[0.99 V]$])[
    Le calculer numériquement pour une pression partielle de #quan[1 bar].
][
    $E = E^circ - #num("0.06") "pH" = #num("1.23") - #num("0.06") times 4 = #quan[0.99 V]$
]

#question(réponse: [$eta_a = #quan[0.36 V]$])[
    En déduire le surpotentiel anodique à vide $eta_a$, défini à partir du point où la courbe décroche de l'axe des abscisses.
][
    La courbe décroche de l'axe vers #quan[1.35 V], donc $eta_a = #num("1.35") - #num("0.99") = #quan[0.36 V]$.
]
