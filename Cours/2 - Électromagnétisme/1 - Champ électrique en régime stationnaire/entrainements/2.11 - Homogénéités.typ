#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.11",
    titre: "Homogénéités",
    durée: 1,
)

// Cahier : q et e ne sont pas définis.
Dans les expressions suivantes, $rho$, $sigma$ et $lambda$ sont des densités de charge volumique, surfacique et linéique. Le potentiel électrique est noté $V$, $q$ est une charge, $e$ est la charge élémentaire et $a$, $ell$, $h$ et $r$ sont des longueurs.

#question(réponse: [ⓒ et ⓓ])[
    Parmi les expressions suivantes, identifier celles qui sont homogènes à une charge électrique.
    #choix[$4 pi a^2 rho$][$lambda pi a^2$][$rho pi a^2 h$][$(sigma ell^3)/a$]
][
    Réponses ⓒ et ⓓ : une densité volumique multipliée par un volume, une densité surfacique multipliée par une surface. L'expression ⓐ est en #unit("C/m") et l'expression ⓑ en #unit("C m").
]

#question(réponse: [ⓐ et ⓓ])[
    Parmi les expressions suivantes, identifier celles qui sont homogènes à un champ électrique.
    #choix[$sigma/epsilon_0$][$(V_2 - V_1) e$][$q^2/(4 pi epsilon_0 r)$][$(rho r)/epsilon_0$]
][
    Réponses ⓐ et ⓓ. $sigma/epsilon_0$ est le champ dans un condensateur plan, et $rho r$ est homogène à une densité surfacique de charge. Les expressions ⓑ et ⓒ sont homogènes à des énergies.
]
