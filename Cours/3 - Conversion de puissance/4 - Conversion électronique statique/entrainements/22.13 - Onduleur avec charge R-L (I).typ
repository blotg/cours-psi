#import "@local/prepa:0.1.1": *
#import "schémas.typ": onduleur-RL

#show: entrainement.with(
    numéro: "22.13",
    titre: "Onduleur avec charge R-L (I)",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On s'intéresse au circuit ci-contre. Les interrupteurs $K_1$ et $K_3$ (respectivement $K_2$ et $K_4$) sont fermés (respectivement ouverts) entre $0$ et $T/2$ et ouverts (respectivement fermés) entre $T/2$ et $T$. La tension $E$ est continue positive.

        #question(réponse: [$L dv(i, t) + R i = -E$])[
            Quelle équation différentielle est vérifiée par $i(t)$ entre $0$ et $T/2$ ?
        ][
            Entre $0$ et $T/2$, on a $-E = u = u_L + u_R$, donc $L dv(i, t) + R i = -E$.
        ]

        #question(réponse: [$L dv(i, t) + R i = E$])[
            Quelle équation différentielle est vérifiée par $i(t)$ entre $T/2$ et $T$ ?
        ][
            Entre $T/2$ et $T$, on a $E = u = u_L + u_R$, donc $L dv(i, t) + R i = E$.
        ]
    ],
    onduleur-RL,
)
