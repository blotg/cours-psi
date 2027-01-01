#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "31.4",
    titre: "Polarité et tension à vide",
    durée: 2,
)

#let E-Zn = -0.76 + 0.059 / 2 * calc.log(0.1)
#let E-Cu = 0.34 + 0.059 / 2 * calc.log(0.25)
#let U = E-Cu - E-Zn

Soit une pile Daniell cuivre-zinc. Le compartiment de gauche correspond à une lame de zinc plongeant dans une solution de sulfate de zinc ($ce("Zn^2+(aq)") + ce("SO4^2-(aq)")$) à #quan[0.1 mol/L]. Celui de droite correspond à une lame de cuivre plongeant dans une solution de sulfate de cuivre ($ce("Cu^2+(aq)") + ce("SO4^2-(aq)")$) à #quan[0.25 mol/L]. On donne : $E^circ (cpl("Zn^2+", "Zn")) = #quan[-0.76 V]$ et $E^circ (cpl("Cu^2+", "Cu")) = #quan[0.34 V]$.

La relation de Nernst pour un couple $"M"^(n+)\/"M"$ (cation métallique/métal) de potentiel standard $E^circ$ est
$ E = E^circ + (R T)/(n cal(F)) ln (a("M"^(n+)))/(a("M")) $
avec $n$ le nombre d'électrons échangés. Si $T = #quan[298 K]$ (#quan[25 °C]), on peut utiliser l'approximation $(R T ln(10))/cal(F) approx #quan[0.059 V]$. La concentration standard, égale à #quan[1 mol/L], est notée $C^circ$.

On rappelle également que la relation entre $Delta_r G$, l'enthalpie libre de la réaction de fonctionnement d'une pile, et la tension à vide $U_"co"$ (en circuit ouvert) est $Delta_r G = -n cal(F) U_"co"$.

#question(réponse: [$E_ce("Zn") = #qty(calc.round(E-Zn, digits: 2), "V")$])[Calculer le potentiel de Nernst du couple #cpl("Zn^2+", "Zn") à #quan[25 °C].][
    $E_ce("Zn") = E^circ (cpl("Zn^2+", "Zn")) + #num("0.059")/2 log(["Zn"^(2+)]/C^circ) = #num("-0.76") + #num("0.059")/2 log(#num("0.1")) = #qty(calc.round(E-Zn, digits: 2), "V")$
]

#question(réponse: [$E_ce("Cu") = #qty(calc.round(E-Cu, digits: 2), "V")$])[Calculer le potentiel de Nernst du couple #cpl("Cu^2+", "Cu") à #quan[25 °C].][
    $E_ce("Cu") = E^circ (cpl("Cu^2+", "Cu")) + #num("0.059")/2 log(["Cu"^(2+)]/C^circ) = #num("0.34") + #num("0.059")/2 log(#num("0.25")) = #qty(calc.round(E-Cu, digits: 2), "V")$
]

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [Pôle $+$ à droite (cuivre), pôle $-$ à gauche (zinc)])[Indiquer la polarité ($+$ ou $-$) de chaque demi-pile.][
        $E_ce("Cu") > E_ce("Zn")$ : le pôle $+$ est à droite (cuivre) et le pôle $-$ à gauche (zinc).
    ],
    question(réponse: [Cathode : cuivre ; anode : zinc])[Identifier alors l'anode et la cathode.][
        Le pôle $+$ (cuivre) est la cathode, siège de la réduction. Le pôle $-$ (zinc) est l'anode, siège de l'oxydation.
    ],
)
#set par(justify: true)

#question(réponse: [ⓒ et ⓓ])[
    Quelles propositions indiquent correctement le sens de déplacement des porteurs de charge ?
    #choix(colonnes: 1)[Dans les fils, les électrons se déplacent de la cathode vers l'anode.][Dans le pont salin, les anions se déplacent du compartiment de gauche vers celui de droite.][Dans les fils, les électrons se déplacent de l'anode vers la cathode.][Dans le pont salin, les cations se déplacent du compartiment de gauche vers celui de droite.]
][
    Réponses ⓒ et ⓓ. Dans les fils, les électrons vont de l'électrode de zinc (anode) vers celle de cuivre (cathode). Dans le pont salin, les cations vont vers le compartiment de droite, où des ions #ce("Cu^2+") sont consommés, et les anions vers celui de gauche, où des ions #ce("Zn^2+") sont formés : les solutions restent neutres.
]

#question(réponse: [$U_"co" = #qty(calc.round(U, digits: 2), "V")$])[Calculer la tension à vide $U_"co"$ de la pile (différence de potentiel à ses bornes).][
    $U_"co" = E_ce("Cu") - E_ce("Zn") = #num(calc.round(E-Cu, digits: 2)) - (#num(calc.round(E-Zn, digits: 2))) = #qty(calc.round(U, digits: 2), "V")$
]

// Cahier : −2,12·10² kJ/mol dans la table des réponses et « −eF U » dans le corrigé.
#question(réponse: [$Delta_r G = #quan[-214 kJ/mol]$])[Calculer l'enthalpie libre de réaction à #quan[25 °C].][
    Deux électrons sont échangés : $Delta_r G = -2 cal(F) U_"co" = -2 times #num("96500") times #num("1.11") = #quan[-214 kJ/mol]$.
]
