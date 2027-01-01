#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "18.2",
    titre: "Des équations différentielles aux équations complexes",
    durée: 1,
)

Pour chacune des équations différentielles suivantes, exprimer l'équation complexe associée.

// Cahier, question b : « L²C² i » au lieu de « i/(LC) », ce qui n'est pas
// homogène aux autres termes, en i/s².
#set par(justify: false)
#v(0.3em)
#grid(
    columns: (1fr, 1.5fr),
    column-gutter: 1em,
    question(réponse: [$j omega underline(i) = -underline(i)/(R C)$])[$display(dv(i, t) = -i/(R C))$][
        Dériver revient à multiplier par $j omega$ :
        $ j omega underline(i) = -underline(i)/(R C) $
    ],
    question(réponse: [$(j omega)/tau underline(i) + underline(i)/(L C) - (j omega)^2 underline(i) = A$])[$display(1/tau dv(i, t) + i/(L C) - dv(i, t, 2) = A)$][
        Dériver deux fois revient à multiplier par $(j omega)^2$ :
        $ (j omega)/tau underline(i) + underline(i)/(L C) - (j omega)^2 underline(i) = A $
    ],
)
