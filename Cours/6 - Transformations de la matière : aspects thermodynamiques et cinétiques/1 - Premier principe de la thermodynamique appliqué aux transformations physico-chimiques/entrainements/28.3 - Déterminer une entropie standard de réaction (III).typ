#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.3",
    titre: "Déterminer une entropie standard de réaction (III)",
    durée: 1,
)

// Cahier : S°m = 70 J/K/mol pour le méthane gazeux et 65 pour l'eau liquide, d'où
// ΔrS° = -124 et -12 J/K/mol aux questions b) et c). Valeurs tabulées : 186 et 70.
De la relation d'Euler découle une relation permettant d'exprimer une entropie standard de réaction $Delta_r S^circ$ en fonction des entropies molaires standard $S_(m,i)^circ$ des composés impliqués dans la réaction : $Delta_r S^circ = sum_i nu_i S_(m,i)^circ$. Ci-dessous sont données quelques entropies molaires standard à #quan[298 K].

#align(center, table(
    columns: 9,
    align: center + horizon,
    stroke: 0.5pt + luma(50%),
    inset: 0.45em,
    [], ce("H2O(l)"), ce("CH3OH(l)"), ce("H2(g)"), ce("CH3COOH(l)"), ce("CH4(g)"), ce("H2O(g)"), ce("O2(g)"), ce("CO2(g)"),
    [$S_m^circ$ (#unit("J/K/mol"))], num("70"), num("128"), num("131"), num("160"), num("186"), num("189"), num("205"), num("214"),
))

Exprimer puis calculer l'entropie standard de réaction $Delta_r S^circ$ (en #unit("J/K/mol")) en fonction des entropies molaires standard des composés impliqués dans chacune des réactions suivantes, réalisées à une température de #quan[298 K] et à la pression standard $P^circ = #quan[1 bar]$.

#question(réponse: [$Delta_r S^circ = #quan[-44.5 J/K/mol]$])[
    Synthèse de l'eau sous forme gazeuse : $ce("H2(g)") + 1/2 thin ce("O2(g)") = ce("H2O(g)")$.
][
    $ Delta_r S^circ = S_m^circ (ce("H2O(g)")) - S_m^circ (ce("H2(g)")) - 1/2 S_m^circ (ce("O2(g)")) = 189 - 131 - 205/2 = #quan[-44.5 J/K/mol] $
]

#question(réponse: [$Delta_r S^circ = #quan[-3 J/K/mol]$])[
    Synthèse du méthane : $ce("CH3OH(l)") + ce("H2(g)") = ce("CH4(g)") + ce("H2O(l)")$.
][
    $
        Delta_r S^circ & = S_m^circ (ce("CH4(g)")) + S_m^circ (ce("H2O(l)")) - S_m^circ (ce("CH3OH(l)")) - S_m^circ (ce("H2(g)")) \
                       & = 186 + 70 - 128 - 131 = #quan[-3 J/K/mol]
    $
    La variation est faible, car la quantité de matière de gaz ne change pas.
]

#question(réponse: [$Delta_r S^circ = #quan[-2 J/K/mol]$])[
    Combustion de l'acide éthanoïque : $ce("CH3COOH(l)") + 2 thin ce("O2(g)") = 2 thin ce("CO2(g)") + 2 thin ce("H2O(l)")$.
][
    $
        Delta_r S^circ & = 2 S_m^circ (ce("CO2(g)")) + 2 S_m^circ (ce("H2O(l)")) - S_m^circ (ce("CH3COOH(l)")) - 2 S_m^circ (ce("O2(g)")) \
                       & = 2 times 214 + 2 times 70 - 160 - 2 times 205 = #quan[-2 J/K/mol]
    $
]
