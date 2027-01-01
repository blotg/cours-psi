#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.2",
    titre: "Déterminer une enthalpie standard de réaction (II)",
    durée: 2,
    sans-calculatrice: true,
)

On considère les équations de réaction (1) et (2) suivantes, dont les enthalpies standard de réaction valent respectivement $Delta_r H_1^circ = #quan[-562.6 kJ/mol]$ et $Delta_r H_2^circ = #quan[-1075.2 kJ/mol]$ :
$ (1) quad ce("H2S(g)") + 3/2 thin ce("O2(g)") = ce("H2O(l)") + ce("SO2(g)") quad "et" quad (2) quad ce("CS2(l)") + 3 thin ce("O2(g)") = ce("CO2(g)") + 2 thin ce("SO2(g)") $

On s'intéresse à l'équation de réaction :
$ (3) quad ce("CS2(l)") + 2 thin ce("H2O(l)") = ce("CO2(g)") + 2 thin ce("H2S(g)") $

_On rappelle que si une réaction (3) peut s'écrire comme combinaison linéaire de deux réactions (1) et (2) telle que #box($(3) = alpha times (1) + beta times (2)$), alors la loi de Hess s'écrit $Delta_r H_3^circ = alpha Delta_r H_1^circ + beta Delta_r H_2^circ$._

#question(réponse: [$alpha = -2$ et $beta = 1$])[
    Déterminer les valeurs de $alpha$ et $beta$ telles que $(3) = alpha times (1) + beta times (2)$.
][
    Le disulfure de carbone est du même côté dans (2) et dans (3) : $beta = 1$. Le sulfure d'hydrogène est un réactif de (1), et il en faut deux dans les produits de (3) : $alpha = -2$. On vérifie que le dioxygène et le dioxyde de soufre s'éliminent.
]

#question(réponse: [$Delta_r H_3^circ = #quan[50.0 kJ/mol]$])[
    En déduire la valeur de $Delta_r H_3^circ$, en #unit("kJ/mol").
][
    $ Delta_r H_3^circ = -2 Delta_r H_1^circ + Delta_r H_2^circ = -2 times (#num("-562.6")) + (#num("-1075.2")) = #quan[50.0 kJ/mol] $
]
