#import "@local/prepa:0.1.1": *
#import "schémas.typ": surface-fermée

#show: entrainement.with(
    numéro: "10.15",
    titre: "Équation de diffusion : cas général",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère un volume $V$ et la surface fermée $S$ qui l'entoure, orientée localement selon la normale sortante.

        #question(réponse: [$N(t) = integral.triple_V n("M", t) dd(tau)$])[
            Exprimer le nombre de particules dans le volume $V$ à l'instant $t$ sous la forme d'une intégrale volumique.
        ][
            Le nombre de particules dans le volume $dd(tau)$ est $n("M", t) dd(tau)$, donc $N(t) = integral.triple_V n("M", t) dd(tau)$.
        ]

        #question(réponse: [$dd(N) = (integral.triple_V pdv(n, t) dd(tau)) times dd(t)$])[
            En déduire la variation $dd(N)$ du nombre de particules présentes dans le volume $V$ entre $t$ et $t+dd(t)$.
        ][
            $ dd(N) = integral.triple_V n("M", t+dd(t)) dd(tau) - integral.triple_V n("M", t) dd(tau) = (integral.triple_V pdv(n, t) dd(tau)) times dd(t) $
        ]

        #question(réponse: [ⓒ])[
            Exprimer le nombre de particules quittant le volume $V$ entre $t$ et $t+dd(t)$ :
            #choix(colonnes: 2)[$j("P", t) S times dd(t)$][$integral.surf_S va(j)("P", t) dot va(dd(S))$][$integral.surf_S va(j)("P", t) dot va(dd(S)) times dd(t)$][$va(j)("P", t) dot integral.surf_S va(dd(S)) times dd(t)$]
        ][
            Réponse ⓒ. Il faut intégrer le flux élémentaire sur toute la surface fermée.
        ]
    ],
    surface-fermée(intérieur: true),
)

On note $n_"prod" ("M", t)$ le nombre de particules produites par unité de temps et par unité de volume.

#question(réponse: [ⓓ])[
    Exprimer le nombre de particules créées dans le volume $V$ entre $t$ et $t+dd(t)$ :
    #choix[$integral.triple_V n_"prod" ("M", t) dd(tau)$][$n_"prod" ("M", t) V$][$n_"prod" ("M", t) V dd(t)$][$(integral.triple_V n_"prod" ("M", t) dd(tau)) times dd(t)$]
][
    Réponse ⓓ. Attention : $n_"prod" ("M", t)$ n'est pas forcément uniforme.
]

#question(réponse: [ⓐ])[
    Exprimer le bilan du nombre de particules présentes dans $V$ entre $t$ et $t+dd(t)$ :
    #choix[$integral.triple_V pdv(n, t) dd(tau) = -integral.surf_S va(j)("P", t) dot va(dd(S)) + integral.triple_V n_"prod" ("M", t) dd(tau)$][$integral.triple_V pdv(n, t) dd(tau) = +integral.surf_S va(j)("P", t) dot va(dd(S)) + integral.triple_V n_"prod" ("M", t) dd(tau)$]
][
    Réponse ⓐ. Les particules quittant le volume $V$ constituent une perte pour le système.
]

On rappelle que $integral.surf_S va(j)("P", t) dot va(dd(S)) = integral.triple_V div va(j)("M", t) dd(tau)$ et que $va(j)("M", t) = -D grad n ("M", t)$.

#question(réponse: [ⓑ])[
    L'équation de diffusion s'écrit donc :
    #choix[$pdv(n, t) = -D Delta n + n_"prod" ("M", t)$][$pdv(n, t) = D Delta n + n_"prod" ("M", t)$]
][
    Réponse ⓑ. Le bilan est vrai pour tout volume $V$, donc $pdv(n, t) = -div va(j) + n_"prod"$, avec $-div va(j) = D div (grad n) = D Delta n$.
]
