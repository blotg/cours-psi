#import "@local/prepa:0.1.1": *
#import "schémas.typ": source, tension

#show: entrainement.with(
    numéro: "20.4",
    titre: "Relations entre les grandeurs d'entrée et de sortie",
    durée: 2,
)

#let montage = circuit(length: 0.8cm, {
    import zap: *
    transformateur("transfo", (0, 0))
    source(-5, $e$)
    resistor("R1", (-5, 1), (-3, 1), label: (content: $R_1$, distance: 4pt))
    fil((-3, 1), "transfo.P+", i: $i_1$)
    wire((-5, -1), "transfo.P-")
    resistor("R2", (3.2, 1), (3.2, -1), label: (content: $R_2$, distance: 4pt))
    fil((3.2, 1), "transfo.S+", i: $i_2$)
    wire("transfo.S-", (3.2, -1))
    tension((-2.5, -0.8), (-2.5, 0.8), $u_1$)
    tension((2.5, -0.8), (2.5, 0.8), $u_2$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    [
        On considère le montage ci-contre.

        Les relations suivantes sont-elles vraies ou fausses ?
    ],
    montage,
)

#set par(justify: false)
#grid(
    columns: (1fr, 1.1fr, 1fr),
    column-gutter: 1.5em,
    row-gutter: 0.75em,
    question(réponse: [Vraie])[$u_1 = e - R_1 i_1$][
        Vraie, d'après la loi des mailles au primaire.
    ],
    question(réponse: [Fausse])[$u_2 = m e - m^2 R_1 i_2$][
        Fausse. Vu du secondaire, le primaire est une source $m e$ en série avec $m^2 R_1$, mais $i_2$ est en convention récepteur pour cette source : $u_2 = m e + m^2 R_1 i_2$.
    ],
    question(réponse: [Vraie])[$u_1 = R_2/m^2 i_1$][
        Vraie. Vu du primaire, le secondaire est une résistance $R_2/m^2$.
    ],

    question(réponse: [Fausse])[$u_2 = m e + m^2 R_2 i_2$][
        Fausse. La loi d'Ohm donne $u_2 = -R_2 i_2$, et le primaire vu du secondaire donne $u_2 = m e + m^2 R_1 i_2$.
    ],
    question(réponse: [Fausse])[$i_2 = (m e)/(R_2 + m^2 R_1)$][
        Fausse. La loi des mailles donne $m e + m^2 R_1 i_2 + R_2 i_2 = 0$, donc $i_2 = -(m e)/(R_2 + m^2 R_1)$.
    ],
    question(réponse: [Vraie])[$i_1 = e/(R_1 + R_2\/m^2)$][
        Vraie. La loi des mailles donne $e = R_1 i_1 + R_2/m^2 i_1$.
    ],
)
