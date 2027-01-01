#import "@local/prepa:0.1.1": *
#import "schémas.typ": contour, rouge

#show: entrainement.with(
    numéro: "27.10",
    titre: "Effectuer un bilan de masse sur un système ouvert et fixe",
    durée: 1,
)

#let système-ouvert = canvas(length: 0.8cm, {
    import cetz.draw: *
    line((0, 2.5), (3, 2.5), (3, 0.5), (4, 0.5), stroke: 1.2pt)
    line((0, 2), (1, 2), (1, 0), (4, 0), stroke: 1.2pt)
    rect((1.09, 0.09), (2.91, 2.41), ..contour(rouge))
    content((0.5, 2.25))[(1)]
    content((3.5, 0.25))[(2)]
    content((2, 1.25), text(rouge)[(S)])
})

#set par(justify: false)
#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Soit (S) une surface de contrôle, délimitant un système ouvert et fixe de masse $m$. Un fluide s'écoule à travers, depuis la canalisation d'entrée (1) jusqu'à la canalisation de sortie (2).

        #question(réponse: auto)[
            Exprimer la masse de fluide $dd(m_1)$ qui entre dans (S) pendant la durée élémentaire $dd(t)$, à l'aide du débit massique entrant $D_(m 1)$.
        ][
            $dd(m_1) = D_(m 1) dd(t)$
        ]

        #question(réponse: auto)[
            Exprimer la masse de fluide $dd(m_2)$ qui sort de (S) pendant la durée élémentaire $dd(t)$, à l'aide du débit massique sortant $D_(m 2)$.
        ][
            $dd(m_2) = D_(m 2) dd(t)$
        ]
    ],
    système-ouvert,
)

#question(réponse: [$dd(m) = dd(m_1) - dd(m_2)$])[
    Exprimer la variation de masse $dd(m)$ de (S) en fonction de $dd(m_1)$ et $dd(m_2)$.
][
    La masse entrante est comptée positivement, la masse sortante négativement : $dd(m) = dd(m_1) - dd(m_2)$.
]

#question(réponse: [$D_(m 1) = D_(m 2)$])[
    En régime stationnaire, on a $dd(m) = 0$. En déduire la relation entre $D_(m 1)$ et $D_(m 2)$.
][
    $dd(m_1) = dd(m_2)$, donc $D_(m 1) = D_(m 2)$.
]
