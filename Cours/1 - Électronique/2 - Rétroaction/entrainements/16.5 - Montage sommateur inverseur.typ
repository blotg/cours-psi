#import "@local/prepa:0.1.1": *
#import "schémas.typ": courant, montage, point, tension

#show: entrainement.with(
    numéro: "16.5",
    titre: "Montage sommateur inverseur",
    durée: 1,
)

#let schéma = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -1.7
    let xA = -2.4
    resistor("R3", (-1.4, 1.4), (1.4, 1.4), label: $R_3$)
    wire((-1.4, 1.4), (-1.4, 0.45))
    wire((1.4, 1.4), (1.4, 0))
    resistor("R1", (xA - 2.6, 0.45), (xA, 0.45), label: (content: $R_1$, anchor: "south"))
    wire((xA - 4, 1.4), (xA - 2.6, 1.4))
    resistor("R2", (xA - 2.6, 1.4), (xA, 1.4), label: $R_2$)
    wire((xA, 1.4), (xA, 0.45), (-0.9, 0.45))
    wire((-0.9, -0.45), (-1.4, -0.45), (-1.4, bas))
    frame("masse", (-1.4, bas))
    wire((0.9, 0), (2.1, 0))
    tension((xA - 4, 1.4), bas, $u_2$)
    tension((xA - 2.6, 0.45), bas, $u_1$)
    tension((2.1, 0), bas, $u_"s"$, côté: "est")
    point((xA, 0.45), nom: [A], côté: "sud")
    point((-1.4, 0.45))
    point((1.4, 0))
    courant((xA - 2.25, 1.4), "droite", $i_2$, côté: "sud")
    courant((xA - 2.25, 0.45), "droite", $i_1$, côté: "sud")
    courant((1.05, 1.4), "droite", $i_3$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        L'amplificateur linéaire intégré suivant est idéal et fonctionne en régime linéaire.

        #question(réponse: [$i_1 + i_2 = i_3$])[
            Exprimer la loi des nœuds au point A en fonction des intensités $i_1$, $i_2$ et $i_3$.
        ][
            // Cahier : « la loi des nœuds en D ».
            Le courant d'entrée de l'ALI est nul, donc la loi des nœuds en A s'écrit $i_1 + i_2 = i_3$.
        ]

        #question(réponse: [$u_1/R_1 + u_2/R_2 = -u_"s"/R_3$])[
            À l'aide de l'expression précédente, déterminer une relation liant les tensions $u_1$, $u_2$ et $u_"s"$ ainsi que les résistances $R_1$, $R_2$ et $R_3$.
        ][
            L'ALI est idéal et en régime linéaire, donc $V_"A" = V_- = V_+ = 0$. La loi d'Ohm donne
            $ u_1/R_1 + u_2/R_2 = -u_"s"/R_3 $
        ]
    ],
    schéma,
)
