#import "@local/prepa:0.1.1": *
#import "schémas.typ": courant, flèche, montage, point, tension

#show: entrainement.with(
    numéro: "16.2",
    titre: "Intensités sens dessus dessous",
    durée: 1,
)

#let schéma = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -2.6
    let (xE, xD, xA) = (-7.1, -4.3, -1.4)
    resistor("R2", (xE, -0.45), (xD, -0.45), label: (content: $R_2$, anchor: "south"))
    resistor("R1", (xD, -0.45), (xA, -0.45), label: (content: $R_1$, anchor: "south"))
    wire((xA, -0.45), (-0.9, -0.45))
    // La branche du haut : C₁ entre D et B, relié à la sortie.
    wire((xD, -0.45), (xD, 1.4))
    capacitor("C1", (xD, 1.4), (xA, 1.4), label: $C_1$)
    wire((-0.9, 0.45), (xA, 0.45), (xA, 1.4), (1.4, 1.4), (1.4, 0))
    capacitor("C2", (xA, -0.45), (xA, bas), label: $C_2$)
    frame("masse", (xA, bas))
    wire((0.9, 0), (2.1, 0))
    point((xD, -0.45), nom: [D], côté: "sud")
    point((xA, -0.45))
    cetz.draw.content((xA, -0.45), anchor: "south-east", padding: 0.08)[A]
    point((xA, 1.4), nom: [B])
    point((1.4, 0))
    tension((xE, -0.45), bas, $u_"e"$)
    tension((2.1, 0), bas, $u_"s"$, côté: "est")
    cetz.draw.content((xE, -0.45), anchor: "south", padding: 0.13)[E]
    cetz.draw.content((2.1, 0), anchor: "south", padding: 0.13)[S]
    courant((xE + 0.45, -0.45), "gauche", $i_2$, côté: "sud")
    courant((xD + 0.5, -0.45), "gauche", $i_1$, côté: "sud")
    courant((xA - 0.5, 1.4), "droite", $i'_1$)
    courant((xA, bas + 0.35), "bas", $i'_2$, côté: "est")
    flèche((xE + 0.4, 0.15), (xD - 0.3, 0.15), $u_2$)
    flèche((xD + 0.4, 0.15), (xA - 0.4, 0.15), $u_1$)
    flèche((xA - 0.3, 2.45), (xD + 0.3, 2.45), $u'_1$)
})

L'amplificateur linéaire intégré suivant est idéal et fonctionne en régime linéaire.

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        #question(réponse: [$i_1 = i_2 + i'_1$])[
            Exprimer la loi des nœuds au point D en fonction des intensités $i_1$, $i_2$ et $i'_1$.
        ][
            $i_1$ arrive en D, $i_2$ et $i'_1$ en repartent : $i_1 = i_2 + i'_1$.
        ]

        #question(réponse: [$u_1/R_1 = u_2/R_2 + C_1 dv(u'_1, t)$])[
            Exprimer la loi des nœuds au point D en fonction des tensions $u_1$, $u_2$, $u'_1$, des résistances $R_1$, $R_2$ et de la capacité $C_1$ du condensateur supérieur.
        ][
            Tous les dipôles sont en convention récepteur, donc
            $ u_1/R_1 = u_2/R_2 + C_1 dv(u'_1, t) $
        ]

        #question(réponse: [$i_1 = -i'_2$])[
            Indiquer la relation entre les intensités $i_1$ et $i'_2$.
        ][
            Le courant d'entrée $i_+$ de l'ALI est nul, donc $i_1 = -i'_2$.
        ]

        #question(réponse: [$display(i'_2 = (V_"D" - V_"A")/R_1)$ et $display(i'_2 = C_2 dv(V_"A", t))$])[
            En déduire l'expression de l'intensité $i'_2$ en fonction de $V_"A"$, $V_"D"$ et $R_1$ ainsi que de $C_2$ et $V_"A"$.
        ][
            $i_1 = (V_"A" - V_"D")/R_1$, donc $display(i'_2 = (V_"D" - V_"A")/R_1)$. Aux bornes de $C_2$, on a aussi $display(i'_2 = C_2 dv(V_"A", t))$.
        ]
    ],
    schéma,
)
