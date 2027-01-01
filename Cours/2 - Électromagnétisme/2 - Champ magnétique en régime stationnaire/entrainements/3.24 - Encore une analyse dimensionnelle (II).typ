#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "3.24",
    titre: "Encore une analyse dimensionnelle (II)",
    durée: 1,
    lettres: false,
)

#question(réponse: [ⓐ])[
    Quelle expression est homogène à une norme $B$ de champ magnétique si $I$ est une intensité électrique, $N$ un nombre de spires, $S$ une surface et $L$ une inductance ?
    #choix[$B = (L I)/(N S)$][$B = (L S)/(N I)$][$B = (N S)/(L I)$][$B = (N L)/(I S)$]
][
    Réponse ⓐ. Le flux du champ magnétique à travers les $N$ spires de section $S$ d'un solénoïde s'écrit $phi = N B S$. L'inductance propre $L$ relie ce flux à l'intensité : $phi = L I$. Donc $B = (L I)/(N S)$.
]
