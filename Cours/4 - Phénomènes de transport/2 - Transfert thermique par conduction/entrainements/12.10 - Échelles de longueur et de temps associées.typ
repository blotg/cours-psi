#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.10",
    titre: "Échelles de longueur et de temps associées",
    durée: 2,
)

#question(réponse: [ⓒ])[
    Les variations du champ de température $T("M", t)$ au sein d'un matériau homogène de diffusivité $D$ sont caractérisées par une longueur caractéristique $L$ et une durée caractéristique $tau$. Quelle proposition est correcte ?
    #choix[$tau = L/D$][$tau = L/D^2$][$tau = L^2/D$][$tau = D/L^2$]
][
    Réponse ⓒ. En ordre de grandeur, l'équation de la diffusion thermique $pdv(T, t) = D Delta T$ donne $1/tau = D/L^2$.
]

#question(réponse: [ⓑ])[
    Un œuf de poule a une longueur comprise entre #quan[5 cm] et #quan[6 cm] et une masse entre #quan[60 g] et #quan[70 g] alors qu'un œuf d'autruche a une longueur entre #quan[15 cm] et #quan[20 cm] et pèse environ #quan[1.6 kg]. Sachant que la cuisson à la coque d'un œuf de poule dure 4 minutes, cuire un œuf d'autruche à la coque nécessite environ :
    #choix[#quan[12 min]][#quan[36 min]][#quan[72 min]][#quan[400 min]]
][
    Réponse ⓑ. Les deux œufs ont à peu près la même diffusivité thermique $D$ et l'œuf d'autruche est environ 3 fois plus long, donc
    $ tau_"autruche"/tau_"poule" = (L_"autruche"/L_"poule")^2 approx 3^2 = 9 $
    La cuisson dure environ $9 times #quan[4 min] = #quan[36 min]$.
]
