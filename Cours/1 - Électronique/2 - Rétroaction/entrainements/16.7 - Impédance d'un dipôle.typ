#import "@local/prepa:0.1.1": *
#import "schémas.typ": dipôle-ALI

#show: entrainement.with(
    numéro: "16.7",
    titre: "Impédance d'un dipôle",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère le montage suivant dans lequel l'ALI est idéal et fonctionne en régime linéaire. On se place en régime sinusoïdal forcé de pulsation $omega$.

        #question(réponse: [$i_"e" + i_C + i_2 = 0$])[
            Exprimer la loi des nœuds au point A en fonction des courants donnés sur le schéma.
        ][
            // Cahier : justifié par la nullité des courants de polarisation, qui
            // n'interviennent pas en A.
            Les trois courants arrivent en A, donc $i_"e" + i_C + i_2 = 0$.
        ]

        #question(réponse: [$i_C + i_1 = 0$])[
            Exprimer la loi des nœuds au point C en fonction des courants donnés sur le schéma.
        ][
            Le courant d'entrée $i_+$ de l'ALI idéal est nul, donc $i_C + i_1 = 0$.
        ]

        #question(réponse: [$-i_"e" + (v_"e" - V_"B")/R_2 + j omega C_1 (v_"e" - V_"C") = 0$])[
            En écrivant la loi d'Ohm en notation complexe sur $R_2$ et $C_1$, en déduire une relation entre $v_"e"$, $V_"B"$, $V_"C"$, $i_"e"$, $C_1$, $R_2$ et $omega$.
        ][
            $i_2 = (V_"B" - v_"e")/R_2$ et $i_C = j omega C_1 (V_"C" - v_"e")$. La loi des nœuds en A devient
            $ -i_"e" + (v_"e" - V_"B")/R_2 + j omega C_1 (v_"e" - V_"C") = 0 $
        ]
    ],
    dipôle-ALI(courants: true),
)

On cherche désormais à établir l'expression de l'impédance d'entrée du montage. Pour cela, il faut simplifier l'équation obtenue.

#question(réponse: [ⓑ et ⓓ])[
    Quelle(s) relation(s) supplémentaire(s) est-il alors intéressant d'utiliser ?
    #choix[La loi des nœuds en B][La loi des nœuds en C][$V_"B" = v_"s"$][$V_"B" = V_"C"$]
][
    Réponses ⓑ et ⓓ. La loi des nœuds en C relie $V_"C"$ à $v_"e"$, et $V_"B" = V_"C"$ car l'ALI idéal fonctionne en régime linéaire. La tension de sortie $v_"s"$ n'est pas connue, ce qui élimine ⓒ, et la loi des nœuds en B n'est pas utile (cf. question suivante).
]

#question(réponse: [ⓒ])[
    Pourquoi n'est-il pas intéressant d'écrire la loi des nœuds en B ?
    #choix[Le point B est relié à la borne $minus.o$.][Le courant $i_3$ est nul.][Le courant $i_3$ est inconnu.]
][
    Réponse ⓒ. $i_3$ va vers la sortie de l'ALI, dont l'intensité est inconnue.
]
