#import "@local/prepa:0.1.1": *
#import "schémas.typ": tranche

#show: entrainement.with(
    numéro: "11.15",
    titre: "En présence de source",
    durée: 2,
)

// Cahier : dérivée droite dT/dx, alors que T dépend de x et de t.
#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On se place dans le cas d'une diffusion unidimensionnelle telle que les isothermes sont des plans $x = "cste"$. On a alors : $va(j_Q) = -lambda pdv(T, x) ex$. On étudie un élément de volume du conducteur thermique de section $S$, et compris entre $x$ et $x+dd(x)$.

        Le conducteur thermique est le siège d'une production algébrique volumique d'énergie de puissance $p_"prod"$ (effet Joule, réaction chimique, etc.).

        #question(réponse: [$dd(U) = mu c pdv(T, t) S dd(x) dd(t)$])[
            Donner l'expression de la variation d'énergie interne $dd(U)$ de la tranche $dd(x)$ du conducteur entre les instants $t$ et $t+dd(t)$.
        ][
            La tranche est assez fine pour considérer sa température uniforme. D'après la première loi de Joule, $U(t) = mu S dd(x) c T(x, t) + "cste"$, donc
            $ dd(U) = U(t+dd(t)) - U(t) = mu c pdv(T, t) S dd(x) dd(t) $
        ]
    ],
    tranche,
)

#question(réponse: [$delta Q = lambda pdv(T, x, 2) S dd(x) dd(t)$])[
    Exprimer le transfert thermique algébriquement reçu par la tranche dû aux transferts conductifs.
][
    La tranche reçoit $j_Q (x, t) S dd(t)$ en $x$ et $-j_Q (x+dd(x), t) S dd(t)$ en $x+dd(x)$, donc
    $ delta Q = (j_Q (x, t) - j_Q (x+dd(x), t)) S dd(t) = -pdv(j_Q, x) S dd(x) dd(t) = lambda pdv(T, x, 2) S dd(x) dd(t) $
]

#question(réponse: [$p_"prod" S dd(x) dd(t)$])[
    Donner l'expression de l'énergie produite dans la tranche entre $t$ et $t+dd(t)$.
][
    La tranche a pour volume $S dd(x)$, donc l'énergie produite est $p_"prod" S dd(x) dd(t)$.
]

#question(réponse: [$mu c pdv(T, t) = lambda pdv(T, x, 2) + p_"prod"$])[
    En déduire l'équation aux dérivées partielles vérifiée par $T$.
][
    Le bilan d'énergie s'écrit $mu c pdv(T, t) S dd(x) dd(t) = lambda pdv(T, x, 2) S dd(x) dd(t) + p_"prod" S dd(x) dd(t)$. On simplifie :
    $ mu c pdv(T, t) = lambda pdv(T, x, 2) + p_"prod" $
]
