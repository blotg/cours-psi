#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.5",
    titre: "Calculer des grandeurs thermodynamiques liées",
    durée: 2,
)

La loi de Hess généralisée permet d'exprimer une enthalpie libre standard de réaction $Delta_r G^circ$ en fonction des enthalpies libres standard de formation $Delta_f G_i^circ$ des composés impliqués dans la réaction selon la relation $Delta_r G^circ = sum_i nu_i Delta_f G_i^circ$. En outre, on rappelle la relation $Delta_r G^circ = Delta_r H^circ - T Delta_r S^circ$, où $Delta_r H^circ$ et $Delta_r S^circ$ sont respectivement l'enthalpie standard de réaction et l'entropie standard de réaction.

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        L'équilibre de Deacon correspond à l'équation de réaction $ce("O2(g)") + 4 thin ce("HCl(g)") = 2 thin ce("H2O(g)") + 2 thin ce("Cl2(g)")$. Son enthalpie standard de réaction à #quan[298 K] vaut $Delta_r H^circ = #quan[-114.8 kJ/mol]$. Quelques enthalpies libres standard de formation sont données ci-contre à #quan[298 K].
    ],
    table(
        columns: 5,
        align: center + horizon,
        stroke: 0.5pt + luma(50%),
        inset: 0.45em,
        [], ce("O2(g)"), ce("Cl2(g)"), ce("HCl(g)"), ce("H2O(g)"),
        [$Delta_f G^circ$ (#unit("kJ/mol"))], num("0"), num("0"), num("-95"), num("-229"),
    ),
)

#question(réponse: [$Delta_r G^circ = #quan[-78 kJ/mol]$])[
    Calculer $Delta_r G^circ$ à #quan[298 K], en #unit("kJ/mol").
][
    $
        Delta_r G^circ & = 2 Delta_f G^circ (ce("H2O(g)")) + 2 Delta_f G^circ (ce("Cl2(g)")) - Delta_f G^circ (ce("O2(g)")) - 4 Delta_f G^circ (ce("HCl(g)")) \
                       & = 2 times (-229) + 2 times 0 - 0 - 4 times (-95) = #quan[-78 kJ/mol]
    $
]

#question(réponse: [$Delta_r S^circ = #quan[-123.5 J/K/mol]$])[
    Calculer $Delta_r S^circ$ à #quan[298 K], en #unit("J/K/mol").
][
    $ Delta_r S^circ = (Delta_r H^circ - Delta_r G^circ)/T = ((#num("-114.8")) - (-78))/298 times 10^3 = #quan[-123.5 J/K/mol] $
]
