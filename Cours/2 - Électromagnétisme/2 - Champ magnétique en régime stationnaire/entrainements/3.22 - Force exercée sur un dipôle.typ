#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "3.22",
    titre: "Force exercée sur un dipôle",
    durée: 1,
)

Un dipôle de moment magnétique $va(m)$ dans un champ magnétostatique $va(B)_"ext"$ non uniforme subit la force $va(F) = -grad(E_p)$, avec $E_p = -va(m) dot va(B)_"ext"$. En coordonnées cylindriques, on a $grad(f(r)) = dv(f, r) er$.

#question(réponse: [$va(F) = -(mu_0 I m)/(2 pi r^2) er$])[
    Déterminer l'expression de $va(F)$ pour un dipôle qui serait de même direction et de même sens qu'un champ d'expression $va(B)_"ext" = (mu_0 I)/(2 pi r) etheta$ (fil rectiligne infini d'axe $(O z)$).
][
    Le dipôle est aligné sur le champ, donc $E_p = -m B_"ext" = -(mu_0 I m)/(2 pi r)$. On en déduit
    $ va(F) = grad((mu_0 I m)/(2 pi r)) = -(mu_0 I m)/(2 pi r^2) er $
]

#question(réponse: [ⓑ])[
    Vers quelles zones le dipôle est-il alors attiré ?
    #choix[celles de champ plus faible][celles de champ plus intense]
][
    Réponse ⓑ. La force est dirigée selon $-er$, donc vers le fil, là où le champ est le plus intense. Le dipôle tend à se déplacer de manière à diminuer son énergie potentielle.
]
