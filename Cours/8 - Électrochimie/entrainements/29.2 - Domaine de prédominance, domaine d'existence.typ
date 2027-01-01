#import "@local/prepa:0.1.1": *
#import "schémas.typ": couple-rapide, cpl, graphe-iE, points-courbe, repère-E, rond, réaction

#show: entrainement.with(
    numéro: "29.2",
    titre: "Domaine de prédominance/Domaine d'existence",
    durée: 1,
)

// Les deux domaines sont coloriés de part et d'autre de la courbe.
#let branches = couple-rapide(2.5, 2, 5)
#let courbe = graphe-iE(
    E: (-2, 7),
    i: (-5, 5),
    échelle: (0.5, 0.26),
    pas: (1, 1),
    noms: ([$E$ (V)], [$i$ (A)]),
    courbes: ((branches: branches, de: 0, à: 5, couleur: black),),
    fond: P => {
        import cetz.draw: *
        let bord = points-courbe(branches, (0, 5), (-5, 5)).map(((e, j)) => P(e, j))
        line(P(-2, -5), ..bord, P(-2, 5), close: true, stroke: none, fill: rgb("#ffe3e3"))
        line(P(7, -5), ..bord, P(7, 5), close: true, stroke: none, fill: rgb("#e6e6ff"))
    },
    dessin: P => {
        import cetz.draw: *
        repère-E(P(2.5, 0), $E_"ab"$, côté: "north", écart: 0.18)
        réaction(P(4.31, 3.5), $A$, $B$)
        réaction(P(0.69, -3.5), $A$, $B$, sens: -1)
        content(P(1.55, 3), text(8pt)[domaine #rond(1)])
        content(P(5.3, -2.4), text(8pt)[domaine #rond(2)])
    },
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        La courbe intensité-potentiel du couple #cpl("Cu^2+", "Cu") est donnée ci-contre. Cette courbe délimite deux domaines :
        #choix[Domaine du réducteur][Domaine de l'oxydant]

        #question(réponse: [ⓐ])[À quel domaine correspond le domaine #rond(1) ?][
            Réponse ⓐ. Le domaine #rond(1) est du côté des potentiels faibles : c'est celui du réducteur.
        ]

        #question(réponse: [ⓑ])[À quel domaine correspond le domaine #rond(2) ?][
            Réponse ⓑ. Le domaine #rond(2) est du côté des potentiels élevés : c'est celui de l'oxydant.
        ]
    ],
    courbe,
)

Au niveau de la courbe $i(E)$ sont indiqués les éléments $A$ et $B$ réagissant.
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [#ce("Cu")])[Quelle est l'espèce $A$ ?][
        $A$ appartient au domaine du réducteur : c'est #ce("Cu").
    ],
    question(réponse: [#ce("Cu^2+")])[Quelle est l'espèce $B$ ?][
        $B$ appartient au domaine de l'oxydant : c'est #ce("Cu^2+").
    ],
)
