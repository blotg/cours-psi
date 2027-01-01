#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "3.23",
    titre: "Encore une analyse dimensionnelle (I)",
    durée: 1,
    lettres: false,
)

#question(réponse: [ⓒ])[
    Quelle expression est homogène à la norme $B$ d'un champ magnétique si $I$ est une intensité électrique, $mu_0$ la perméabilité magnétique du vide et $R$ un rayon ?
    #choix[$I/(2 pi R)$][$(2 pi R mu_0)/I$][$(mu_0 I)/(2 pi R)$][$(2 pi mu_0)/(I R)$]
][
    Réponse ⓒ. D'après le théorème d'Ampère, la circulation du champ magnétostatique est homogène à $mu_0 I$. Le long d'un cercle de rayon $R$ dont l'axe est un fil infini, elle vaut $2 pi R B$.
]
