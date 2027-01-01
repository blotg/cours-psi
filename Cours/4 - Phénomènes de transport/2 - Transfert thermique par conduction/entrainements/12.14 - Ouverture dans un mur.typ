#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.14",
    titre: "Ouverture dans un mur",
    durée: 3,
)

Deux conducteurs thermiques (1) et (2) en _association parallèle_ ont des faces communes à la même température : ils sont donc soumis à la même différence de température. La conductance thermique $G_"th"$ équivalente est alors la somme des conductances thermiques de chaque conducteur : $G_"th" = 1/R_"th" = G_"th,1" + G_"th,2"$.

On considère un mur de surface $S_m$ et de conductance thermique $G_m$. On souhaite percer ce mur afin d'installer une fenêtre de surface $S_f$ et de conductance thermique $G_f$. On rappelle que la conductance thermique est l'inverse de la résistance thermique : $G = lambda S slash e$ pour un matériau de conductivité thermique $lambda$, d'épaisseur $e$ et de section $S$.

#question(réponse: [ⓐ])[
    La conductance thermique $G'_m$ du mur percé (mur seul après installation de la fenêtre) est :
    #choix[$(S_m - S_f)/S_m G_m$][$S_f/S_m G_m$][$G_m - G_f$][$G_m$]
][
    Réponse ⓐ. La conductance est proportionnelle à la surface du mur, qui passe de $S_m$ à $S_m - S_f$.
]

#question(réponse: [ⓒ])[
    La conductance thermique $G$ du dispositif (mur et fenêtre) après installation de la fenêtre est :
    #choix[$G_m + G_f$][$(G_m G_f)/(G_m + G_f)$][$G_m (1 - S_f/S_m) + G_f$][$(G_m S_m + G_f S_f)/(S_m + S_f)$]
][
    Réponse ⓒ. Le mur percé et la fenêtre sont en parallèle, donc leurs conductances s'ajoutent :
    $ G = G'_m + G_f = G_m (1 - S_f/S_m) + G_f $
]
