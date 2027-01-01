#import "@local/prepa:0.1.1": *
#import "schémas.typ": pile

#show: entrainement.with(
    numéro: "30.1",
    titre: "Pile Daniell",
    durée: 2,
)

#let daniell = pile(
    (métal: ce("Cu"), solution: ce("Cu^2+ + SO4^2-"), électrode: rgb("#c8553d"), liquide: rgb("#c9d3ff")),
    (métal: ce("Zn"), solution: ce("Zn^2+ + SO4^2-"), électrode: luma(45%), liquide: luma(88%)),
    pont: ce("K+ + NO3^-"),
    dipôle: $R$,
    courant: "droite",
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Considérons la pile Daniell ci-contre. L'intensité du courant traversant la résistance $R$ dans le sens indiqué sur le schéma est constante et vaut $I = #quan[100 uA]$.

        Donnée : $M_ce("Zn") = #quan[65.4 g/mol]$.

        #question(réponse: [ⓑ])[
            Dans quel sens circulent les électrons ?
            #choix(colonnes: 1)[de l'électrode de cuivre vers celle de zinc][de l'électrode de zinc vers celle de cuivre]
        ][
            Réponse ⓑ. Dans la résistance, le courant va de l'électrode de cuivre vers celle de zinc ; les électrons se déplacent en sens inverse. Ils sont libérés à l'électrode de zinc et consommés à celle de cuivre.
        ]

        #question(réponse: [ⓑ])[
            Quelle électrode joue le rôle de cathode ?
            #choix[celle de zinc][celle de cuivre]
        ][
            Réponse ⓑ. Les électrons arrivent à l'électrode de cuivre, siège de la réduction #ce("Cu^2+ + 2 e^- = Cu").
        ]
    ],
    daniell,
)

#question(réponse: [ⓐ])[
    Quel métal est oxydé ?
    #choix(colonnes: 4)[le zinc][le cuivre]
][
    Réponse ⓐ. L'électrode de zinc libère les électrons : elle est le siège de l'oxydation #ce("Zn = Zn^2+ + 2 e^-").
]

#let Q = 100e-6 * 600
#question(réponse: [$Q = #quan[60 mC]$])[
    Déterminer la quantité d'électricité (en #unit("mC")) échangée entre les deux couples en une durée $tau = #quan[10 min]$.
][
    $Q = I tau = #num("100e-6") times 10 times 60 = #quan[60 mC]$
]

#question(réponse: [$m = #qty(calc.round(65.4 * Q / (2 * 96500) * 1e6), "ug")$])[
    En déduire la masse (en #unit("ug")) de zinc oxydée pendant la durée $tau$.
][
    L'oxydation d'une mole de zinc libère deux moles d'électrons. Or $Q/cal(F)$ moles d'électrons sont échangées, donc
    $ m = M_ce("Zn") Q/(2 cal(F)) = #num("65.4") times #num("60e-3")/(2 times #num("96500")) = #qty(calc.round(65.4 * Q / (2 * 96500) * 1e6), "ug") $
]
