#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "31.8",
    titre: "Bilan de matière d'une électrolyse",
    durée: 2,
)

#let Q = 6e3 * 100 * 3600
#let n = Q / (2 * 96500)
#let V = n * 8.314 * 273 / 1e5

// Cahier : « en milieu très basique » (voir le 31.7).
On s'intéresse à la production de dichlore et de soude par électrolyse de l'eau salée : à l'électrode (1), les ions chlorure sont transformés en dichlore (couple #cpl("Cl2", "Cl^-")) et, à l'électrode (2), l'eau se transforme en dihydrogène en libérant des ions #ce("HO^-") (couple #cpl("H2O", "H2") en milieu basique). L'équation de la réaction d'électrolyse est :
$ 2 thin ce("H2O(l)") + 2 thin ce("Cl^-(aq)") --> ce("Cl2(g)") + ce("H2(g)") + 2 thin ce("HO^-(aq)") $
Ainsi, il y a un échange de deux électrons. L'électrolyse est réalisée avec une densité de courant par unité de surface d'électrode $j = #quan[6.00 kA/m^2]$, l'électrolyseur possédant une surface totale $S = #quan[100 m^2]$ d'électrodes.

#question(réponse: [$Q = #qty(Q, "C", chiffres: 3)$])[Déterminer la charge électrique échangée entre les électrodes en une heure.][
    $Q = j S Delta t = #num("6.00e3") times 100 times 3600 = #qty(Q, "C", chiffres: 3)$
]

#question(réponse: [$n_ce("Cl2") = #qty(n, "mol", chiffres: 3)$])[En supposant que tous les électrons participent à la réaction d'électrolyse, déterminer la quantité de matière de dichlore produite pendant cette durée.][
    Il faut deux moles d'électrons pour former une mole de dichlore, donc
    $ n_ce("Cl2") = Q/(2 cal(F)) = #num("2.16e9")/(2 times #num("96500")) = #qty(n, "mol", chiffres: 3) $
]

#question(réponse: [$V_ce("Cl2") = #qty(calc.round(V), "m^3")$])[En utilisant l'équation d'état des gaz parfaits, en déduire le volume correspondant à #quan[0 °C] et sous #quan[1 bar], en #unit("m^3").][
    $ V_ce("Cl2") = (n_ce("Cl2") R T)/P = (#num(n, chiffres: 3) times #num("8.314") times 273)/#num("1.00e5") = #qty(calc.round(V), "m^3") $
]

#question(réponse: [#qty(calc.round(233 / V * 100, digits: 1), "%")])[On n'obtient en réalité que #quan[233 m^3]. Déterminer le rendement faradique de l'électrolyse.][
    C'est le rapport entre la charge utile et la charge échangée, donc aussi le rapport entre les volumes obtenu et maximal : $233/#calc.round(V) = #qty(calc.round(233 / V * 100, digits: 1), "%")$.
]
