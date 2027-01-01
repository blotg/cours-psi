#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "21.7",
    titre: "Contacteur",
    durée: 1,
)

L'inductance propre d'un contacteur est $L = (mu_0 mu_r N^2 S)/(l_1 + l_2 + 2 mu_r x)$, où $x$ est la largeur de l'entrefer. Déterminer l'énergie $cal(E)_"mag"$ stockée dans le contacteur lorsqu'il est parcouru par un courant $i$ puis la force $F$ exercée sur la partie mobile.

_On rappelle que l'énergie magnétique est liée à l'inductance propre par $cal(E)_"mag" = 1/2 L i^2$. Pour un mouvement de translation, la force est la dérivée de l'énergie stockée dans l'entrefer par rapport à la largeur de l'entrefer :_ $F = lr(pdv(cal(E)_"mag", x) \))_i$.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$cal(E)_"mag" = (mu_0 mu_r N^2 S i^2)/(2 (l_1 + l_2 + 2 mu_r x))$])[$cal(E)_"mag"$][
        $ cal(E)_"mag" = 1/2 L i^2 = (mu_0 mu_r N^2 S i^2)/(2 (l_1 + l_2 + 2 mu_r x)) $
    ],
    question(réponse: [$F = -(mu_0 mu_r^2 N^2 S i^2)/(l_1 + l_2 + 2 mu_r x)^2$])[$F$][
        $ F = lr(pdv(cal(E)_"mag", x) \))_i = -(mu_0 mu_r^2 N^2 S i^2)/(l_1 + l_2 + 2 mu_r x)^2 $
        La force est négative : elle tend à fermer l'entrefer.
    ],
)
