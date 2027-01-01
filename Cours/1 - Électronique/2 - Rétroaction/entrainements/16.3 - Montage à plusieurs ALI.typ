#import "@local/prepa:0.1.1": *
#import "schémas.typ": courant, montage, point, tension

#show: entrainement.with(
    numéro: "16.3",
    titre: "Montage à plusieurs ALI",
    durée: 2,
)

#let schéma = montage(échelle: 0.66cm, {
    import zap: *
    let bas = -6.1
    // Premier ALI, entrée non-inverseuse en haut ; second ALI, inverseuse en haut.
    opamp("ALI1", (0, 0), invert: true)
    let (x2, y2) = (5.5, -3.1)
    opamp("ALI2", (x2, y2))
    let (xB, xC, xS) = (1.5, x2 - 1.4, x2 + 1.4)
    let yA = -2.35
    wire((-0.9, 0.45), (-2.2, 0.45))
    tension((-2.2, 0.45), bas, $v_1$)
    wire((-0.9, -0.45), (-1.4, -0.45), (-1.4, yA), (xB, yA))
    wire((0.9, 0), (xB, 0))
    resistor("R5", (xB, 0), (xC, 0), label: $R$, position: 55%)
    resistor("R6", (xC, 0), (xS, 0), label: $R$)
    wire((xS, 0), (xS, y2))
    wire((xC, 0), (xC, y2 + 0.45), (x2 - 0.9, y2 + 0.45))
    resistor("R2", (xB, 0), (xB, yA), label: $R$)
    wire((xB, yA), (xB, y2 - 0.45), (x2 - 0.9, y2 - 0.45))
    resistor("R4", (xB, y2 - 0.45), (xB, bas), label: $R'$)
    frame("masse", (xB, bas))
    wire((x2 + 0.9, y2), (xS + 0.7, y2))
    tension((xS + 0.7, y2), bas, $v_"s"$, côté: "est")
    cetz.draw.content((xS + 0.7, y2), anchor: "south", padding: 0.13)[S]
    point((xB, 0))
    cetz.draw.content((xB, 0), anchor: "south-east", padding: 0.08)[B]
    point((xC, 0), nom: [C])
    point((xB, yA), nom: [A], côté: "est")
    point((xB, y2 - 0.45))
    point((xS, y2))
    courant((0, yA), "droite", $i_1$)
    courant((xB, yA + 0.3), "bas", $i_2$, côté: "ouest")
    courant((3.1, y2 - 0.45), "droite", $i_3$, côté: "sud")
    courant((xB, bas + 0.4), "haut", $i_4$, côté: "ouest")
    courant((xB + 0.4, 0), "droite", $i_5$)
    courant((xS, -1.5), "haut", $i_6$, côté: "est")
    courant((xC, -1.5), "haut", $i_7$, côté: "ouest")
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère le montage amplificateur d'instrumentation suivant, dans lequel tous les ALI sont considérés comme idéaux.

        #question(réponse: [ⓑ])[
            Pourquoi n'est-il pas intéressant d'écrire la loi des nœuds en B ?
            #choix(colonnes: 1)[L'intensité de sortie de l'ALI est nulle.][L'intensité de sortie de l'ALI est inconnue.][La sortie de l'ALI est reliée à la masse.]
        ][
            Réponse ⓑ. La loi des nœuds en B ferait intervenir cette intensité, qui dépend du reste du circuit.
        ]

        #question(réponse: [$i_2 + i_4 = 0$])[
            Exprimer la loi des nœuds en termes d'intensité au point A en fonction des courants donnés sur le schéma.
        ][
            Les courants d'entrée d'un ALI idéal sont nuls, donc $i_1 = i_3 = 0$. Il reste $i_2 + i_4 = 0$.
        ]
    ],
    schéma,
)

#question(réponse: [ⓑ])[
    En appliquant la loi d'Ohm, quelle égalité obtient-on ?
    #choix[$(V_"B" - V_"A")/R + V_"A"/R' = 0$][$(V_"A" - V_"B")/R + V_"A"/R' = 0$][$(v_1 - v_"s")/R + (V_"C" - V_"A")/R' = 0$][$(V_"A" - V_"B")/R' + V_"A"/R = 0$]
][
    Réponse ⓑ. $i_2 = (V_"B" - V_"A")/R$ et $i_4 = -V_"A"/R'$ : on les reporte dans $i_2 + i_4 = 0$ et on change le signe.
]

#question(réponse: [$i_5 + i_6 = 0$])[
    Exprimer la loi des nœuds en termes d'intensité au point C en fonction des courants donnés sur le schéma.
][
    Le courant d'entrée $i_7$ est nul, donc $i_5 + i_6 = 0$.
]

#question(réponse: [ⓒ])[
    En utilisant la loi d'Ohm, quelle égalité obtient-on ?
    #choix(colonnes: 2)[$(V_"C" - V_"S")/R + (V_"B" - V_"C")/R = 0$][$(V_"C" - V_"A")/(2R) + (V_"C" - V_"S")/R = 0$][$2V_"C" = V_"B" + V_"S"$][$(V_"C" - V_"S")/R + (V_"C" - V_"B")/R + (V_"C" - V_"A")/R = 0$]
][
    // L'égalité d, que le cahier ne commente pas, est vraie aussi : le dernier
    // terme est nul en régime linéaire.
    Réponse ⓒ. La loi d'Ohm donne $(V_"C" - V_"B")/R + (V_"C" - V_"S")/R = 0$, soit $2V_"C" = V_"B" + V_"S"$. L'égalité ⓓ n'est vraie que parce que $V_"C" = V_"A"$ en régime linéaire : elle ne vient pas de la loi d'Ohm, car aucune résistance ne relie A et C.
]
