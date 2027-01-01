#import "@local/prepa:0.1.1": *
#import "schémas.typ": couple-rapide, cpl, graphe-iE, repère-E, réaction

#show: entrainement.with(
    numéro: "29.4",
    titre: "Courbe $i(E)$ de #ce(\"Fe^3+\")\/#ce(\"Fe^2+\")",
    durée: 2,
    lettres: false,
)

// Même courbe quatre fois ; seules changent les espèces, de part et d'autre, et
// le sens des flèches en oxydation puis en réduction.
#let figure-de(gauche, droite, haut, bas) = graphe-iE(
    E: (-2, 7),
    i: (-5, 5),
    échelle: (0.36, 0.25),
    pas: (1, 1),
    courbes: ((branches: couple-rapide(2.5, 2, 5), de: 0, à: 5),),
    dessin: P => {
        repère-E(P(2.5, 0), $E_"ab"$, côté: "north", écart: 0.18)
        réaction(P(4.31, 3.5), gauche, droite, sens: haut, taille: 7.5pt, demi: 0.22)
        réaction(P(0.69, -3.5), gauche, droite, sens: bas, taille: 7.5pt, demi: 0.22)
    },
)

#let (II, III) = (ce("Fe^2+"), ce("Fe^3+"))
#question(réponse: [ⓐ])[
    Quelle figure correspond à la courbe $i(E)$ de #cpl("Fe^3+", "Fe^2+") ?
    #grid(
        columns: (1fr,) * 4,
        align: center,
        row-gutter: 0.3em,
        figure-de(II, III, 1, -1), figure-de(III, II, 1, -1), figure-de(II, III, -1, 1), figure-de(III, II, -1, 1),
        [ⓐ], [ⓑ], [ⓒ], [ⓓ],
    )
][
    // Cahier : « Fe²⁺ est le réducteur, il est à droite de la courbe ; Fe³⁺ est
    // l'oxydant, il est à gauche » : c'est l'inverse, comme sur sa figure ⓐ.
    Réponse ⓐ. #ce("Fe^2+") est le réducteur : il est à gauche de la courbe, du côté des potentiels faibles. #ce("Fe^3+") est l'oxydant : il est à droite. Dans la partie anodique ($i > 0$) a lieu une oxydation : la flèche va du réducteur vers l'oxydant. Dans la partie cathodique (#box[$i < 0$]) a lieu une réduction : la flèche va de l'oxydant vers le réducteur.
]
