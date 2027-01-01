#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.2",
    titre: "Forces volumiques",
    durée: 2,
    lettres: false,
)

Une force volumique se définit par la relation $va(f)_"vol" = dv(va(f), tau)$, où $va(dd(f))$ est la force agissant sur le volume $dd(tau)$.

On considère : $va(j)$ le vecteur densité volumique de courant (on a $i = integral.double_S va(j) dot va(dd(S))$) ; $mu$ la masse volumique ; $rho$ la densité volumique de charge ; $sigma$ la densité surfacique de charge ; $P$ la pression.

#question(réponse: [ⓒ])[
    Quelle(s) expression(s) ne correspond(ent) pas à une force volumique ? _Vous aurez le souci de vérifier l'homogénéité des relations écrites._
    #choix[$mu va(g)$][$rho (va(E) + va(v) and va(B))$][$va(j) and va(E)$][$va(j) and va(B)$][$-grad P$]
][
    Réponse ⓒ. On compare chaque expression à une force divisée par un volume :
    - ⓐ : c'est le poids $m va(g)$ divisé par le volume.
    - ⓑ : la force de Lorentz est $q(va(E) + va(v) and va(B))$ et $rho$ est une charge divisée par un volume.
    - ⓒ : $q va(E)$ est une force et $j$ est une charge divisée par une durée et par une surface. Donc $va(j) and va(E)$ est homogène à une force divisée par une durée et par une surface, et non à une force volumique.
    - ⓓ : $j$ est aussi homogène à $rho v$, donc $va(j) and va(B)$ est homogène à $rho va(v) and va(B)$, qui est une force volumique d'après ⓑ.
    - ⓔ : une pression est une force divisée par une surface ; son gradient est donc une force divisée par un volume.
]
