#import "@local/prepa:0.1.1": *
#import "schémas.typ": accolade, contour, rouge, vert

#show: entrainement.with(
    numéro: "27.11",
    titre: "Effectuer un bilan de masse sur un système fermé et mobile",
    durée: 1,
)

#let système-fermé = canvas(length: 0.8cm, {
    import cetz.draw: *
    line((0, 3.2), (3.4, 3.2), (3.4, 0.7), (4.8, 0.7), stroke: 1.2pt)
    line((0, 2.5), (1.4, 2.5), (1.4, 0), (4.8, 0), stroke: 1.2pt)
    rect((1.53, 0.13), (3.27, 3.07), ..contour(rouge))
    rect((0.15, 2.63), (1.4, 3.07), ..contour(vert))
    rect((3.4, 0.13), (4.65, 0.57), ..contour(vert))
    content((0.78, 2.85), text(vert, 9pt)[(1)])
    content((4.03, 0.35), text(vert, 9pt)[(2)])
    content((2.4, 1.6), text(rouge)[(S)])
    accolade((0.15, 3.35), (3.27, 3.35))[$("S"^*)$ à $t$]
    accolade((1.53, -0.15), (4.65, -0.15), dessous: true)[$("S"^*)$ à $t + dd(t)$]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On définit le système $("S"^*)$ fermé et mobile constitué :
        - de (S) et de la masse $dd(m_1)$ qui y entre, à l'instant $t$ ;
        - de (S) et de la masse $dd(m_2)$ qui en sort, à l'instant $t + dd(t)$.
        On note $m(t)$ la masse de (S) à l'instant $t$.

        #question(réponse: auto)[
            Exprimer la masse de fluide $m^*(t)$ de $("S"^*)$ en fonction de $m(t)$ et $dd(m_1)$.
        ][
            $m^*(t) = m(t) + dd(m_1)$
        ]

        #question(réponse: auto)[
            Exprimer la masse de fluide $m^*(t + dd(t))$ de $("S"^*)$ en fonction de $m(t + dd(t))$ et $dd(m_2)$.
        ][
            $m^*(t + dd(t)) = m(t + dd(t)) + dd(m_2)$
        ]

        #question(réponse: [$dd(m^*) = 0$])[
            Exprimer la variation de masse $dd(m^*)$ de $("S"^*)$.
        ][
            Le système $("S"^*)$ est fermé, sa masse ne varie pas : $dd(m^*) = 0$.
        ]

        #question(réponse: [$dd(m_1) = dd(m_2)$])[
            En régime stationnaire, on a $m(t) = m(t + dd(t))$. En déduire la relation entre $dd(m_1)$ et $dd(m_2)$.
        ][
            $dd(m^*) = m^*(t + dd(t)) - m^*(t) = m(t + dd(t)) + dd(m_2) - m(t) - dd(m_1) = 0$. Comme $m(t + dd(t)) = m(t)$, il reste $dd(m_1) = dd(m_2)$.
        ]
    ],
    système-fermé,
)
