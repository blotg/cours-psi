#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "3.9",
    titre: "Analyse dimensionnelle et champ magnétique",
    durée: 1,
    lettres: false,
)

#question(réponse: [ⓓ])[
    Sachant que la force magnétique s'exprime comme $va(F) = q va(v) and va(B)$, avec $va(v)$ une vitesse, $q$ une charge électrique et $va(B)$ un champ magnétique, déterminer laquelle des expressions ci-dessous est homogène à la norme $B$ d'un champ magnétique si $m$ est une masse et $R$ un rayon.
    #choix[$(q v)/(m R)$][$(m R)/(q v)$][$(q R)/(m v)$][$(m v)/(q R)$]
][
    Réponse ⓓ. Le produit $q v B$ est homogène à une force. Avec $B = (m v)/(q R)$, on obtient $q v B = (m v^2)/R$. Or $m v^2$ est homogène à une énergie, et une énergie divisée par une longueur est homogène à une force, comme le montre le travail élémentaire $delta W = va(F) dot va(dd(ell))$.
]
