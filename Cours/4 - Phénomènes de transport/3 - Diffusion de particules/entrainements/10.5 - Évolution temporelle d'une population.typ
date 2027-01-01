#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.5",
    titre: "Évolution temporelle d'une population",
    durée: 2,
)

Dans un milieu homogène, la densité volumique de bactéries $n(t)$ peut être modélisée par l'équation différentielle
$ dv(n, t) = n/T - n^2/(n_c T) $
où $n_c$ et $T$ sont des constantes strictement positives. Initialement, on a $n(t=0) = n_0$ avec $0 < n_0 < n_c$. Dans ces conditions, à tout instant, on a $n(t) < n_c$. Par ailleurs, la séparation des variables permet d'écrire :
$ integral_0^t dd(t)/T = t/T = integral_(n_0)^(n(t)) (n_c dd(n))/(n(n_c - n)) $

#question(réponse: [$(A, B) = (1, 1)$])[
    Déterminer le couple $(A, B)$ assurant l'égalité $n_c/(n(n_c - n)) = A/n + B/(n_c - n)$.
][
    On met les deux termes au même dénominateur :
    $ A/n + B/(n_c - n) = (A(n_c - n) + B n)/(n(n_c - n)) = (A n_c + (B-A) n)/(n(n_c - n)) $
    L'égalité est vérifiée pour tout $n$ si $A = 1$ et $B - A = 0$, donc $(A, B) = (1, 1)$.
]

#question(réponse: [$n(t) = n_c/(1 + (n_c/n_0 - 1) exp(-t/T))$])[
    En déduire l'expression de $n(t)$.
][
    $
        t/T & = integral_(n_0)^(n(t)) dd(n)/n + integral_(n_0)^(n(t)) dd(n)/(n_c - n) = ln(n(t)/n_0) - ln((n_c - n(t))/(n_c - n_0)) \
            & = ln((n(t) (n_c - n_0))/(n_0 (n_c - n(t)))) = ln((n_c/n_0 - 1)/(n_c/n(t) - 1))
    $
    On isole $n(t)$ : $n_c/n(t) - 1 = (n_c/n_0 - 1) exp(-t/T)$, donc
    $ n(t) = n_c/(1 + (n_c/n_0 - 1) exp(-t/T)) $
]
