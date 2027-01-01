#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.24",
    titre: "Calcul de divergence de champ électrostatique",
    durée: 1,
    lettres: false,
)

Le champ électrique et sa divergence en coordonnées cylindriques sont respectivement
$ va(E) = E_r er + E_theta etheta + E_z ez quad "et" quad div va(E) = 1/r pdv((r E_r), r) + 1/r pdv(E_theta, theta) + pdv(E_z, z) $

#question(réponse: [$div va(E)_1 = 0$ pour $r > 0$])[
    Exprimer la divergence du champ $va(E)_1 = alpha/r er$ avec $alpha$ une constante.
][
    Seule la composante radiale est non nulle, et $r E_r = alpha$ est constant : $div va(E)_1 = 1/r pdv(alpha, r) = 0$ pour $r > 0$.

    C'est le champ créé par un fil infini uniformément chargé : l'espace qui l'entoure est vide de charges.
]
