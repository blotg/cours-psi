#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.1",
    titre: "Déterminer une enthalpie standard de réaction (I)",
    durée: 2,
    sans-calculatrice: true,
)

La loi de Hess permet d'exprimer une enthalpie standard de réaction $Delta_r H^circ$ en fonction des enthalpies standard de formation $Delta_f H_i^circ$ des composés impliqués dans la réaction selon la relation $Delta_r H^circ = sum_i nu_i Delta_f H_i^circ$. Ci-dessous sont données quelques enthalpies standard de formation à #quan[298 K].

#align(center, table(
    columns: 9,
    align: center + horizon,
    stroke: 0.5pt + luma(50%),
    inset: 0.45em,
    [], ce("CH3COOH(l)"), ce("CO2(g)"), ce("H2O(l)"), ce("H2O(g)"), ce("CH3OH(l)"), ce("CH4(g)"), ce("O2(g)"), ce("H2(g)"),
    [$Delta_f H^circ$ (#unit("kJ/mol"))], num("-485"), num("-400"), num("-300"), num("-250"), num("-240"), num("-70"), num("0"), num("0"),
))

Exprimer puis calculer l'enthalpie standard de réaction $Delta_r H^circ$ (en #unit("kJ/mol")) en fonction des enthalpies standard de formation des composés impliqués dans chacune des réactions suivantes, réalisées à une température de #quan[298 K] et à la pression standard $P^circ = #quan[1 bar]$.

#question(réponse: [$Delta_r H^circ = #quan[-250 kJ/mol]$])[
    Synthèse de l'eau sous forme gazeuse : $ce("H2(g)") + 1/2 thin ce("O2(g)") = ce("H2O(g)")$.
][
    $
        Delta_r H^circ & = Delta_f H^circ (ce("H2O(g)")) - 1/2 Delta_f H^circ (ce("O2(g)")) - Delta_f H^circ (ce("H2(g)")) \
                       & = -250 - 1/2 times 0 - 0 = #quan[-250 kJ/mol]
    $
]

#question(réponse: [$Delta_r H^circ = #quan[-130 kJ/mol]$])[
    Synthèse du méthane : $ce("CH3OH(l)") + ce("H2(g)") = ce("CH4(g)") + ce("H2O(l)")$.
][
    $
        Delta_r H^circ & = Delta_f H^circ (ce("CH4(g)")) + Delta_f H^circ (ce("H2O(l)")) - Delta_f H^circ (ce("CH3OH(l)")) - Delta_f H^circ (ce("H2(g)")) \
                       & = -70 - 300 + 240 - 0 = #quan[-130 kJ/mol]
    $
]

#question(réponse: [$Delta_r H^circ = #quan[-915 kJ/mol]$])[
    Combustion de l'acide éthanoïque : $ce("CH3COOH(l)") + 2 thin ce("O2(g)") = 2 thin ce("CO2(g)") + 2 thin ce("H2O(l)")$.
][
    $
        Delta_r H^circ & = 2 Delta_f H^circ (ce("CO2(g)")) + 2 Delta_f H^circ (ce("H2O(l)")) - Delta_f H^circ (ce("CH3COOH(l)")) - 2 Delta_f H^circ (ce("O2(g)")) \
                       & = 2 times (-400) + 2 times (-300) - (-485) - 2 times 0 = #quan[-915 kJ/mol]
    $
]
