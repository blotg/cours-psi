#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "31.9",
    titre: "Bilan énergétique d'une électrolyse",
    durée: 1,
)

#let W = 3 * 6e3 * 100 * 3600

// Cahier : « en milieu très basique » (voir le 31.7).
On s'intéresse à la production de dichlore et de soude par électrolyse de l'eau salée : à l'électrode (1), les ions chlorure sont transformés en dichlore (couple #cpl("Cl2", "Cl^-")) et, à l'électrode (2), l'eau se transforme en dihydrogène en libérant des ions #ce("HO^-") (couple #cpl("H2O", "H2") en milieu basique). L'équation de la réaction d'électrolyse est :
$ 2 thin ce("H2O(l)") + 2 thin ce("Cl^-(aq)") --> ce("Cl2(g)") + ce("H2(g)") + 2 thin ce("HO^-(aq)") $
L'électrolyse est réalisée sous une tension $U = #quan[3.00 V]$ et avec une densité de courant par unité de surface d'électrode $j = #quan[6.00 kA/m^2]$, l'électrolyseur possédant une surface totale $S = #quan[100 m^2]$ d'électrodes. Le volume de dichlore obtenu en une heure est égal à #quan[233 m^3].

#question(réponse: [$cal(E) = #qty(W, "J", chiffres: 3)$])[Déterminer l'énergie électrique consommée par heure d'électrolyse.][
    $cal(E) = U j S Delta t = #num("3.00") times #num("6.00e3") times 100 times 3600 = #qty(W, "J", chiffres: 3)$
]

#question(réponse: [#qty(W / 233, "J/m^3", chiffres: 3)])[Déterminer l'énergie électrique consommée par #unit("m^3") de dichlore produit.][
    On raisonne sur une heure d'électrolyse : $#num("6.48e9")/233 = #qty(W / 233, "J/m^3", chiffres: 3)$.
]
