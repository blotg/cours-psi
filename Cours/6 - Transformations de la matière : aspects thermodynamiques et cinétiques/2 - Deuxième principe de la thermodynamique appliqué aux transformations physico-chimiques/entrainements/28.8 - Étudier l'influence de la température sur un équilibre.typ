#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.8",
    titre: "Étudier l'influence de la température sur un équilibre",
    durée: 2,
)

Soit la réaction de formation de l'ammoniac gazeux, d'équation $1/2 thin ce("N2(g)") + 3/2 thin ce("H2(g)") = ce("NH3(g)")$. L'enthalpie standard de formation de l'ammoniac gazeux à #quan[298 K] vaut $Delta_f H^circ (ce("NH3(g)")) = #quan[-46.1 kJ/mol]$ et les autres sont nulles. La constante d'équilibre à $T_1 = #quan[400 K]$ vaut $K_1^circ = #num("6.8")$.

#question(réponse: [$Delta_r H^circ = #quan[-46.1 kJ/mol]$])[
    Calculer à #quan[298 K] l'enthalpie standard de réaction $Delta_r H^circ$, en #unit("kJ/mol").
][
    $Delta_r H^circ = Delta_f H^circ (ce("NH3(g)")) = #quan[-46.1 kJ/mol]$
]

#question(réponse: [$ln(K_2^circ/K_1^circ) = (Delta_r H^circ)/R (1/T_1 - 1/T_2)$])[
    Intégrer la relation de van ’t Hoff $dv(ln K^circ, T) = (Delta_r H^circ)/(R T^2)$ entre deux valeurs de température notées $T_1$ et $T_2$, en supposant que l'enthalpie standard de réaction est indépendante de la température (approximation d'Ellingham). Les constantes d'équilibre associées sont notées $K_1^circ$ et $K_2^circ$.
][
    $ ln K_2^circ - ln K_1^circ = -(Delta_r H^circ)/(R T_2) - (-(Delta_r H^circ)/(R T_1)) quad "soit" quad ln(K_2^circ/K_1^circ) = (Delta_r H^circ)/R (1/T_1 - 1/T_2) $
]

// Cahier : 0,42 ; le calcul donne 0,425.
#question(réponse: [$K_2^circ = #num("0.43")$])[
    Calculer $K_2^circ$ à $T_2 = #quan[500 K]$.
][
    $ K_2^circ = K_1^circ exp((Delta_r H^circ)/R (1/T_1 - 1/T_2)) = #num("6.8") times exp(#num("-46.1e3")/#num("8.314") times (1/400 - 1/500)) = #num("0.43") $
    La réaction est exothermique : la constante d'équilibre diminue quand la température augmente.
]
