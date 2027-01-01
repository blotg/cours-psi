#import "@local/prepa:0.1.1": *
#import "schémas.typ": courbes-électrolyse

#show: entrainement.with(
    numéro: "31.12",
    titre: "Identification de la réaction d'électrolyse",
    durée: 2,
)

On reprend l'électrolyse de l'entrainement 31.11. La tension imposée par le générateur augmente progressivement jusqu'à observation d'une réaction.

#question(réponse: [ⓑ])[
    Qu'observe-t-on à l'anode ?
    #choix(colonnes: 2)[Du dihydrogène gazeux se dégage.][Du dioxygène gazeux se dégage.][Un métal se dépose.][Un métal se dissout.]
][
    Réponse ⓑ. L'anode est le siège d'une oxydation. La seule oxydation possible ici est celle de l'eau en dioxygène.
]

// Cahier : « un dépôt d'étain » (voir le 31.11).
#question(réponse: [ⓓ])[
    Qu'observe-t-on à la cathode ?
    #choix(colonnes: 2)[Du dihydrogène gazeux se dégage.][Un dépôt de plomb apparait.][Un dépôt de cuivre apparait.][Un dépôt d'argent apparait.]
][
    Réponse ⓓ. La cathode est le siège d'une réduction : les quatre propositions sont possibles. La première qui a lieu est celle dont la tension de seuil est la plus faible, donc celle qui commence au potentiel le plus élevé : c'est la réduction de #ce("Ag+") en #ce("Ag").
    #align(center, courbes-électrolyse(tensions: true))
]

#question(réponse: auto)[
    En déduire l'équation de la réaction observée.
][
    $4 thin ce("Ag+(aq)") + 2 thin ce("H2O(l)") --> 4 thin ce("Ag(s)") + ce("O2(g)") + 4 thin ce("H+(aq)")$
]

#question(réponse: [ⓑ])[
    À partir de quelle valeur de tension commence-t-on à observer cette réaction ?
    #choix[#quan[0.45 V]][#quan[1.15 V]][#quan[1.25 V]][#quan[2.25 V]]
][
    Réponse ⓑ. L'oxydation de l'eau commence à $#num("1.05") + #num("0.70") = #quan[1.75 V]$, donc $U_"s,Ag" = #num("1.75") - #num("0.60") = #quan[1.15 V]$.
]
