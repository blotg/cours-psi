#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "27.1",
    titre: "Quelle est la bonne formule ?",
    durée: 1,
)

// Cahier : « travail indiqué massique » et « puissance indiquée », synonymes
// de ceux du cours.
Dans ces expressions, $w_i$ représente un travail utile massique, $cal(P)_i$ une puissance utile, $Delta P$ une perte de charge en pression et $Delta h$ une perte de charge en hauteur. Les équations suivantes sont-elles homogènes ?

#set par(justify: false)
#grid(
    columns: (1fr, 1.5fr),
    column-gutter: 1em,
    question(réponse: [Non homogène])[
        $(v_"s"^2/2) = rho w_i$
    ][
        Non homogène. Le membre de gauche est une énergie massique : le facteur $rho$ est en trop dans le membre de droite.
    ],
    question(réponse: [Homogène])[
        $D_m (P_"s"/rho) = cal(P)_i$
    ][
        Homogène. Le membre de gauche est un débit massique (en #unit("kg/s")) multiplié par une énergie massique (en #unit("J/kg")) : c'est une puissance.
    ],
)
#grid(
    columns: (1.25fr, 1fr),
    column-gutter: 1em,
    question(réponse: [Non homogène])[
        $D_m (P_"s"/rho + v_"s"^2/2 + g z_"s") - D_m (P_"e"/rho + v_"e"^2/2 + g z_"e") = -D_m Delta P$
    ][
        Non homogène. Il manque un $rho$ au dénominateur dans le membre de droite, qui devrait s'écrire $-D_m (Delta P)/rho$.
    ],
    question(réponse: [Homogène])[
        $(P_"s"/(rho g) + v_"s"^2/(2 g) + z_"s") - (P_"e"/(rho g) + v_"e"^2/(2 g) + z_"e") = -Delta h$
    ][
        Homogène. Tous les termes sont des longueurs : la différence mesure directement la perte de charge en hauteur.
    ],
)
