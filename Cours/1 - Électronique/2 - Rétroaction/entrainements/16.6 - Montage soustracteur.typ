#import "@local/prepa:0.1.1": *
#import "schémas.typ": courant, montage, point, tension

#show: entrainement.with(
    numéro: "16.6",
    titre: "Montage soustracteur",
    durée: 2,
)

#let schéma = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -2.9
    resistor("R3", (-1.4, 1.4), (1.4, 1.4), label: $R_3$)
    wire((-1.4, 1.4), (-1.4, 0.45))
    wire((1.4, 1.4), (1.4, 0))
    resistor("R1", (-5, 0.45), (-1.4, 0.45), label: $R_1$)
    wire((-1.4, 0.45), (-0.9, 0.45))
    resistor("R2", (-3.9, -0.45), (-1.4, -0.45), label: (content: $R_2$, anchor: "south"))
    wire((-1.4, -0.45), (-0.9, -0.45))
    resistor("R4", (-1.4, -0.45), (-1.4, bas), label: $R_4$)
    frame("masse", (-1.4, bas))
    wire((0.9, 0), (2.1, 0))
    tension((-5, 0.45), bas, $u_1$)
    tension((-3.9, -0.45), bas, $u_2$)
    tension((2.1, 0), bas, $u_"s"$, côté: "est")
    for p in ((-1.4, 0.45), (-1.4, -0.45), (1.4, 0)) { point(p) }
    courant((-4.4, 0.45), "droite", $i_1$)
    courant((-3.6, -0.45), "droite", $i_2$, côté: "sud")
    courant((1.05, 1.4), "droite", $i_3$)
    courant((-1.4, bas + 0.3), "bas", $i_4$, côté: "est")
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        L'amplificateur linéaire intégré suivant est idéal et fonctionne en régime linéaire.

        #question(réponse: [$i_1 = i_3$])[
            Donner la relation entre les intensités $i_1$ et $i_3$.
        ][
            Le courant entrant dans l'entrée inverseuse est nul, donc $i_1 = i_3$.
        ]

        #question(réponse: [$i_2 = i_4$])[
            Donner la relation entre les intensités $i_2$ et $i_4$.
        ][
            Le courant entrant dans l'entrée non-inverseuse est nul, donc $i_2 = i_4$.
        ]

        #question(réponse: [$display(V_+ = R_4/(R_2 + R_4) u_2)$])[
            Exprimer le potentiel $V_+$ en fonction de $R_2$, $R_4$ et $u_2$, à l'aide d'un pont diviseur de tension.
        ][
            $R_2$ et $R_4$ sont parcourues par le même courant, donc $display(V_+ = R_4/(R_2 + R_4) u_2)$.
        ]

        #question(réponse: [$V_- = R_3/(R_1 + R_3) u_1 + R_1/(R_1 + R_3) u_"s"$])[
            Exprimer le potentiel $V_-$ en fonction de $R_1$, $R_3$, $u_1$ et $u_"s"$, à l'aide d'un autre pont diviseur de tension.
        ][
            $R_1$ et $R_3$ sont parcourues par le même courant :
            $ i_1 = (u_1 - V_-)/R_1 = (V_- - u_"s")/R_3 quad "soit" quad V_- = R_3/(R_1 + R_3) u_1 + R_1/(R_1 + R_3) u_"s" $
        ]
    ],
    schéma,
)
