#import "@local/prepa:0.1.1": *
#import "schémas.typ": dipôle-ALI

#show: entrainement.with(
    numéro: "16.13",
    titre: "Impédance d'un dipôle",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On revient de nouveau sur le montage ci-contre où l'ALI est idéal et fonctionne en régime linéaire. On donne l'expression de l'impédance d'entrée du dipôle :
        $ underline(Z)(omega) = R_2 (1 + j R_1 C_1 omega)/(1 + j R_2 C_1 omega) $

        #question(réponse: [La résistance $R_2$])[
            À quel dipôle le montage est-il équivalent à basses fréquences ?
        ][
            Quand $omega -> 0$, $underline(Z) -> R_2$ : le montage est équivalent à la résistance $R_2$.
        ]

        #question(réponse: [La résistance $R_1$])[
            À quel dipôle le montage est-il équivalent à hautes fréquences ?
        ][
            Quand $omega -> +infinity$, $display(underline(Z) -> R_2 (j R_1 C_1 omega)/(j R_2 C_1 omega) = R_1)$ : le montage est équivalent à la résistance $R_1$.
        ]

        #question(réponse: [$display(omega_1 = 1/(R_1 C_1))$ et $display(omega_2 = 1/(R_2 C_1))$])[
            On peut mettre en évidence deux pulsations caractéristiques $omega_1$ et $omega_2$ dans cette impédance. Donner leurs expressions en fonction de $R_1$, $R_2$ et $C_1$.
        ][
            L'impédance peut se mettre sous la forme $display(underline(Z)(omega) = R_2 (1 + j omega/omega_1)/(1 + j omega/omega_2))$ avec $display(omega_1 = 1/(R_1 C_1))$ et $display(omega_2 = 1/(R_2 C_1))$.
        ]
    ],
    dipôle-ALI(),
)

On considère que $R_1$ et $R_2$ sont telles que $omega_1 << omega_2$.

#question(réponse: [ⓐ])[
    À quel dipôle le montage est-il équivalent à pulsations intermédiaires ($omega_1 < omega << omega_2$) ?
    #choix(colonnes: 2)[une résistance et une bobine en série][une résistance et un condensateur en parallèle][une résistance et un condensateur en série][une résistance]
][
    Réponse ⓐ. Comme $omega << omega_2$, l'impédance devient $underline(Z)(omega) = R_2 (1 + j R_1 C_1 omega) = R_2 + j R_1 R_2 C_1 omega$. C'est celle d'une résistance $R_2$ en série avec une bobine d'inductance $R_1 R_2 C_1$.
]
