#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.5",
    titre: "Puissance échangée par conducto-convection",
    durée: 2,
)

Avec les notations de l'entrainement précédent, la puissance transférée par la paroi $Sigma$ au fluide est #box($P_(p -> f) = integral.double_Sigma va(j)_"cc" dot dd(S) va(n)_(p -> f)$). On rappelle que la résistance thermique $R_"th"$ est le rapport entre la différence de température #box($T_1 - T_2$) entre deux isothermes et la puissance thermique $P_(1 -> 2)$ transférée. Elle vérifie : $R_"th" = (T_1 - T_2)/P_(1 -> 2)$.

#question(réponse: [ⓑ])[
    La résistance thermique conducto-convective associée à une interface de surface $S$ est :
    #choix[$h S$][$1/(h S)$][$sqrt(h S)$][$sqrt(1/(h S))$]
][
    Réponse ⓑ. La puissance transmise par la paroi au fluide est $P_(p -> f) = h S (T_p - T_f)$, donc $R_"cc" = (T_p - T_f)/P_(p -> f) = 1/(h S)$.
]

#question(réponse: [$T_"toit" = #quan[65 °C]$])[
    Un toit plat d'immeuble a une surface de #quan[50 m^2]. La température de l'air extérieur est de #quan[25 °C] et le coefficient de transfert conducto-convectif est $h = #quan[20 USI]$. La puissance cédée par conducto-convection par le toit à l'air extérieur vaut #quan[40 kW]. Calculer la température de la face du toit en contact avec l'air extérieur.
][
    $ T_"toit" - T_"air" = P_("toit" -> "air")/(h S) = #quan[40e3 W]/(#quan[20 W/K/m^2] times #quan[50 m^2]) = #quan[40 K] $
    donc $T_"toit" = #quan[25 °C] + #quan[40 °C] = #quan[65 °C]$.
]
