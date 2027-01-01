#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "11.6",
    titre: "Analogie thermique/électrique",
    durée: 1,
)

Une inhomogénéité spatiale de température $T_1 - T_2$ se traduit par un transport d'énergie caractérisé par le flux $Phi$. Ceci est analogue au transport de charges caractérisé par une intensité $I$ causé par une inhomogénéité de potentiel électrique #box($V_1 - V_2$). Ainsi un conducteur électrique élémentaire de section $S$, de longueur $ell$ et de conductivité électrique $gamma$ est caractérisé par une résistance $R = ell/(gamma S)$ permettant grâce à la loi d'Ohm $V_1 - V_2 = R I$ de déterminer $I$ à partir de $V_1 - V_2$.

Le flux thermique $Phi$ est proportionnel à $T_1 - T_2$ en régime stationnaire. En utilisant l'analogie électrique, on peut définir une « résistance thermique ».

#question(réponse: [ⓑ])[
    La contrainte imposée au conducteur thermique $T_1 - T_2$ est l'analogue de celle imposée à un conducteur électrique :
    #choix[$gamma$][$V_1 - V_2$][$I$][$R$]
][
    Réponse ⓑ. La contrainte est due à l'inhomogénéité spatiale d'une grandeur intensive : la température ou le potentiel.
]

#question(réponse: [ⓒ])[
    Quelle grandeur, dans la liste suivante, est l'analogue électrique du flux thermique $Phi$ ?
    #choix[$gamma$][$V_1 - V_2$][$I$][$R$]
][
    Réponse ⓒ. La réponse à la contrainte est le flux d'une grandeur, énergie ou charge, qui tend à diminuer l'inhomogénéité.
]

#question(réponse: [ⓓ])[
    Pour caractériser le conducteur thermique, on introduit une « résistance thermique », analogue de :
    #choix[$gamma$][$V_1 - V_2$][$I$][$R$]
][
    Réponse ⓓ. Elle relie la contrainte et la réponse, proportionnelles dans les deux cas : $T_1 - T_2 = R_"th" Phi$ et $V_1 - V_2 = R I$.
]

#question(réponse: [ⓐ])[
    Quelle grandeur, dans la liste suivante, est l'analogue électrique de $lambda$ ?
    #choix[$gamma$][$V_1 - V_2$][$I$][$R$]
][
    Réponse ⓐ. $R_"th" = ell/(lambda S)$ est l'analogue de $R = ell/(gamma S)$. Les deux conductivités sont des propriétés intrinsèques du milieu.
]
