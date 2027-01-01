#import "@local/prepa:0.1.1": *
#import "schémas.typ": surface-fermée

#show: entrainement.with(
    numéro: "10.3",
    titre: "Flux de particules à travers une surface macroscopique",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère un volume $V$ délimité par une surface fermée $S$ orientée localement au voisinage d'un point P suivant la normale sortante. On étudie le transfert de particules entre ce volume et l'extérieur.

        #question(réponse: [ⓒ])[
            Le nombre de particules quittant le volume $V$ entre $t$ et $t+dd(t)$ s'écrit :
            #choix(colonnes: 2)[$j("P", t) S times dd(t)$][$integral.surf_S va(j)("P", t) dot va(dd(S))$][$integral.surf_S va(j)("P", t) dot va(dd(S)) times dd(t)$][$va(j)("P", t) dot integral.surf_S va(dd(S)) times dd(t)$]
        ][
            Réponse ⓒ. Il faut intégrer le flux élémentaire sur toute la surface fermée, car $va(j)$ n'est a priori pas uniforme sur la surface. On multiplie ensuite ce flux, supposé constant sur un temps court, par la durée $dd(t)$.
        ]

        #question(réponse: [$-integral.surf_S va(j)("P", t) dot va(dd(S)) times dd(t)$])[
            Combien vaut la variation du nombre de particules situées dans $V$ pendant $dd(t)$ due aux échanges avec l'extérieur ?
        ][
            Les particules quittant le volume constituent une perte : la variation vaut $-integral.surf_S va(j)("P", t) dot va(dd(S)) times dd(t)$.
        ]
    ],
    surface-fermée(),
)
