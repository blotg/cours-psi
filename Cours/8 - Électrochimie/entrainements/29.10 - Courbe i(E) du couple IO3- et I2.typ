#import "@local/prepa:0.1.1": *
#import "schémas.typ": branche, cpl, graphe-iE, repère-E, repérage, rond

#show: entrainement.with(
    numéro: "29.10",
    titre: "Courbe $i(E)$ du couple #ce(\"IO3^-\")\/#ce(\"I2\")",
    durée: 2,
    sans-calculatrice: true,
)

// 0,2 V par carreau. Le couple est lent : la réduction commence à 0,93 V et
// l'oxydation à 1,34 V. Puis viennent les paliers et les murs de l'eau.
#let courbe = graphe-iE(
    E: (-0.6, 2),
    i: (-5, 5),
    échelle: (4.8, 0.26),
    pas: (0.2, 1),
    noms: ([$E$ (V)], [$i$ (A)]),
    courbes: ((
        branches: (
            branche(-0.2, (-0.5, -3), exposant: 3),
            branche(0.93, (0.72, -2), palier: 2),
            branche(1.34, (1.55, 2), palier: 2),
            branche(1.8, (2.0, 3)),
        ),
        de: -0.6,
        à: 2.0,
    ),),
    dessin: P => {
        import cetz.draw: *
        repère-E(P(0.93, 0), quan[0.93 V])
        repère-E(P(1.19, 0), quan[1.19 V], côté: "north")
        repère-E(P(1.34, 0), quan[1.34 V])
        content((rel: (-0.1, -0.12), to: P(0, 0)), anchor: "north-east", text(8pt)[0])
        let repères = ((-0.37, -3.6), (0.2, -2.7), (0.68, -1), (1.03, 0.75), (1.35, 0.75), (1.56, 0.8), (1.72, 2.75), (1.88, 3.8))
        for (p, nom) in repères.zip((1, 2, 3, 4, 5, 6, 7, 8)) { repérage(P(..p), nom) }
    },
)

La courbe $i$–$E$ du couple #cpl("IO3^-", "I2") en milieu aqueux, obtenue avec des électrodes de platine #ce("Pt"), est donnée ci-dessous. Dans les conditions expérimentales du tracé, on a $E(cpl("IO3^-", "I2")) = E^circ (cpl("IO3^-", "I2")) = #quan[1.19 V]$.
#align(center, courbe)

#question(réponse: auto)[Écrire la demi-équation rédox associée au couple #cpl("IO3^-", "I2").][
    #ce("2 IO3^- + 12 H+ + 10 e^- = I2 + 6 H2O")
]

#question(réponse: [La partie #rond(3)])[Sur quelle partie de la courbe doit-on écrire $ce("IO3^-") --> ce("I2")$ ?][
    La réduction de #ce("IO3^-") en #ce("I2") a lieu dans la partie cathodique ($i < 0$). En partant du potentiel d'équilibre #quan[1.19 V] et en diminuant $E$, le courant devient non nul pour $E < #quan[0.93 V]$ : c'est la partie #rond(3).
]

#question(réponse: [La partie #rond(6)])[Sur quelle partie de la courbe doit-on écrire $ce("I2") --> ce("IO3^-")$ ?][
    L'oxydation de #ce("I2") en #ce("IO3^-") a lieu dans la partie anodique ($i > 0$). En partant de #quan[1.19 V] et en augmentant $E$, le courant devient non nul pour $E > #quan[1.34 V]$ : c'est la partie #rond(6).
]

#question(réponse: [Les parties #rond(2) et #rond(7)])[Sur quelle(s) partie(s) de la courbe se manifeste le phénomène de diffusion ?][
    Le courant est constant et non nul sur les parties #rond(2) et #rond(7) : ce sont les paliers de diffusion.
]

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$eta_a = #quan[0.15 V]$])[Estimer le surpotentiel à $i = 0$ anodique.][
        $eta_a = #num("1.34") - #num("1.19") = #quan[0.15 V]$
    ],
    question(réponse: [$eta_c = #quan[-0.26 V]$])[Estimer le surpotentiel à $i = 0$ cathodique.][
        $eta_c = #num("0.93") - #num("1.19") = #quan[-0.26 V]$
    ],
)

#question(réponse: [ⓐ et ⓒ])[
    Comment appelle-t-on les parties #rond(1) et #rond(8) ?
    #choix[mur de l'eau][palier de diffusion][front du solvant][surpotentiel à $i != 0$]
][
    Réponses ⓐ et ⓒ. Ce sont les murs (ou fronts) du solvant, qui est ici l'eau.
]
