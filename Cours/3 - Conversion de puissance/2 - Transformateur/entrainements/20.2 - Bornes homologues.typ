#import "@local/prepa:0.1.1": *
#import "schémas.typ": tension

#show: entrainement.with(
    numéro: "20.2",
    titre: "Bornes homologues",
    durée: 1,
)

// Les fils des courants sont tracés dans le sens de leur flèche.
#let schéma(i1, u2, ..bornes) = circuit(length: 0.8cm, {
    import zap: *
    transformateur("transfo", (0, 0), ..bornes)
    fil(..i1, i: $i_1$)
    fil("transfo.S+", (2.7, 1), i: $i_2$)
    wire((-2.7, -1), "transfo.P-")
    wire("transfo.S-", (2.7, -1))
    for (nom, x, y) in (("A", -2.7, 1), ("B", -2.7, -1), ("C", 2.7, 1), ("D", 2.7, -1)) { node(nom, (x, y)) }
    tension((-2.7, -0.8), (-2.7, 0.8), $u_1$)
    tension(..u2, $u_2$, ancre: "west")
})

Exprimer les rapports suivants en fonction du rapport de transformation $m$.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 2em,
    [
        Pour ce premier schéma :
        #align(center, schéma(
            ((-2.7, 1), "transfo.P+"),
            ((2.7, -0.8), (2.7, 0.8)),
            borne-homologue-primaire-inversée: true,
        ))
        #grid(
            columns: (1fr, 1fr),
            column-gutter: 1em,
            question(réponse: [$u_2/u_1 = -m$])[$display(u_2/u_1)$][
                $u_2$ est dirigée vers la borne homologue, mais pas $u_1$ : $u_2/u_1 = -m$.
            ],
            question(réponse: [$i_2/i_1 = -1/m$])[$display(i_2/i_1)$][
                Ni $i_1$ ni $i_2$ ne sont dirigés vers les bornes homologues : $i_2/i_1 = -1/m$.
            ],
        )
    ],
    [
        De même pour cet autre schéma :
        #align(center, schéma(
            ("transfo.P+", (-2.7, 1)),
            ((2.7, 0.8), (2.7, -0.8)),
            borne-homologue-secondaire-inversée: true,
        ))
        #grid(
            columns: (1fr, 1fr),
            column-gutter: 1em,
            question(réponse: [$u_2/u_1 = m$])[$display(u_2/u_1)$][
                $u_1$ et $u_2$ sont dirigées vers les bornes homologues : $u_2/u_1 = m$.
            ],
            question(réponse: [$i_2/i_1 = 1/m$])[$display(i_2/i_1)$][
                $i_2$ entre par le bas, donc par la borne homologue, mais pas $i_1$ : $i_2/i_1 = 1/m$.
            ],
        )
    ],
)
