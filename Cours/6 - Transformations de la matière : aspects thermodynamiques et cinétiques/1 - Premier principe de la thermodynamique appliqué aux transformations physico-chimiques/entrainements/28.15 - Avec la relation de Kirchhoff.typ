#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.15",
    titre: "Avec la relation de Kirchhoff",
    durée: 3,
)

La loi de Kirchhoff donne l'expression de l'enthalpie standard d'une réaction à la température $T_2$ en fonction de l'enthalpie standard de la même réaction à la température $T_1$ :
$ Delta_r H^circ (T_2) = Delta_r H^circ (T_1) + integral_(T_1)^(T_2) sum_k nu_k C_(P,m,k)^circ dd(T) $
où $C_(P,m,k)^circ$ est la capacité thermique molaire standard de l'espèce $k$ et $nu_k$ le coefficient stœchiométrique algébrique de l'espèce $k$.

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère la synthèse de l'eau liquide #ce("H2O(l)") à partir du dihydrogène gazeux #ce("H2(g)") et du dioxygène gazeux #ce("O2(g)"), dont l'équation de réaction est $2 thin ce("H2(g)") + ce("O2(g)") -> 2 thin ce("H2O(l)")$.
    ],
    table(
        columns: 4,
        align: center + horizon,
        stroke: 0.5pt + luma(50%),
        inset: 0.45em,
        [], ce("H2(g)"), ce("O2(g)"), ce("H2O(l)"),
        [$C_(P,m,k)^circ$ (#unit("J/K/mol"))], num("28.8"), num("29.4"), num("75.3"),
    ),
)
Quelques capacités thermiques molaires standard, considérées indépendantes de la température, sont données ci-dessus. L'enthalpie standard de formation de l'eau #ce("H2O(l)") à #quan[298 K] vaut #quan[-285 kJ/mol].

#question(réponse: [ⓔ])[
    Indiquer la valeur correcte de l'enthalpie standard de la réaction de synthèse de l'eau à #quan[298 K], en #unit("kJ/mol").
    #choix[#num("-285")][#num("285")][#num("-142.5")][#num("142.5")][#num("-570")][#num("570")]
][
    // Cahier : « 2 × Δ_r H°(H2O(l)) », au lieu de Δ_f H°.
    Réponse ⓔ. L'équation de la réaction forme deux moles d'eau à partir des corps simples : $Delta_r H^circ = 2 Delta_f H^circ (ce("H2O(l)")) = 2 times (-285) = #quan[-570 kJ/mol]$.
]

#question(réponse: [$Delta_r H^circ (#quan[323 K]) = #quan[-568 kJ/mol]$])[
    Calculer $Delta_r H^circ$ à #quan[323 K] pour la synthèse de l'eau, en #unit("kJ/mol"), à l'aide de la loi de Kirchhoff.
][
    Les capacités thermiques sont indépendantes de la température, donc
    $
        Delta_r H^circ (#quan[323 K]) & = Delta_r H^circ (#quan[298 K]) + (2 C_(P,m)^circ (ce("H2O(l)")) - 2 C_(P,m)^circ (ce("H2(g)")) - C_(P,m)^circ (ce("O2(g)"))) (T_2 - T_1) \
                                      & = -570 + (2 times #num("75.3") - 2 times #num("28.8") - #num("29.4")) times 10^(-3) times (323 - 298) = #quan[-568 kJ/mol]
    $
]
