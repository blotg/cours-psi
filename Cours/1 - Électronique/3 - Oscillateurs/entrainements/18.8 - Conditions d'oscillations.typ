#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "18.8",
    titre: "Conditions d'oscillations",
    durée: 2,
)

Pour l'oscillateur de Wien précédent, on donne l'équation différentielle suivante :
$ dv(u_"s", t, 2) + (3 - A)/(R C) dv(u_"s", t) + 1/(R^2 C^2) u_"s" = 0 $

#question(réponse: [ⓐ])[
    Indiquer la condition théorique pour obtenir des oscillations sinusoïdales.
    #choix[$A = 3$][$A < 3$][$A > 3$]
][
    Réponse ⓐ. Il faut supprimer l'amortissement, donc le terme du premier ordre.
]

#question(réponse: [ⓔ])[
    Dans ce cas, indiquer la fréquence de ces oscillations sinusoïdales.
    #choix[$1/(2 pi) sqrt((3 - A)/(R C))$][$(3 - A)/(2 pi R C)$][$(R C)/(2 pi (3 - A))$][$(2 pi (3 - A))/(R C)$][$1/(2 pi R C)$][$1/(2 pi sqrt(R C))$]
][
    Réponse ⓔ. On a alors $dv(u_"s", t, 2) + omega_0^2 u_"s" = 0$, avec $omega_0 = 1/(R C)$, donc $f_0 = omega_0/(2 pi) = 1/(2 pi R C)$.
]

#question(réponse: [ⓐ])[
    Si $A < 3$, indiquer le comportement ultérieur.
    #choix[oscillations amorties][saturation][oscillations sinusoïdales]
][
    Réponse ⓐ. La tension s'amortit lors d'un régime pseudo-périodique jusqu'à une valeur nulle.
]

#question(réponse: [ⓑ])[
    Si $A > 3$, indiquer le comportement ultérieur.
    #choix[oscillations amorties][saturation][oscillations sinusoïdales]
][
    Réponse ⓑ. La tension s'amplifie jusqu'à la saturation de l'ALI.
]
