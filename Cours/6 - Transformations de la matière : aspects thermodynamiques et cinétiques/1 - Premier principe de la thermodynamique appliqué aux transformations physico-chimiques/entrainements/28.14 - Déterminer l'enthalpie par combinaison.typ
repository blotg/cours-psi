#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.14",
    titre: "Déterminer l'enthalpie par combinaison",
    durée: 1,
)

// Cahier : O2(aq) dans les trois équations, avec ΔrH₁° = -191 kJ/mol, qui vaut pour
// O2(g), et ΔrH₂° = -282 kJ/mol, d'où -182 kJ/mol.
On considère les équations de réaction (1) et (2) suivantes, dont les enthalpies standard de réaction valent respectivement $Delta_r H_1^circ = #quan[-191 kJ/mol]$ et $Delta_r H_2^circ = #quan[-286 kJ/mol]$ :
$ (1) quad ce("H2(g)") + ce("O2(g)") = ce("H2O2(aq)") quad "et" quad (2) quad ce("H2(g)") + 1/2 thin ce("O2(g)") = ce("H2O(l)") $

On s'intéresse à la réaction de dismutation du peroxyde d'hydrogène, notée (3) :
$ (3) quad 2 thin ce("H2O2(aq)") = ce("O2(g)") + 2 thin ce("H2O(l)") $

_On rappelle que si une réaction (3) peut s'écrire comme combinaison linéaire de deux réactions (1) et (2) telle que #box($(3) = alpha times (1) + beta times (2)$), alors la loi de Hess s'écrit $Delta_r H_3^circ = alpha Delta_r H_1^circ + beta Delta_r H_2^circ$._

#question(réponse: [$alpha = -2$ et $beta = 2$])[
    Déterminer les valeurs de $alpha$ et $beta$ telles que $(3) = alpha times (1) + beta times (2)$.
][
    Il faut deux molécules de peroxyde d'hydrogène dans les réactifs et deux molécules d'eau dans les produits : $(3) = -2 times (1) + 2 times (2)$. Donc $alpha = -2$ et $beta = 2$. On vérifie que le dihydrogène s'élimine et qu'il reste une molécule de dioxygène dans les produits.
]

#question(réponse: [$Delta_r H_3^circ = #quan[-190 kJ/mol]$])[
    En déduire la valeur de $Delta_r H_3^circ$, en #unit("kJ/mol").
][
    $ Delta_r H_3^circ = -2 Delta_r H_1^circ + 2 Delta_r H_2^circ = -2 times (-191) + 2 times (-286) = #quan[-190 kJ/mol] $
]
