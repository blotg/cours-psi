#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.16",
    titre: "Avec le théorème de Gauss",
    durée: 2,
)

Une distribution volumique, de densité volumique de charge inconnue, crée un champ électrique dont l'expression en coordonnées sphériques est
$ va(E)("M") = E(r) er = q/(4 pi epsilon_0) 1/r^2 (1 + r/a) upright(e)^(-r slash a) er $
où $q$ et $a$ sont des constantes positives.

#question(réponse: [$phi.alt(va(E)) = 4 pi r^2 E(r)$])[
    Exprimer le flux $phi.alt(va(E))$ du champ électrique à travers une sphère de rayon $r$ en fonction de $E(r)$ et $r$.
][
    Le champ est radial et sa norme est la même en tout point de la sphère : $phi.alt(va(E)) = integral.surf_S va(E) dot va(dd(S)) = 4 pi r^2 E(r)$.
]

#question(réponse: [ⓒ])[
    Exprimer la charge $Q = epsilon_0 phi.alt(va(E))$ (théorème de Gauss) située à l'intérieur de la sphère de rayon $r$.
    #choix[$q/epsilon_0 (1 + r/a) upright(e)^(-r slash a)$][$q (a + r/a) upright(e)^(-r slash a)$][$q (1 + r/a) upright(e)^(-r slash a)$][$-q upright(e)^(-r slash a)$]
][
    Réponse ⓒ. $Q = epsilon_0 times 4 pi r^2 E(r) = q (1 + r/a) upright(e)^(-r slash a)$
]

#question(réponse: [$Q -> q$ quand $r -> 0$ et $Q -> 0$ quand $r -> +infinity$])[
    Quelles sont les valeurs limites de $Q$ pour $r -> 0$ et $r -> +infinity$ ?
][
    $Q -> q$ quand $r -> 0$ et $Q -> 0$ quand $r -> +infinity$, car l'exponentielle l'emporte sur $r slash a$. La distribution est constituée d'une charge ponctuelle $q$ en O, entourée d'un nuage dont la charge totale vaut $-q$.
]
