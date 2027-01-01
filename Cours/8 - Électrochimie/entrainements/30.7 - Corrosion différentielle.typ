#import "@local/prepa:0.1.1": *
#import "schémas.typ": branche, cpl, graphe-iE, réaction

#show: entrainement.with(
    numéro: "30.7",
    titre: "Corrosion différentielle",
    durée: 2,
)

// 0,2 V et 10 mA par carreau. Quatre branches de même forme, qui atteignent
// 50 mA à 0,5 V de leur départ : Zn et H₂O sur Zn se compensent à −0,85 V (2 mA),
// Zn et H₂O sur Fe à −0,65 V (18 mA).
#let oxydation(E0) = (branche(E0, (E0 + 0.5, 50), exposant: 2.8),)
#let réduction(E0) = (branche(E0, (E0 - 0.5, -50), exposant: 2.8),)
#let diagramme(solution: false) = graphe-iE(
    E: (-1.4, 0.4),
    i: (-50, 50),
    échelle: (3.5, 0.044),
    pas: (0.2, 10),
    noms: ($E$, $i$),
    courbes: (
        (branches: oxydation(-1.0), de: -1.0, à: 0, couleur: olive),
        (branches: oxydation(-0.5), de: -0.5, à: 0.1, couleur: olive, tirets: solution),
        (branches: réduction(-0.7), de: -1.4, à: -0.7),
        (branches: réduction(-0.3), de: -1.4, à: -0.3),
    ),
    dessin: P => {
        import cetz.draw: *
        réaction(P(-0.538, 40), ce("Zn"), ce("Zn^2+"))
        réaction(P(-0.265, 6), ce("Fe"), ce("Fe^2+"), demi: 0.2)
        réaction(P(-1.061, -20), ce("H2"), ce("H2O"), sens: -1)
        réaction(P(-0.733, -33), ce("H2"), ce("H2O"), sens: -1)
        content((rel: (0, -0.08), to: P(-1.2, -50)), anchor: "north", text(9pt)[sur Zn])
        content((rel: (0, -0.08), to: P(-0.8, -50)), anchor: "north", text(9pt)[sur Fe])
        if solution {
            for (e, j, nom, couleur) in ((-0.85, 1.72, [b], red), (-0.65, 18.4, [c], purple)) {
                line(P(e, -j), P(e, j), stroke: 1pt + couleur)
                for s in (-1, 1) { circle(P(e, s * j), radius: 0.05, fill: couleur, stroke: none) }
            }
            content((rel: (-0.05, 0.1), to: P(-0.85, 1.72)), anchor: "south-east", text(8pt, red)[b)])
            content((rel: (-0.1, 0.08), to: P(-0.65, 18.4)), anchor: "south-east", text(8pt, purple)[c)])
        }
    },
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On met en contact dans une solution une lame de zinc et une lame de fer. Les couples intervenant sont #cpl("Zn^2+", "Zn") (potentiel standard #quan[-0.76 V]), #cpl("Fe^2+", "Fe") (potentiel standard #quan[-0.44 V]) et #cpl("H2O", "H2") (potentiel standard #quan[0 V]). // Cahier : −0,45 V pour Fe²⁺/Fe, contre −0,44 V au 30.3.

        La figure ci-contre représente le diagramme courant-potentiel associé, avec comme échelle #quan[0.2 V]/div en abscisse et #quan[10 mA]/div en ordonnée.

        // Cahier : « le courant anodique est égal au courant cathodique, sa valeur
        // absolue est alors appelée courant de corrosion » : ils sont opposés.
        Le surpotentiel cathodique du couple #cpl("H2O", "H2") n'est pas le même sur les deux métaux : un phénomène de corrosion différentielle peut apparaitre, où la réduction de l'eau n'a pas lieu sur le métal qui est oxydé. On rappelle que le potentiel de corrosion (ou potentiel mixte) est celui pour lequel le courant anodique est opposé au courant cathodique ; leur valeur absolue commune est alors appelée _courant de corrosion_.

        #question(réponse: [Le zinc])[En raisonnant sur les potentiels standard, identifier le métal qui s'oxyde.][
            Le métal le plus facile à oxyder est le réducteur le plus fort, c'est-à-dire celui du couple de potentiel standard le plus faible : le zinc.
        ]
    ],
    diagramme(),
)

#question(réponse: [ⓐ])[
    En supposant que la réduction de l'eau a lieu sur le zinc, déterminer graphiquement le potentiel de corrosion et le courant de corrosion.
    #choix[#quan[-0.85 V] et #quan[2 mA]][#quan[-0.65 V] et #quan[18 mA]][#quan[-0.60 V] et #quan[10 mA]][#quan[-0.40 V] et #quan[2 mA]]
][
    #grid(
        columns: (1fr, auto),
        column-gutter: 1em,
        align: horizon,
        [
            Réponse ⓐ. On cherche le potentiel où les courbes $ce("Zn") --> ce("Zn^2+")$ et $ce("H2O") --> ce("H2")$ « sur Zn » donnent des courants opposés. On lit $E_c approx #quan[-0.85 V]$ et $i_c approx #quan[2 mA]$ (segment rouge).
        ],
        diagramme(solution: true),
    )
]

#question(réponse: [ⓑ])[
    Même question et mêmes valeurs proposées en supposant que la réduction de l'eau a lieu sur le fer.
][
    Réponse ⓑ. On utilise maintenant la courbe $ce("H2O") --> ce("H2")$ « sur Fe ». On lit $E_c approx #quan[-0.65 V]$ et $i_c approx #quan[18 mA]$ (segment violet).
]

#question(réponse: [Sur le fer])[
    Finalement, sur quel métal la réduction de l'eau a-t-elle lieu ?
][
    La réduction de l'eau est beaucoup plus rapide sur le fer. C'est donc là qu'elle a lieu, au moins en majorité.
]

#question(réponse: [ⓓ])[
    Comment se déplacent les électrons lors de la réaction ?
    #choix[Ils restent dans le zinc.][Ils restent dans le fer.][Du fer vers le zinc.][Du zinc vers le fer.]
][
    Réponse ⓓ. Les électrons sont libérés du côté du zinc, qui est oxydé, et consommés du côté du fer, où l'eau est réduite.
]
