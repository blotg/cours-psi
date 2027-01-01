#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "20.3",
    titre: "Conception d'un transformateur",
    durée: 1,
    sans-calculatrice: true,
)

On considère un transformateur idéal alimenté en tension efficace #quan[230 V] et parcouru par un courant de #quan[1.0 A] efficace. Le primaire est constitué de 500 spires. Le secondaire est connecté à une résistance de charge.

#question(réponse: [$N_2 = 375$ spires])[De combien de spires doit être constitué le secondaire pour abaisser la tension de #quan[25.0 %] ?][
    Le rapport de transformation est $m = N_2/N_1 = U_(2,"eff")/U_(1,"eff") = #num("0.750")$, donc $N_2 = #num("0.750") times 500 = 375$ spires.
]

#question(réponse: [$N_2 = 250$ spires])[De combien de spires doit être constitué le secondaire pour obtenir un courant de valeur efficace #quan[2.0 A] en sortie ?][
    $I_(2,"eff")/I_(1,"eff") = 1/m = N_1/N_2 = 2$, donc $N_2 = 500/2 = 250$ spires. Il n'y a pas de signe ici, car une intensité efficace est positive.
]

#question(réponse: [$U_(2,"eff") = #quan[92 V]$ et $I_(2,"eff") = #quan[2.5 A]$])[Le secondaire est constitué de 200 spires. Calculer les valeurs efficaces de la tension et de l'intensité obtenues en sortie du transformateur.][
    $m = 200/500 = 2/5$, donc $U_(2,"eff") = m U_(1,"eff") = 2/5 times #quan[230 V] = #quan[92 V]$ et $I_(2,"eff") = I_(1,"eff")/m = 5/2 times #quan[1.0 A] = #quan[2.5 A]$.
]

#grid(
    columns: (1.2fr, 1fr),
    column-gutter: 1.5em,
    question(réponse: [$P_2 = #quan[230 W]$])[Calculer la puissance moyenne fournie en sortie.][
        // Cahier : « la puissance moyenne fournie par la charge ».
        La charge est purement résistive, donc son facteur de puissance vaut 1. La puissance moyenne qu'elle reçoit est $P_2 = U_(2,"eff") I_(2,"eff") = #quan[92 V] times #quan[2.5 A] = #quan[230 W]$.
    ],
    question(réponse: [#quan[230 W]])[Calculer la puissance moyenne absorbée en entrée.][
        Le transformateur est idéal : il absorbe en entrée la puissance qu'il fournit en sortie, #quan[230 W].
    ],
)
