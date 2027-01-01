#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "31.13",
    titre: "Application à la métallurgie",
    durée: 2,
)

// Cahier : production d'étain, à 0,05 V (voir le 31.11) ; à la question c), les
// propositions étaient 0,25 V, 0,55 V, 1,00 V et 1,70 V (réponse ⓓ).
L'électrolyse de l'entrainement 31.11 est réalisée dans le contexte de la production de cuivre par hydrométallurgie : le but est d'obtenir un dépôt de cuivre à la cathode, l'argent et le plomb étant des impuretés qui ne doivent pas se déposer.

#question(réponse: [$2 thin ce("Cu^2+(aq)") + 2 thin ce("H2O(l)") --> 2 thin ce("Cu(s)") + ce("O2(g)") + 4 thin ce("H+(aq)")$])[
    Écrire l'équation de la réaction d'électrolyse que l'on souhaite réaliser.
][
    À la cathode, #ce("Cu^2+") est réduit en #ce("Cu") ; à l'anode, l'eau est toujours oxydée en dioxygène :
    $ 2 thin ce("Cu^2+(aq)") + 2 thin ce("H2O(l)") --> 2 thin ce("Cu(s)") + ce("O2(g)") + 4 thin ce("H+(aq)") $
]

#question(réponse: [ⓒ])[
    Quelle(s) impureté(s) doivent impérativement être éliminée(s) avant l'électrolyse ?
    #choix[#ce("Ag+") et #ce("Pb^2+")][#ce("Pb^2+") seulement][#ce("Ag+") seulement][Aucune]
][
    Réponse ⓒ. L'argent se dépose pour une tension plus faible que le cuivre : s'il en reste dans la solution, il se dépose aussi. Le plomb, lui, ne se dépose que pour une tension plus élevée : il ne gêne pas.
]

#question(réponse: [ⓓ])[
    Quelle est la tension minimale à imposer pour que la réaction souhaitée ait lieu ?
    #choix[#quan[0.30 V]][#quan[0.50 V]][#quan[0.75 V]][#quan[1.45 V]]
][
    Réponse ⓓ. $U_"s,Cu" = (#num("1.05") + #num("0.70")) - #num("0.30") = #quan[1.45 V]$
]

#question(réponse: [ⓑ et ⓒ])[
    En pratique, la tension à imposer est supérieure à cette valeur seuil. Pourquoi ?
    #choix(colonnes: 1)[Le rendement de l'électrolyse n'est pas de #quan[100 %].][Accélérer la réaction demande une tension plus élevée.][La solution électrolytique se comporte comme une résistance, ce qui ajoute une contribution ohmique.][Des réactions parasites sont à prendre en compte.]
][
    Réponses ⓑ et ⓒ. À la tension de seuil, le courant est presque nul, donc la vitesse de réaction aussi : d'après les courbes, un courant plus élevé demande une tension plus élevée. La chute ohmique dans la solution s'y ajoute. Les réactions parasites diminuent le rendement, mais ne changent pas la tension à imposer.
]
