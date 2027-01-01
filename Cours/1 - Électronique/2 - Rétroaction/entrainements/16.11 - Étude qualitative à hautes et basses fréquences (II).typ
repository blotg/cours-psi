#import "@local/prepa:0.1.1": *
#import "schémas.typ": montage, point, tension

#show: entrainement.with(
    numéro: "16.11",
    titre: "Étude qualitative à hautes et basses fréquences (II)",
    durée: 2,
)

#let schéma = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -2.6
    let (xE, xA) = (-4, -1.5)
    resistor("Ra", (xE, 1.4), (xA, 1.4), label: $R$)
    resistor("Rb", (xA, 1.4), (1.4, 1.4), label: $R$)
    wire((1.4, 1.4), (1.4, 0))
    wire((xA, 1.4), (xA, 0.45), (-0.9, 0.45))
    wire((xE, 1.4), (xE, -0.45))
    resistor("Rc", (xE, -0.45), (xA, -0.45), label: $R$)
    wire((xA, -0.45), (-0.9, -0.45))
    capacitor("C", (xA, -0.45), (xA, bas), label: $C$)
    frame("masse", (xA, bas))
    wire((xE, 1.4), (xE - 0.9, 1.4))
    wire((0.9, 0), (2.1, 0))
    tension((xE - 0.9, 1.4), bas, $v_"e"$)
    tension((2.1, 0), bas, $v_"s"$, côté: "est")
    point((xE, 1.4))
    point((xA, 1.4), nom: [A])
    point((xA, -0.45), nom: [B])
    point((1.4, 0))
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère maintenant le montage déphaseur suivant où l'ALI est toujours considéré idéal et fonctionne en régime linéaire.

        #question(réponse: [$v_"s" = v_"e"$])[
            En modélisant le condensateur par un interrupteur ouvert ou fermé, quelle relation lie $v_"s"$ et $v_"e"$ à basses fréquences ?
        ][
            $C$ est équivalent à un interrupteur ouvert. Aucun courant ne parcourt la résistance reliée à B, donc $V_"B" = v_"e"$. L'ALI est idéal et en régime linéaire, donc $V_"A" = V_"B" = v_"e"$ : les courants dans les deux autres résistances sont nuls et $v_"s" = v_"e"$.
        ]

        #question(réponse: [$v_"s" = -v_"e"$])[
            En modélisant le condensateur par un interrupteur ouvert ou fermé, quelle relation lie $v_"s"$ et $v_"e"$ à hautes fréquences ?
        ][
            $C$ est équivalent à un fil, donc $V_"B" = 0$ et $V_"A" = V_"B" = 0$. Les deux résistances du haut sont parcourues par le même courant : $v_"e"/R = -v_"s"/R$, donc $v_"s" = -v_"e"$.
        ]
    ],
    schéma,
)
