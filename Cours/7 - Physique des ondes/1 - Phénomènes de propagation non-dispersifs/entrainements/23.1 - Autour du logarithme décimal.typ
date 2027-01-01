#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.1",
    titre: "Autour du logarithme décimal",
    durée: 1,
    sans-calculatrice: true,
)

Dans chaque cas, calculer la valeur du logarithme. On donne les valeurs suivantes :
$ log(2) approx #num("0.30") wide log(3) approx #num("0.48") wide log(4) approx #num("0.60") wide log(5) approx #num("0.70") $

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$log(6) approx #num("0.78")$])[$log(6)$][$log(6) = log(3) + log(2) approx #num("0.78")$],
    question(réponse: [$log(4 + 5) approx #num("0.96")$])[$log(4 + 5)$][$log(4 + 5) = log(3^2) = 2 log(3) approx #num("0.96")$],
    question(réponse: [$log(125) approx #num("2.1")$])[$log(125)$][$log(125) = log(5^3) = 3 log(5) approx #num("2.1")$],
)
