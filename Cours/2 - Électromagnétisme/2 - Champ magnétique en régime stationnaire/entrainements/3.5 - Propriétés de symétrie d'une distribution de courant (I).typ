#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.5",
    titre: "Propriétés de symétrie d'une distribution de courant (I)",
    durée: 1,
    lettres: false,
)

#let schéma = canvas(length: 0.29cm, {
    import cetz.draw: *
    quadrillage((-15, -5), (4, 8))
    solénoïde(-14, -4, 4, text(9pt)[solénoïde])
    content((-6.5, 4.6), anchor: "south", text(blue, $I$))
    line((-4, 0), (2, 0), ..trait-fléché())
    content((2, 0), anchor: "west", padding: 0.3, $x$)
    line((0, -4), (0, 6), ..trait-fléché())
    content((0, 6), anchor: "south", padding: 0.3, $y$)
    content((-0.2, -0.3), anchor: "north-east")[O]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Soit un solénoïde d'axe $(O x)$, parcouru par un courant stationnaire d'intensité $I$.

        On rappelle qu'un plan de symétrie (resp. antisymétrie) d'une distribution de courant est un plan pour lequel, de part et d'autre de celui-ci, les courants de la distribution sont répartis de manière strictement identique (resp. opposée).

        #set par(justify: false)
        #question(réponse: [ⓑ et ⓒ])[
            Parmi les propositions ci-dessous, quelles sont celles qui sont correctes ?
            #choix(colonnes: 1)[Le plan $(x O y)$ est un plan de symétrie de la distribution.][Le plan $(x O y)$ est un plan d'antisymétrie de la distribution même si le solénoïde n'est pas infiniment long.][Le plan $(x O z)$ est un plan d'antisymétrie de la distribution.][Le plan $(x O z)$ est un plan de symétrie de la distribution seulement si le solénoïde est infiniment long.]
        ][
            // Cahier : « la longueur du solénoïde n'intervient pas dans l'étude des
            // symétries », ce qui est faux pour les plans orthogonaux à l'axe.
            Réponses ⓑ et ⓒ. Les plans $(x O y)$ et $(x O z)$ contiennent l'axe du solénoïde : de part et d'autre de chacun d'eux, les courants sont répartis de manière opposée. C'est vrai quelle que soit la longueur du solénoïde. Elle n'intervient que pour les plans orthogonaux à l'axe, et pour les invariances.
        ]
    ],
    schéma,
)
