#import "@local/prepa:0.1.1": *
#import "schémas.typ": couple-rapide, cpl, graphe-iE, repère-E

#show: entrainement.with(
    numéro: "29.1",
    titre: "Potentiel à l'abandon",
    durée: 1,
)

// 0,1 V par carreau en abscisse, 1 A par carreau en ordonnée.
#let courbe = graphe-iE(
    E: (-0.2, 0.7),
    i: (-5, 5),
    échelle: (4.2, 0.32),
    pas: (0.1, 1),
    noms: ([$E$ (V)], [$i$ (A)]),
    courbes: ((branches: couple-rapide(0.25, 0.2, 5), de: 0, à: 0.5),),
    dessin: P => {
        import cetz.draw: *
        repère-E(P(0.1, 0), num("0.1"))
        repère-E(P(0.25, 0), $E_"ab"$, côté: "north", écart: 0.18)
        content((rel: (-0.1, -0.14), to: P(0, 0)), anchor: "north-east", text(8pt)[0])
    },
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        À l'aide du montage à trois électrodes, la courbe intensité-potentiel ci-contre est obtenue à #quan[25 °C] pour le couple #cpl("Cu^2+", "Cu"). L'électrode de travail est en cuivre et la concentration en ions cuivriques #ce("Cu^2+") présents dans la solution électrolytique est notée $C$ à l'instant initial.

        Le potentiel à l'abandon $E_"ab"$ (également appelé _potentiel à courant nul_, ou _potentiel à l'équilibre_) est le point de la courbe $i(E)$ pour lequel le courant est nul. La valeur de ce potentiel est donnée par le potentiel de Nernst. On donne $E^circ (cpl("Cu^2+", "Cu")) = #quan[0.34 V]$.

        #question(réponse: [$C = #quan[1e-3 mol/L]$])[
            Déterminer la concentration $C$ des ions cuivriques dans la solution électrolytique.
        ][
            La demi-équation électronique est #ce("Cu^2+ + 2 e^- = Cu"). À courant nul, le potentiel de l'électrode est le potentiel de Nernst :
            $ E_"ab" = E^circ (cpl("Cu^2+", "Cu")) + #num("0.06")/2 log(C/C^circ) $

            On lit $E_"ab" = #quan[0.25 V]$, donc
            $ C = C^circ times 10^(2 (E_"ab" - E^circ) \/ #num("0.06")) = 1 times 10^(2 (#num("0.25") - #num("0.34")) \/ #num("0.06")) = #quan[1e-3 mol/L] $
        ]
    ],
    courbe,
)

#question(réponse: [$U = #quan[0 V]$])[
    La mesure du potentiel $E_"ab"$ est effectuée à l'aide d'un voltmètre dont la borne « V » est reliée à l'électrode de travail en cuivre et la borne « COM » à une électrode de référence au calomel dont le potentiel est #quan[0.25 V]. Quelle est la tension lue sur le voltmètre ?
][
    $U = E_"ab" - E_"réf" = #num("0.25") - #num("0.25") = #quan[0 V]$
]
