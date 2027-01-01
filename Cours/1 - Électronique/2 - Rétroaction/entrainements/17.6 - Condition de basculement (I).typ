#import "@local/prepa:0.1.1": *
#import "schémas.typ": caractéristique, comparateur-simple

#show: entrainement.with(
    numéro: "17.6",
    titre: "Condition de basculement (I)",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère le montage comparateur simple.

        On rappelle que la saturation haute d'un ALI est caractérisée par un potentiel de sortie $s = V_"sat"$ et une entrée différentielle $epsilon = v_+ - v_-$ positive. De même, la saturation basse d'un ALI est caractérisée par un potentiel de sortie $s = -V_"sat"$ et une entrée différentielle $epsilon$ négative.

        #question(réponse: [$v_+ = e$])[Exprimer $v_+$ en fonction de $e$.][
            L'entrée $e$ est directement reliée à l'entrée non-inverseuse : $v_+ = e$.
        ]
    ],
    comparateur-simple,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    align: horizon,
    [
        #question(réponse: [$e > 0$])[En saturation haute, quelle condition sur $e$ assure de rester dans cet état de saturation ?][
            L'entrée différentielle $epsilon = v_+ - v_- = e$ doit rester positive : $e > 0$.
        ]

        #question(réponse: [$e < 0$])[En saturation basse, quelle condition sur $e$ assure de rester dans cet état de saturation ?][
            L'entrée différentielle $epsilon = e$ doit rester négative : $e < 0$.
        ]

        #question(réponse: [ⓐ])[Laquelle des deux caractéristiques ci-contre correspond à celle du montage comparateur simple ?][
            Réponse ⓐ. La sortie bascule pour une seule valeur de $e$, $e = 0$. La caractéristique ⓑ est celle d'un comparateur à hystérésis.
        ]
    ],
    grid(
        columns: 2,
        column-gutter: 1.5em,
        caractéristique(nom: [ⓐ]), caractéristique(seuils: (-0.35, 0.7), nom: [ⓑ]),
    ),
)
