#import "@local/prepa:0.1.1": *
#import "schémas.typ": caractéristique, comparateur-hystérésis

#show: entrainement.with(
    numéro: "17.7",
    titre: "Condition de basculement (II)",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère le montage comparateur à hystérésis à double seuil. On rappelle que la saturation haute d'un ALI est caractérisée par un potentiel de sortie $s = V_"sat"$ et une entrée différentielle #box($epsilon = v_+ - v_- > 0$). De même, la saturation basse d'un ALI est caractérisée par un potentiel de sortie $s = -V_"sat"$ et une entrée différentielle #box($epsilon = v_+ - v_- < 0$).

        #question(réponse: [$display(v_+ = (R' e + R s)/(R + R'))$])[Exprimer $v_+$ en fonction de $R$, $R'$, $s$ et $e$.][
            Un pont diviseur de tension donne $v_+ - e = R/(R + R') (s - e)$, soit $display(v_+ = (R' e + R s)/(R + R'))$.
        ]
    ],
    comparateur-hystérésis(référence: $v_"réf"$),
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    align: horizon,
    [
        #question(réponse: [$e > v_"réf" (R + R')/R' - V_"sat" R/R'$])[En saturation haute, quelle relation lie les paramètres $R$, $R'$, $e$, $V_"sat"$ et $v_"réf"$ ?][
            $s = V_"sat"$ et l'entrée différentielle est positive, donc $(R' e + R V_"sat")/(R + R') - v_"réf" > 0$, soit
            $ e > v_"réf" (R + R')/R' - V_"sat" R/R' $
        ]

        #question(réponse: [$e < v_"réf" (R + R')/R' + V_"sat" R/R'$])[En saturation basse, quelle relation lie les paramètres $R$, $R'$, $e$, $V_"sat"$ et $v_"réf"$ ?][
            $s = -V_"sat"$ et l'entrée différentielle est négative, donc $(R' e - R V_"sat")/(R + R') - v_"réf" < 0$, soit
            $ e < v_"réf" (R + R')/R' + V_"sat" R/R' $
        ]

        #question(réponse: [ⓑ])[Laquelle des deux caractéristiques ci-contre correspond à celle du montage comparateur à hystérésis à double seuil ?][
            Réponse ⓑ. Le basculement n'a pas lieu pour la même valeur de $e$ selon que la sortie est en saturation haute ou basse. La caractéristique ⓐ est celle d'un comparateur simple.
        ]
    ],
    grid(
        columns: 2,
        column-gutter: 1.5em,
        caractéristique(nom: [ⓐ]), caractéristique(seuils: (-0.35, 0.7), nom: [ⓑ]),
    ),
)
