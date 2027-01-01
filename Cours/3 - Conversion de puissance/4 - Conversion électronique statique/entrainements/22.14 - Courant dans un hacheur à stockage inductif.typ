#import "@local/prepa:0.1.1": *
#import "schémas.typ": stockage-inductif

// Le cahier écrit « hacheur à couplage inductif » (cf. 22.6).
#show: entrainement.with(
    numéro: "22.14",
    titre: "Courant dans un hacheur à stockage inductif",
    durée: 3,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On s'intéresse au circuit ci-contre. L'interrupteur $K_1$ (respectivement $K_2$) est fermé (respectivement ouvert) entre $0$ et $alpha T$ et ouvert (respectivement fermé) entre $alpha T$ et $T$. Les tensions $E$ et $E'$ sont positives.

        #question(réponse: [$L dv(i, t) = E$])[
            Déterminer l'équation différentielle vérifiée par $i(t)$ entre $0$ et $alpha T$.
        ][
            Entre $0$ et $alpha T$, on a $u_L = E$, donc $L dv(i, t) = E$.
        ]

        #question(réponse: [$i(t) = E/L t + C$])[
            En résolvant l'équation différentielle, déterminer $i(t)$ entre $0$ et $alpha T$. _On ne cherchera pas à déterminer la constante d'intégration._
        ][
            On a $dv(i, t) = E/L$, d'où $i(t) = E/L t + C$.
        ]
    ],
    stockage-inductif(),
)

#question(réponse: [$L dv(i, t) = -E'$])[
    Déterminer l'équation différentielle vérifiée par $i(t)$ entre $alpha T$ et $T$.
][
    Entre $alpha T$ et $T$, on a $u_L = -E'$, donc $L dv(i, t) = -E'$.
]

#question(réponse: [$i(t) = -E'/L t + C'$])[
    En résolvant l'équation différentielle, déterminer $i(t)$ entre $alpha T$ et $T$. _On ne cherchera pas à déterminer la constante d'intégration._
][
    On a $dv(i, t) = -E'/L$, d'où $i(t) = -E'/L t + C'$.
]

#question(réponse: [$Delta i = (alpha E T)/L$])[
    Déterminer l'ondulation du courant $Delta i = i_"max" - i_"min"$ en fonction de $E$, $alpha$, $L$ et $T$.
][
    Le courant croît entre $0$ et $alpha T$, puis décroît, donc
    $ Delta i = i(alpha T) - i(0) = E/L alpha T + C - C = (alpha E T)/L $
]
