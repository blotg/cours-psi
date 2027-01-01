#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.12",
    titre: "Étudier l'influence de paramètres sur un équilibre",
    durée: 3,
)

// Les trois mêmes propositions reviennent à cinq questions.
#let sens = choix[sans évolution][sens direct][sens inverse]

On considère une transformation chimique endothermique, dont l'équation de réaction est :
$ ce("CH4(g)") + ce("H2O(g)") = ce("CO(g)") + 3 thin ce("H2(g)") $

La loi de van ’t Hoff précise qu'une augmentation isobare de température appliquée à un système physico-chimique initialement dans un état d'équilibre provoque une évolution dans le sens endothermique de la réaction modélisant la transformation. Le système a donc tendance à réagir de façon à s'opposer aux changements imposés afin de compenser cette perturbation, jusqu'à l'établissement d'un nouvel état d'équilibre. De même, une augmentation isotherme de la pression déplace l'équilibre dans le sens d'une diminution de la quantité de matière totale de gaz.

#question(réponse: [ⓑ])[
    Déterminer le sens d'évolution du système lors d'une augmentation isobare de la température.
    #sens
][
    Réponse ⓑ. La réaction est endothermique dans le sens direct.
]

#question(réponse: [ⓐ])[
    Indiquer l'expression correcte du quotient réactionnel de l'équilibre précédent.
    #v(0.3em)
    #choix[$display(Q = (x_ce("H2")^3 x_ce("CO"))/(x_ce("CH4") x_ce("H2O")) (P_"tot"/P^circ)^2)$][$display(Q = (x_ce("H2")^3 x_ce("CO"))/(x_ce("CH4") x_ce("H2O")) (P^circ/P_"tot")^2)$][$display(Q = (x_ce("CH4") x_ce("H2O"))/(x_ce("H2")^3 x_ce("CO")) (P_"tot"/P^circ)^2)$]
][
    Réponse ⓐ. L'activité d'un gaz est $P_i/P^circ$, avec $P_i = x_i P_"tot"$ :
    $ Q = (P_ce("H2")^3 P_ce("CO"))/(P_ce("CH4") P_ce("H2O") (P^circ)^2) = (x_ce("H2")^3 x_ce("CO"))/(x_ce("CH4") x_ce("H2O")) (P_"tot"/P^circ)^2 $
]

#question(réponse: [ⓒ])[
    Indiquer le sens d'évolution du système lors d'une augmentation isotherme de la pression.
    #sens
][
    Réponse ⓒ. Une augmentation isotherme de la pression totale augmente $Q$ sans modifier $K^circ$. Pour revenir à l'équilibre, $Q$ doit diminuer : le système évolue dans le sens inverse, celui de la diminution de la quantité de matière de gaz.
]

#question(réponse: [ⓐ])[
    Indiquer l'expression correcte du quotient réactionnel de l'équilibre précédent.
    #v(0.3em)
    #choix[$display(Q = (n_ce("H2")^3 n_ce("CO"))/(n_ce("CH4") n_ce("H2O") n_"tot"^2) (P_"tot"/P^circ)^2)$][$display(Q = (n_ce("H2")^3 n_ce("CO"))/(n_ce("CH4") n_ce("H2O") n_"tot"^2) (P^circ/P_"tot")^2)$][$display(Q = (n_ce("H2")^3 n_ce("CO") n_"tot"^2)/(n_ce("CH4") n_ce("H2O")) (P_"tot"/P^circ)^2)$]
][
    Réponse ⓐ. On remplace chaque fraction molaire $x_i$ par $n_i/n_"tot"$ dans l'expression de la question b) : il reste $n_"tot"^2$ au dénominateur.
]

// Cahier : « l'augmentation de n(H2) étant plus importante que celle de n_tot » ;
// les deux augmentent de la même quantité, c'est n(H2)³/n_tot² qu'il faut regarder.
#question(réponse: [ⓒ])[
    En déduire le sens d'évolution du système lors de l'ajout isotherme et isobare de dihydrogène #ce("H2").
    #sens
][
    Réponse ⓒ. L'ajout de dihydrogène augmente autant $n_ce("H2")$ que $n_"tot"$. Comme $n_ce("H2") < n_"tot"$, l'augmentation relative de $n_ce("H2")$ est la plus grande : le rapport $n_ce("H2")^3/n_"tot"^2$ augmente, donc $Q$ aussi. Pour revenir à l'équilibre, $Q$ doit diminuer : le système évolue dans le sens inverse.
]

#question(réponse: [ⓑ])[
    En déduire le sens d'évolution du système lors de l'ajout isotherme et isobare d'eau #ce("H2O").
    #sens
][
    Réponse ⓑ. L'ajout d'eau augmente $n_ce("H2O")$ et $n_"tot"$, tous deux au dénominateur : $Q$ diminue. Pour revenir à l'équilibre, $Q$ doit augmenter : le système évolue dans le sens direct.
]

#question(réponse: [ⓑ])[
    Déterminer le sens d'évolution du système lors de l'ajout isotherme et isobare de diazote #ce("N2").
    #sens
][
    Réponse ⓑ. Le diazote est spectateur : son ajout n'augmente que $n_"tot"$, donc $Q$ diminue. Pour revenir à l'équilibre, $Q$ doit augmenter : le système évolue dans le sens direct.
]
