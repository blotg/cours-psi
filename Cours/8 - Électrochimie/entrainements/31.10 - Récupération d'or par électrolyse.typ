#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "31.10",
    titre: "Récupération d'or par électrolyse",
    durée: 3,
)

// I est compté positivement vers l'électrode (1).
#let électrolyseur = canvas(length: 0.8cm, {
    import cetz.draw: *
    let trait = 0.7pt
    let (x1, x2, haut) = (0.55, 2.35, 3.5)
    rect((0, 0), (2.9, 1.15), fill: rgb("#eef0ff"), stroke: none)
    line((0, 1.15), (2.9, 1.15), stroke: 0.4pt)
    line((0, 1.6), (0, 0), (2.9, 0), (2.9, 1.6), stroke: trait)
    for (x, nom) in ((x1, "(1)"), (x2, "(2)")) {
        line((x, 0.65), (x, 2.0), stroke: 2.2pt)
        content((x, 0.32), text(9pt, nom))
    }
    // Le générateur de tension et le milliampèremètre.
    line((x1, 2.0), (x1, haut), (x2, haut), (x2, 2.0), stroke: trait)
    circle(((x1 + x2) / 2, haut), radius: 0.38, stroke: trait)
    circle((x2, 2.75), radius: 0.32, fill: white, stroke: trait)
    content((x2, 2.75), text(7pt)[mA])
    line((x1, 3.0), (x1, 2.5), stroke: none, mark: (end: "stealth", fill: black, scale: 0.8))
    content((x1 - 0.15, 2.75), anchor: "east", $I$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Une électrolyse permet d'obtenir de l'or solide #ce("Au") par réduction des ions aurocyanure #ce("Au(CN)2^-") à la cathode, notée (1). Des ions cyanure #ce("CN^-") sont également produits à cette électrode. À l'anode, notée (2), se produit l'oxydation de l'eau. Dans ce procédé, le surpotentiel cathodique du couple #cpl("Au(CN)2^-", "Au") est nul alors que le surpotentiel anodique du couple #cpl("O2", "H2O") vaut $+#quan[0.60 V]$.

        On donne les potentiels standard à $"pH" = 0$ suivants : $E^circ (cpl("H3O+", "H2")) = #quan[0 V]$, $E^circ (cpl("Au(CN)2^-", "Au")) = #quan[-0.60 V]$ et $E^circ (cpl("O2", "H2O")) = #quan[1.23 V]$. On prendra $(R T ln(10))/cal(F) approx #quan[0.059 V]$. // Cahier : non précisé ; 0,39 V dans la table des réponses, 0,40 V dans le corrigé.

        #question(réponse: auto)[Écrire la réaction électrochimique se produisant sur (1).][
            #ce("Au(CN)2^- + e^- = Au + 2 CN^-")
        ]
    ],
    électrolyseur,
)

#question(réponse: [ⓑ])[
    Préciser alors le sens réel de déplacement des porteurs de charge dans les fils (électrons).
    #choix(colonnes: 4)[(1) vers (2)][(2) vers (1)]
][
    Réponse ⓑ. Les électrons sont consommés à l'électrode (1), où les ions aurocyanure sont réduits.
]

#question(réponse: [ⓐ])[
    En déduire le signe ($+$ ou $-$) de l'intensité $I$ du courant électrique mesurée par le milliampèremètre.
    #choix(colonnes: 4)[$I < 0$][$I > 0$]
][
    Réponse ⓐ. Dans le fil, les électrons vont vers l'électrode (1), donc le courant réel va dans l'autre sens, opposé à la flèche de $I$. Sur une courbe intensité-potentiel, le fonctionnement cathodique correspond bien à $I < 0$.
]

#question(réponse: [#ce("4 HO^- = 2 H2O + O2 + 4 e^-")])[La solution est basique. Écrire alors la réaction électrochimique se produisant sur (2).][
    En milieu acide, l'oxydation de l'eau s'écrit #ce("2 H2O = 4 H+ + O2 + 4 e^-"). On ajoute quatre ions #ce("HO^-") de chaque côté : #ce("4 HO^- = 2 H2O + O2 + 4 e^-").
]

#question(réponse: [$E(cpl("O2", "H2O")) = #quan[0.40 V]$])[
    La demi-équation associée au couple de l'eau à l'anode est #ce("2 H2O = 4 H+ + O2 + 4 e^-"). Calculer le potentiel de Nernst associé pour $"pH" = 14$.
][
    $E(cpl("O2", "H2O")) = E^circ (cpl("O2", "H2O")) - #num("0.059") "pH" = #num("1.23") - #num("0.059") times 14 = #quan[0.40 V]$
]

#question(réponse: [ⓒ])[
    Sachant que le potentiel de Nernst du couple #cpl("Au(CN)2^-", "Au") est ici approximativement égal à son potentiel standard, choisir la tension qu'il faut _a minima_ imposer pour démarrer l'électrolyse.
    #choix[#quan[0.60 V]][#quan[0.99 V]][#quan[1.60 V]][#quan[1.83 V]]
][
    Réponse ⓒ. L'oxydation de l'eau commence à $#num("0.40") + #num("0.60") = #quan[1.00 V]$ et la réduction des ions aurocyanure à #quan[-0.60 V]. La tension minimale est $#num("1.00") - (#num("-0.60")) = #quan[1.60 V]$.
]

#question(réponse: [ⓑ])[
    En pratique, que risque-t-il d'arriver si la tension imposée dépasse une certaine valeur limite ?
    #choix(colonnes: 2)[Le générateur va se détériorer.][Le solvant va se réduire.][L'or récupéré sera de mauvaise qualité.][La solution va chauffer puis bouillir.]
][
    Réponse ⓑ. Si le potentiel de la cathode devient assez bas, l'eau peut aussi y être réduite en #ce("H2").
]
