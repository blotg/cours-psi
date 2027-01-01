#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.11",
    titre: "Vie et mort de bactéries",
    durée: 1,
    lettres: false,
)

La population de bactéries dans une culture atteint un équilibre résultant de la compétition de deux phénomènes opposés :
- la division cellulaire (elles se divisent en deux), de temps caractéristique $T_1$, qui accroit la population ;
- la mort des bactéries, de temps caractéristique $T_2$, qui diminue cette population.
Dans un milieu homogène où la densité de bactéries est indépendante de la position, la densité de celles-ci peut se modéliser par une équation de la forme
$ dv(n, t) = n/T_1 - n^2/(n_c T_2) $
où $n_c$ est une constante.

#question(réponse: [$n = n_c T_2/T_1$])[
    Quelle est la densité (non nulle) de bactéries en régime stationnaire ?
][
    En régime stationnaire, $dv(n, t) = 0$, donc $n/T_1 = n^2/(n_c T_2)$. La solution non nulle est $n = n_c T_2/T_1$.
]
