#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.1",
    titre: "Dans un calorimètre",
    durée: 1,
)

Un système $S_1$ est constitué d'un vase parfaitement calorifugé contenant initialement une masse $m_1$ d'eau à la température $T_1 = #quan[20 °C]$. On y ajoute ensuite une masse $m_2$ d'eau à la température $T_2 = #quan[80 °C]$ (système $S_2$). On attend que l'équilibre thermique soit réalisé. Quel est le signe du transfert thermique reçu par le système :

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [Positif])[$S_1$ ?][
        Positif : $S_1$, plus froid, reçoit de la chaleur de $S_2$.
    ],
    question(réponse: [Négatif])[$S_2$ ?][
        Négatif : $S_2$ cède de la chaleur à $S_1$.
    ],
    question(réponse: [Nul])[$S_1 union S_2$ ?][
        Nul : l'ensemble est calorifugé.
    ],
)
