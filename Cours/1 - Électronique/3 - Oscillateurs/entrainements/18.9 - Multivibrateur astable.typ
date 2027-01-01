#import "@local/prepa:0.1.1": *
#import "schémas.typ": tension

#show: entrainement.with(
    numéro: "18.9",
    titre: "Multivibrateur astable",
    durée: 3,
)

// R relie la sortie à l'entrée − (en haut), R2 la relie à l'entrée +.
#let montage = circuit(length: 0.76cm, {
    import zap: *
    import cetz.draw: content, line
    let masse = -4.1
    let (C, P, S) = ((-3.4, 0.45), (-1.7, -1.6), (1.7, 0))
    opamp("ALI", (0, 0))
    wire(C, "ALI.minus")
    wire(C, (C.at(0), 1.6))
    resistor("R", (C.at(0), 1.6), (S.at(0), 1.6), label: $R$, position: 62%)
    wire((S.at(0), 1.6), S)
    wire("ALI.out", S)
    wire(S, (S.at(0), P.at(1)))
    resistor("R2", P, (S.at(0), P.at(1)), label: (content: $R_2$, anchor: "south"))
    wire(P, (P.at(0), -0.45), "ALI.plus")
    resistor("R1", P, (P.at(0), masse), label: (content: $R_1$, anchor: "south"))
    // Le condensateur et son courant.
    capacitor("C", (C.at(0), -0.7), (C.at(0), masse), label: $C$, position: 40%)
    wire(C, (C.at(0), -0.7))
    line((C.at(0), -0.3), (C.at(0), -0.7), stroke: none, mark: (end: ">", fill: black, scale: 0.9))
    content((C.at(0) + 0.35, -0.55), $i$)
    wire((C.at(0), masse), (2.7, masse))
    wire(S, (2.7, 0))
    frame("G", (0.3, masse))
    for (i, N) in (C, P, S, (P.at(0), masse), (0.3, masse)).enumerate() { node("n" + str(i), N) }
    tension((-4.4, masse + 0.1), (-4.4, 0.35), $u_C$, côté: "east")
    tension((-1.15, masse + 0.25), (-1.15, -2.1), $u_1$)
    tension((2.7, masse + 0.1), (2.7, -0.1), $u_"s"$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Dans le circuit ci-contre, l'amplificateur linéaire intégré (ALI) est supposé idéal.

        #question(réponse: [ⓒ])[
            _A priori_, quel est le régime de fonctionnement de l'ALI ?
            #choix[régime linéaire][régime saturé][impossible de répondre]
        ][
            Réponse ⓒ. Il y a rétroaction sur les deux entrées, inverseuse et non-inverseuse : on ne peut pas répondre.
        ]

        Supposons que l'ALI fonctionne en régime saturé avec, à l'instant initial $t = 0$, $u_"s" = V_"sat"$.

        #question(réponse: [$u_1 = R_1/(R_1 + R_2) V_"sat"$])[
            Exprimer la tension $u_1$ en fonction des résistances $R_1$, $R_2$ et de la tension de saturation $V_"sat"$.
        ][
            L'intensité est nulle à l'entrée non-inverseuse, donc le pont diviseur de tension donne $u_1 = R_1/(R_1 + R_2) u_"s" = R_1/(R_1 + R_2) V_"sat"$.
        ]

        #question(réponse: auto)[
            Écrire la relation entre l'intensité $i$ et la tension $u_C$.
        ][
            $i = C dv(u_C, t)$
        ]

        #question(réponse: [$i = (V_"sat" - u_C)/R$])[
            Écrire la relation entre l'intensité $i$, les tensions $u_C$ et $V_"sat"$ et la résistance $R$.
        ][
            L'intensité est nulle à l'entrée inverseuse, donc $R$ est aussi parcourue par $i$ : $i = (u_"s" - u_C)/R = (V_"sat" - u_C)/R$.
        ]
    ],
    montage,
)

#question(réponse: [ⓓ])[
    Déduire des deux relations précédentes l'équation différentielle liant $R$, $C$, $u_C$ et $V_"sat"$.
    #choix[$dv(u_C, t) - u_C/(R C) = V_"sat"/(R C)$][$dv(u_C, t) - u_C/(R C) = -V_"sat"/(R C)$][$dv(u_C, t) + u_C/(R C) = -V_"sat"/(R C)$][$dv(u_C, t) + u_C/(R C) = V_"sat"/(R C)$]
][
    Réponse ⓓ. $C dv(u_C, t) = (V_"sat" - u_C)/R$, que l'on divise par $C$.
]

#question(réponse: [ⓒ])[
    Quelle est la solution de l'équation homogène (sans second membre), avec $A$ constante ?
    #choix[$u_C = A exp(-R C t)$][$u_C = A exp(R C t)$][$u_C = A exp(-t/(R C))$][$u_C = A exp(t/(R C))$]
][
    Réponse ⓒ. Cette fonction vérifie bien $dv(u_C, t) = -u_C/(R C)$.
]

#question(réponse: [ⓑ])[
    Que dire de la solution particulière de l'équation ?
    #choix[Elle est nulle.][C'est une constante.][C'est une variable.][On ne peut pas savoir.]
][
    Réponse ⓑ. Le second membre étant constant, on cherche une solution particulière constante : $u_C = V_"sat"$.
]

#question(réponse: [ⓐ])[
    Supposons qu'à l'instant initial $t = 0$, le condensateur soit déchargé. Indiquer son comportement.
    #choix[Il se charge.][Il se décharge.][Rien ne se passe.]
][
    Réponse ⓐ. Le condensateur se charge sous la tension $V_"sat"$ : $u_C$ croît à partir de 0.
]

#question(réponse: [ⓒ])[
    Comment évolue l'entrée différentielle $epsilon = V_+ - V_-$ si le condensateur se charge ?
    #choix[Elle n'évolue pas.][Elle augmente.][Elle diminue.]
][
    Réponse ⓒ. $V_+ = u_1$ est constant et $V_- = u_C$ augmente, donc $epsilon$ diminue.
]

#question(réponse: [ⓑ])[
    Que va-t-il se passer pour l'amplificateur linéaire intégré au bout d'un certain temps ?
    #choix[Il va claquer.][Il va basculer en saturation négative.][Il va passer en fonctionnement linéaire.]
][
    Réponse ⓑ. L'entrée différentielle $epsilon$ diminue. Au moment où elle devient négative, c'est-à-dire quand $u_C$ dépasse $u_1$, l'ALI bascule en saturation négative.
]
