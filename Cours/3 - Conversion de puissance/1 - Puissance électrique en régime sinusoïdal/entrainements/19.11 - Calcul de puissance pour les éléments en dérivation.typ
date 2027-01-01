#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "19.11",
    titre: "Calcul de puissance pour les éléments en dérivation",
    durée: 2,
)

On considère une alimentation de pulsation $omega = #quan[1.0e4 rad/s]$ et de tension efficace #quan[100 V]. Calculer la puissance moyenne consommée par les dipôles ci-dessous :

// Cahier : 9,0 Ω dans les deux questions ; or 20/√5 = 8,94 Ω, comme en 19.2.
#question(réponse: [$P_"moy" = #quan[1.0e3 W]$])[
    Une résistance de #quan[10 Ω] en parallèle avec une bobine $L$ d'inductance #quan[2.0 mH]. _On donne la valeur du module de leur impédance équivalente : #quan[8.9 Ω]._
][
    La puissance moyenne s'obtient directement avec l'admittance, $underline(Y) = 1/R + 1/(j L omega)$ :
    $ P_"moy" = Re(underline(Y)) U_"eff"^2 = U_"eff"^2/R = (#quan[100 V])^2/#quan[10 Ω] = #quan[1.0e3 W] $
    Seule la résistance consomme de la puissance moyenne : le module de l'impédance est inutile.
]

#question(réponse: [$P_"moy" = #quan[1.0e3 W]$])[
    Une résistance $R$ de #quan[10 Ω] en parallèle avec une bobine $L$ d'inductance #quan[2.0 mH] suivie d'un condensateur $C$ de capacité #quan[10 uF] également en parallèle. _On donne la valeur du module de leur impédance équivalente : #quan[8.9 Ω]._
][
    L'admittance est $underline(Y) = 1/R + 1/(j L omega) + j C omega$. Sa partie réelle est encore $1/R$, donc $P_"moy" = U_"eff"^2/R = #quan[1.0e3 W]$.
]
