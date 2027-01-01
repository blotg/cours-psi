#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.3",
    titre: "Forces pressantes de l'atmosphère",
    durée: 1,
    sans-calculatrice: true,
)

#set par(justify: false)
#grid(
    columns: (1fr, 0.7fr, 1.7fr),
    column-gutter: 1em,
    question(réponse: [#quan[1e5 Pa]])[Donner l'ordre de grandeur de la pression atmosphérique en #unit("Pa").][
        Au niveau de la mer, elle vaut environ $#quan[1 bar] = #quan[1e5 Pa]$.
    ],
    question(réponse: [#quan[10 N/cm^2]])[L'exprimer en #unit("N/cm^2").][
        $#quan[1 Pa] = #quan[1 N/m^2]$ et $#quan[1 m^2] = #quan[1e4 cm^2]$, donc la pression vaut #quan[10 N/cm^2].
    ],
    question(réponse: [$F = #quan[100 N]$])[Quelle est l'intensité de la force à appliquer sur une surface de #quan[10 cm^2] pour exercer la pression de #quan[1 bar] ?][
        $F = P S = #quan[10 N/cm^2] times #quan[10 cm^2] = #quan[100 N]$
    ],
)
