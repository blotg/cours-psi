#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "19.10",
    titre: "Calcul de puissance pour les éléments en série",
    durée: 2,
)

On considère une alimentation de pulsation $omega = #quan[1.0e4 rad/s]$ et de tension efficace #quan[100 V]. Calculer la puissance moyenne consommée par les dipôles ci-dessous :

#question(réponse: [$P_"moy" = #quan[1.0e3 W]$])[Une résistance $R$ de #quan[10 Ω].][
    Le dipôle est résistif : $P_"moy" = U_"eff"^2/R = (#quan[100 V])^2/#quan[10 Ω] = #quan[1.0e3 W]$.
]

// Cahier : 64° ; or arctan(20/10) = 63,4°.
#question(réponse: [$P_"moy" = #quan[2.0e2 W]$])[
    Une résistance de #quan[10 Ω] en série avec une bobine $L$ d'inductance #quan[2.0 mH]. _On donne la valeur du module de leur impédance équivalente : #quan[22 Ω] et la valeur de son argument : #quan[63 °]._
][
    $I_"eff" = U_"eff"/abs(underline(Z)) = #quan[100 V]/#quan[22 Ω] = #quan[4.5 A]$, donc $P_"moy" = U_"eff" I_"eff" cos(phi) = 100 times #num("4.5") times cos(#quan[63 °]) thick unit("W") = #quan[2.0e2 W]$.
]

// Cahier : 40° ; or R = Lω - 1/(Cω) = 10 Ω, donc l'argument vaut 45°.
#question(réponse: [$P_"moy" = #quan[5.0e2 W]$])[
    Une résistance de #quan[10 Ω] en série avec une bobine $L$ d'inductance #quan[2.0 mH] et un condensateur $C$ de capacité #quan[10 uF]. _On donne la valeur du module de leur impédance équivalente : #quan[14 Ω] et la valeur de son argument : #quan[45 °]._
][
    $I_"eff" = U_"eff"/abs(underline(Z)) = #quan[100 V]/#quan[14 Ω] = #quan[7.1 A]$, donc $P_"moy" = U_"eff" I_"eff" cos(phi) = 100 times #num("7.1") times cos(#quan[45 °]) thick unit("W") = #quan[5.0e2 W]$.
]
