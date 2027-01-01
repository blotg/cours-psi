#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "27.2",
    titre: "Perte de charge et conversion",
    durée: 1,
    sans-calculatrice: true,
)

#let (μ0, g, hpc, L) = (2.0e3, 9.8, 3.0, 10)

On rappelle la relation de Bernoulli généralisée :
$ 1/2 Delta v^2 + (Delta P)/mu_0 + g Delta z = w_u - g h_"pc" $

// Cahier : g donné en m·s⁻¹.
#question(réponse: [$Delta P_"pc" = #qty(μ0 * g * hpc, "Pa", chiffres: 2)$])[
    On donne $h_"pc" = #quan[3.0 m]$. Sachant que $mu_0 = #quan[2.0e3 kg/m^3]$ et $g = #quan[9.8 m/s^2]$, calculer la perte de pression $Delta P_"pc"$ correspondant à cette perte de charge.
][
    La perte de charge est donnée par le terme $g h_"pc"$, qui est une énergie massique. On la multiplie par $mu_0$ pour obtenir une pression :
    $ Delta P_"pc" = mu_0 g h_"pc" = #num("2.0e3") times #num("9.8") times #num("3.0") = #qty(μ0 * g * hpc, "Pa", chiffres: 2) $
]

#question(réponse: [$w_u = #qty(g * (L + hpc), "J/kg", chiffres: 2)$])[
    La perte de charge précédente est due à la montée du fluide dans un tuyau vertical de hauteur $L = #quan[10 m]$. Au milieu de ce tuyau se situe une pompe qui fournit un travail massique utile $w_u$ au fluide. Quelle doit être la valeur de ce travail massique pour qu'il n'y ait ni variation de vitesse ni variation de pression du fluide entre l'entrée et la sortie du tuyau ?
][
    Sans variation de pression ni de vitesse, la relation de Bernoulli généralisée s'écrit $g Delta z = w_u - g h_"pc"$, avec $Delta z = L$. Donc
    $ w_u = g (L + h_"pc") = #num("9.8") times (10 + #num("3.0")) = #qty(g * (L + hpc), "J/kg", chiffres: 2) $
]
