#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.4",
    titre: "Autour des enthalpies libres standard de réaction",
    durée: 2,
)

// Cahier : ΔrS° = -124 J/K/mol pour (2) et -12 pour (3), tirés des entropies
// molaires fausses du 28.3, d'où ΔG° = -93,0 et -911,4 kJ/mol, K₂° = 2,04·10¹⁶.
Pour une réaction se produisant à température $T$ constante sous #quan[1 bar], l'enthalpie libre standard de réaction $Delta_r G^circ$ est définie par $Delta_r G^circ = Delta_r H^circ - T Delta_r S^circ$ et $Delta_r G^circ = -R T ln K^circ$, où $Delta_r H^circ$, $Delta_r S^circ$ et $K^circ$ sont respectivement l'enthalpie standard de réaction, l'entropie standard de réaction et la constante d'équilibre de la réaction considérée.

// Cahier : « entropie molaire standard de réaction ».
On se propose de calculer l'enthalpie libre standard de réaction $Delta_r G^circ$ ainsi que la constante d'équilibre $K^circ$ de plusieurs réactions, présentées dans le tableau ci-dessous. Pour chacune d'elles sont données les valeurs numériques de l'enthalpie standard de réaction et de l'entropie standard de réaction, à #quan[298 K].

#align(center, table(
    columns: 4,
    align: center + horizon,
    stroke: 0.5pt + luma(50%),
    inset: 0.45em,
    [], [Équation de réaction], [$Delta_r H^circ$ (#unit("kJ/mol"))], [$Delta_r S^circ$ (#unit("J/K/mol"))],
    [(1)], $ce("H2(g)") + 1/2 thin ce("O2(g)") = ce("H2O(g)")$, num("-250"), num("-44.5"),
    [(2)], $ce("CH3OH(l)") + ce("H2(g)") = ce("CH4(g)") + ce("H2O(l)")$, num("-130"), num("-3"),
    [(3)], $ce("CH3COOH(l)") + 2 thin ce("O2(g)") = 2 thin ce("CO2(g)") + 2 thin ce("H2O(l)")$, num("-915"), num("-2"),
))

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$Delta_r G_1^circ = #quan[-236.7 kJ/mol]$])[
        Calculer $Delta_r G_1^circ$ à #quan[298 K], en #unit("kJ/mol").
    ][
        $ Delta_r G_1^circ & = Delta_r H_1^circ - T Delta_r S_1^circ \ & = -250 - 298 times (#num("-44.5e-3")) = #quan[-236.7 kJ/mol] $
    ],
    question(réponse: [$K_1^circ = #num("3.1e41")$])[
        Calculer $K_1^circ$ à #quan[298 K].
    ][
        $ K_1^circ = exp(-(Delta_r G_1^circ)/(R T)) = exp(#num("236.7e3")/(#num("8.314") times 298)) = #num("3.1e41") $
    ],
)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$Delta_r G_2^circ = #quan[-129.1 kJ/mol]$])[
        Calculer $Delta_r G_2^circ$ à #quan[298 K], en #unit("kJ/mol").
    ][
        $ Delta_r G_2^circ & = -130 - 298 times (#num("-3e-3")) \ & = #quan[-129.1 kJ/mol] $
    ],
    question(réponse: [$K_2^circ = #num("4.3e22")$])[
        Calculer $K_2^circ$ à #quan[298 K].
    ][
        $ K_2^circ = exp(#num("129.1e3")/(#num("8.314") times 298)) = #num("4.3e22") $
    ],
)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$Delta_r G_3^circ = #quan[-914.4 kJ/mol]$])[
        Calculer $Delta_r G_3^circ$ à #quan[298 K], en #unit("kJ/mol").
    ][
        $ Delta_r G_3^circ & = -915 - 298 times (#num("-2e-3")) \ & = #quan[-914.4 kJ/mol] $
    ],
    // Cahier : trois chiffres significatifs pour chaque K°, que l'arrondi de ΔG° ne
    // permet pas.
    question(réponse: [$K_3^circ approx #num("2e160")$])[
        Calculer $K_3^circ$ à #quan[298 K].
    ][
        $ K_3^circ = exp(#num("914.4e3")/(#num("8.314") times 298)) approx #num("2e160") $
        Seul l'ordre de grandeur a un sens : changer $Delta_r G_3^circ$ de #quan[1 kJ/mol] multiplie $K_3^circ$ par #num("1.5").
    ],
)
