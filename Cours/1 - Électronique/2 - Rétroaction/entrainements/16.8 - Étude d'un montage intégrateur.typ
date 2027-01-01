#import "@local/prepa:0.1.1": *
#import "schémas.typ": chronogramme, courant, créneau, flèche, légende, montage, point, tension

#show: entrainement.with(
    numéro: "16.8",
    titre: "Étude d'un montage intégrateur",
    durée: 3,
)

#let schéma = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -1.7
    let (xE, xA) = (-4.5, -1.8)
    capacitor("C", (xA, 2.1), (1.4, 2.1), label: $C$)
    wire((xA, 2.1), (xA, 0.45), (-0.9, 0.45))
    wire((1.4, 2.1), (1.4, 0))
    resistor("R", (xE, 0.45), (xA, 0.45), label: (content: $R$, anchor: "south"))
    wire((-0.9, -0.45), (-1.4, -0.45), (-1.4, bas))
    frame("masse", (-1.4, bas))
    wire((0.9, 0), (2.1, 0))
    tension((xE, 0.45), bas, $u_"e"$)
    tension((2.1, 0), bas, $u_"s"$, côté: "est")
    point((xA, 0.45))
    cetz.draw.content((xA, 0.45), anchor: "south-east", padding: 0.08)[A]
    point((1.4, 0))
    courant((xE + 0.33, 0.45), "droite", $i_"e"$, côté: "sud")
    courant((-1.3, 0.45), "droite", $i_-$, côté: "sud")
    courant((-1.1, 2.1), "gauche", $i_C$)
    flèche((xA - 0.6, 1), (xE + 0.4, 1), $u_R$, couleur: black)
    flèche((-1.1, 1.6), (0.7, 1.6), $u_C$, côté: "sud", couleur: black)
})

On considère le montage intégrateur ci-contre. L'ALI est idéal et fonctionne en régime linéaire.

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        #question(réponse: [$V_- = 0$])[
            À l'aide d'une des propriétés de l'ALI idéal en régime linéaire, exprimer le potentiel $V_-$.
        ][
            En régime linéaire, $V_- = V_+$. L'entrée non-inverseuse est reliée à la masse, donc $V_- = 0$.
        ]

        #question(réponse: [$display(underline(u_"e")/R + j C omega underline(u_"s") = 0)$])[
            Exprimer une relation entre $underline(u_"e")$ et $underline(u_"s")$ à l'aide d'une loi des nœuds en notation complexe au point A.
        ][
            La loi des nœuds s'écrit $underline(i_"e") + underline(i_C) = underline(i_-) = 0$, avec $V_"A" = V_- = 0$ :
            $ underline(i_"e") = (underline(u_"e") - underline(V_"A"))/R = underline(u_"e")/R quad "et" quad underline(i_C) = j C omega (underline(u_"s") - underline(V_"A")) = j C omega underline(u_"s") $
            donc $display(underline(u_"e")/R + j C omega underline(u_"s") = 0)$.
        ]

        #question(réponse: auto)[
            En déduire l'expression de la fonction de transfert du montage $underline(H) = underline(u_"s")/underline(u_"e")$.
        ][
            $ underline(H) = -1/(j R C omega) $
        ]

        #question(réponse: [$u_"e" (t) + R C dv(u_"s", t)(t) = 0$])[
            Donner l'équation différentielle qui relie $u_"e" (t)$ et $u_"s" (t)$.
        ][
            On multiplie la relation de la question b par $R$ et on passe dans le domaine temporel :
            $ u_"e" (t) + R C dv(u_"s", t)(t) = 0 $
        ]
    ],
    schéma,
)

#let entrée = créneau(-1, (-1, -0.5, 0, 0.5, 1), ampl: 1.15)
#let chrono(sortie) = box(baseline: 50%, chronogramme(plein: sortie, interrompu: entrée, x: 1.35cm, y: 0.75cm))

#question(réponse: [ⓑ])[
    On envoie un signal créneau (en pointillés) en entrée du montage intégrateur. Parmi les courbes de sortie (en traits pleins) suivantes, laquelle est compatible avec ce montage ? #h(1fr) #légende($u_"e" (t)$, $u_"s" (t)$)
    #choix(
        chrono(créneau(1, (-1, -0.5, 0, 0.5, 1), ampl: 0.75)),
        chrono(((-1.25, 0), (-1, 0.8), (-0.5, -0.8), (0, 0.8), (0.5, -0.8), (1, 0.8), (1.25, 0))),
        chrono((
            (-1.25, 0),
            ..((-1, -1), (-0.5, 1), (0, -1), (0.5, 1), (1, -1)).map(((t, s)) => ((t, 0), (t, 1.3 * s), (t, 0))).join(),
            (1.25, 0),
        )),
        chrono(t => -0.8 * calc.sin(2 * calc.pi * t)),
    )
][
    Réponse ⓑ. $dv(u_"s", t) = -u_"e"/(R C)$ : l'intégration d'un signal créneau donne un signal triangulaire, qui décroît quand $u_"e" > 0$ et croît quand $u_"e" < 0$.
]

#question(réponse: [$underline(Z_"e") = R$])[
    Exprimer l'impédance d'entrée $underline(Z_"e") = underline(u_"e")/underline(i_"e")$ du montage.
][
    On a vu que $underline(i_"e") = underline(u_"e")/R$, donc $underline(Z_"e") = R$.
]
