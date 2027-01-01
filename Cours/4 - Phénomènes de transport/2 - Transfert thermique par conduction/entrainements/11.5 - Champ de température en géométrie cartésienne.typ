#import "@local/prepa:0.1.1": *
#import "schémas.typ": barre

#show: entrainement.with(
    numéro: "11.5",
    titre: "Champ de température en géométrie cartésienne",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie une barre homogène de section $S$, de longueur $L$, dont la surface latérale est calorifugée et dont les extrémités gauche et droite sont mises en contact thermique parfait avec des thermostats de températures respectives $T_1$ et $T_2$. On se place en coordonnées cartésiennes et on étudie le régime stationnaire.

        #question(réponse: [$T(x) = (T_2 - T_1)/L x + T_1$])[
            Le champ de température vérifie $dv(T, x, 2) = 0$. Exprimer $T(x)$.
        ][
            On intègre deux fois : $T(x) = A x + B$. Les conditions aux limites $T(0) = T_1$ et #box($T(L) = T_2$) donnent
            $ T(x) = (T_2 - T_1)/L x + T_1 $
        ]
    ],
    barre,
)

#question(réponse: [ⓑ et ⓒ])[
    Quelle(s) hypothèse(s) de l'énoncé assure(nt) que le flux thermique $Phi(x) = integral.double_S va(j_Q) dot va(dd(S))$ soit uniforme, c'est-à-dire ne dépendant pas de $x$ ?
    #choix[barre homogène][régime stationnaire][parois latérales calorifugées]
][
    Réponses ⓑ et ⓒ. En régime stationnaire et sans terme source, $va(j_Q)$ est à flux conservatif. Comme rien ne traverse les parois latérales calorifugées, le flux est le même à travers toutes les sections. L'homogénéité de la barre assure seulement que la conductivité est la même partout.
]

#question(réponse: [ⓐ])[
    En déduire le flux thermique $Phi(x)$ traversant une section $S$ de barre située à l'abscisse $x$.
    #choix[$(lambda S)/L (T_1 - T_2)$][$(lambda S)/L (T_2 - T_1)$][$(lambda L)/S (T_1 - T_2)$][$(lambda L)/S (T_2 - T_1)$]
][
    Réponse ⓐ. $Phi(x) = j_Q S = -lambda S dv(T, x) = (lambda S)/L (T_1 - T_2)$
]
