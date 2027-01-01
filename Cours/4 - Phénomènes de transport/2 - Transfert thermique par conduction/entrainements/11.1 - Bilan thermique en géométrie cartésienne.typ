#import "@local/prepa:0.1.1": *
#import "schémas.typ": tranche

#show: entrainement.with(
    numéro: "11.1",
    titre: "Bilan thermique en géométrie cartésienne",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On se place dans le cas d'une diffusion unidimensionnelle telle que les isothermes sont des plans $x = "cste"$. On note $S$ la section du conducteur et $ell$ le périmètre de la section.

        #question(réponse: [ⓓ])[
            Le vecteur densité de courant thermique $va(j_Q) = -lambda grad T$ a pour unité possible :
            #choix[#unit("W/m/K")][#unit("J s/m^2")][#unit("W/m^3")][#unit("W/m^2")]
        ][
            Réponse ⓓ. $lambda$ s'exprime en #unit("W/m/K") et $grad T$ en #unit("K/m"), donc $j_Q$ s'exprime en #unit("W/m^2").
        ]

        #question(réponse: [ⓑ])[
            Dans le cadre de cet entrainement, le vecteur densité de courant thermique #box($va(j_Q) = j_Q ex$) peut s'écrire :
            #choix[$va(j_Q) = -lambda pdv(T, t) ex$][$va(j_Q) = -lambda pdv(T, x) ex$]
        ][
            Réponse ⓑ. $T$ ne dépend que de $x$ et de $t$, donc $grad T = pdv(T, x) ex$.
        ]
    ],
    tranche,
)

On étudie un élément de volume du conducteur thermique de section $S$, et compris entre $x$ et $x+dd(x)$.

#question(réponse: [ⓒ])[
    L'énergie interne $U(t)$ de la tranche considérée à l'instant $t$ est, où $C$ est une constante :
    #choix[$c S dd(x) T(x, t) + C$][$c S dd(t) T(x, t) + C$][$mu c S dd(x) T(x, t) + C$][$mu c S dd(t) T(x, t) + C$]
][
    Réponse ⓒ. L'énergie interne du matériau ne dépend que de sa température (première loi de Joule). La tranche est assez fine pour considérer sa température uniforme, et sa masse est $mu S dd(x)$.
]

#question(réponse: [$dd(U) = mu c pdv(T, t) S dd(x) dd(t)$])[
    En déduire la variation d'énergie interne $dd(U)$ entre $t$ et $t+dd(t)$.
][
    $ dd(U) = U(t+dd(t)) - U(t) = mu c S dd(x) (T(x, t+dd(t)) - T(x, t)) = mu c pdv(T, t) S dd(x) dd(t) $
]

On souhaite maintenant évaluer les transferts thermiques entre la tranche et l'extérieur.

#question(réponse: [ⓑ])[
    En $x$, le transfert thermique algébriquement reçu par la tranche entre $t$ et $t+dd(t)$ s'écrit :
    #choix[$-j_Q (x, t) S dd(t)$][$j_Q (x, t) S dd(t)$][$0$]
][
    Réponse ⓑ. La durée $dd(t)$ est assez courte pour considérer $va(j_Q)$ constant entre $t$ et $t+dd(t)$. En $x$, la chaleur qui va dans le sens de $ex$ entre dans la tranche : elle est comptée positivement.
]

#question(réponse: [ⓐ])[
    En $x+dd(x)$, le transfert thermique algébriquement reçu par la tranche entre $t$ et $t+dd(t)$ s'écrit :
    #choix[$-j_Q (x+dd(x), t) S dd(t)$][$j_Q (x+dd(x), t) S dd(t)$][$0$]
][
    Réponse ⓐ. En $x+dd(x)$, la chaleur qui va dans le sens de $ex$ sort de la tranche : elle est comptée négativement.
]

#question(réponse: [ⓒ])[
    Au niveau de la paroi latérale, le transfert thermique algébriquement reçu par la tranche entre $t$ et $t+dd(t)$ s'écrit, en notant $ell$ le périmètre de la section :
    #choix[$j_Q (x, t) ell dd(x) dd(t)$][$-j_Q (x, t) ell dd(x) dd(t)$][$0$][$j_Q (x+dd(x), t) ell dd(x) dd(t)$][$-j_Q (x+dd(x), t) ell dd(x) dd(t)$]
][
    Réponse ⓒ. $va(j_Q)$ est orthogonal à $va(dd(S))$ en tout point de la paroi latérale.
]

#question(réponse: [$delta Q = -pdv(j_Q, x) S dd(x) dd(t)$])[
    En déduire le transfert thermique total $delta Q$ algébriquement reçu par la tranche.
][
    $ delta Q = (j_Q (x, t) - j_Q (x+dd(x), t)) S dd(t) = -pdv(j_Q, x) S dd(x) dd(t) $
]
