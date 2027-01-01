#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.3",
    titre: "Combat de grandeurs (II)",
    durée: 1,
    sans-calculatrice: true,
)

#let (c, μ0) = (3e8, 4e-7 * calc.pi)
#let B0 = calc.sqrt(2 * μ0 / c)

On souhaite comparer le champ magnétique terrestre, égal à #quan[5e-5 T], à une onde radiofréquence représentée par son champ magnétique $va(B)("M", t) = B_0 cos(omega t - k x) ez$, de puissance moyenne #quan[1 W]. Le faisceau a une section $S = #quan[1 m^2]$. On rappelle que dans ce cas $B_0 = E_0/c$, où $E_0$ est l'amplitude du champ électrique de l'onde plane.

#question(réponse: [$B_0 = sqrt((2 mu_0 mean(P))/(c S))$])[
    Exprimer $B_0$ en fonction de la puissance moyenne rayonnée $mean(P) = (E_0^2 S)/(2 mu_0 c)$.
][
    $mean(P) = (E_0^2 S)/(2 mu_0 c) = (c B_0^2 S)/(2 mu_0)$, donc $B_0 = sqrt((2 mu_0 mean(P))/(c S))$.
]

#question(réponse: [ⓑ])[
    Que dire du champ magnétique de l'onde radiofréquence ?
    #choix(colonnes: 2)[Il est plus intense que le champ terrestre.][Il est moins intense que le champ terrestre.][Il est du même ordre de grandeur que le champ terrestre.]
][
    // Cahier : B₀ = 1×10⁻⁸ T, dix fois trop petit.
    Réponse ⓑ. $B_0 = sqrt((2 times 4 pi times 10^(-7) #unit("H/m") times #quan[1 W])/(#quan[3.00e8 m/s] times #quan[1 m^2])) approx #qty(B0, "T", chiffres: 1)$ : c'est environ #calc.round(5e-5 / B0, digits: -2) fois moins que le champ terrestre.
]
