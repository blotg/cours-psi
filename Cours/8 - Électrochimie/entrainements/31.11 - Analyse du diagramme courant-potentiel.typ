#import "@local/prepa:0.1.1": *
#import "schémas.typ": courbes-électrolyse

#show: entrainement.with(
    numéro: "31.11",
    titre: "Analyse du diagramme courant-potentiel",
    durée: 1,
)

// Cahier (31.11 à 31.13) : l'électrolyse porte sur des ions étain Sn⁴⁺, réduits
// directement en Sn à 0,05 V. Or Sn⁴⁺ se réduit d'abord en Sn²⁺, et le potentiel standard
// de Sn⁴⁺/Sn, (2 × 0,15 − 2 × 0,14)/4 ≈ 0,01 V, interdit 0,05 V pour une solution réelle.
// L'étain est remplacé par le cuivre : 0,30 V correspond à [Cu²⁺] ≈ 0,05 mol/L.
On réalise l'électrolyse d'une solution contenant des ions cuivre #ce("Cu^2+"), argent #ce("Ag+") et plomb #ce("Pb^2+") entre deux électrodes inertes. La figure ci-dessous donne l'allure schématique des courbes courant-potentiel relatives à l'expérience. L'échelle n'est pas respectée sur l'axe des abscisses. Les valeurs indiquées correspondent aux potentiels d'équilibre calculés à partir de la loi de Nernst. Dans les conditions de l'expérience, les surpotentiels des couples de l'eau valent respectivement #quan[0.70 V] en oxydation et #quan[-0.30 V] en réduction. _Cette introduction concerne aussi les deux entrainements suivants._
#align(center, courbes-électrolyse())

#question(réponse: [ⓒ])[
    Que vaut le potentiel au point A indiqué à gauche du diagramme courant-potentiel ?
    #choix[#quan[-0.90 V]][#quan[-0.70 V]][#quan[-0.50 V]][#quan[-0.30 V]]
][
    Réponse ⓒ. C'est une branche de réduction : le surpotentiel de #quan[-0.30 V] s'ajoute au potentiel d'équilibre de #quan[-0.20 V], ce qui décale la branche vers la gauche.
]

#question(réponse: [ⓐ])[
    Pourquoi représenter la branche anodique $ce("Ag") --> ce("Ag+")$ n'est-il pas nécessaire dans ce contexte ?
    #choix(colonnes: 1)[Il n'y a pas d'argent métallique qui puisse s'oxyder dans le système.][L'argent est un métal noble, inattaquable chimiquement.][L'oxydation de l'argent est thermodynamiquement impossible.][Cette branche est confondue avec la branche cathodique $ce("Ag+") --> ce("Ag")$.]
][
    Réponse ⓐ. Au départ, seuls les cations sont présents dans la solution. Les métaux formés ensuite se déposent à la cathode, où ils ne peuvent pas s'oxyder. S'il y avait de l'argent à l'anode, son oxydation serait possible.
]
