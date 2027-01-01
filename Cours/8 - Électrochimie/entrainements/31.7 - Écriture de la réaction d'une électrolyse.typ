#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "31.7",
    titre: "Écriture de la réaction d'une électrolyse",
    durée: 1,
)

// Cahier (31.7, 31.8 et 31.9) : « électrolyse de l'eau salée en milieu très basique ».
// Le milieu n'est basique qu'à la cathode : à l'anode, Cl₂ s'y dismuterait en ClO⁻ et
// Cl⁻, et ne se dégagerait pas.
On s'intéresse à la production de dichlore et de soude par électrolyse de l'eau salée : à l'électrode (1), les ions chlorure sont transformés en dichlore (couple #cpl("Cl2", "Cl^-")) et, à l'électrode (2), l'eau se transforme en dihydrogène en libérant des ions #ce("HO^-") (couple #cpl("H2O", "H2") en milieu basique).

#question(réponse: auto)[Écrire l'équation de la réaction électrochimique ayant lieu à l'électrode (1).][
    #ce("2 Cl^- -> Cl2 + 2 e^-")
]

#question(réponse: [#ce("2 H2O + 2 e^- -> H2 + 2 HO^-")])[Écrire l'équation de la réaction électrochimique ayant lieu à l'électrode (2).][
    On écrit d'abord la réduction en milieu acide, #ce("2 H+ + 2 e^- -> H2"). On ajoute ensuite deux ions #ce("HO^-") de chaque côté pour faire disparaitre les ions #ce("H+") : #ce("2 H2O + 2 e^- -> H2 + 2 HO^-").
]

#question(réponse: [$2 thin ce("H2O(l)") + 2 thin ce("Cl^-(aq)") --> ce("Cl2(g)") + ce("H2(g)") + 2 thin ce("HO^-(aq)")$])[En déduire l'équation de la réaction d'électrolyse.][
    On additionne les deux demi-équations, qui échangent chacune deux électrons :
    $ 2 thin ce("H2O(l)") + 2 thin ce("Cl^-(aq)") --> ce("Cl2(g)") + ce("H2(g)") + 2 thin ce("HO^-(aq)") $
]
