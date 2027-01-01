#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.16",
    titre: "Scalaire ou vecteur ?",
    durée: 1,
)

Les différents opérateurs rencontrés peuvent être des opérateurs :
#choix(colonnes: 2)[scalaires s'appliquant à des scalaires][scalaires s'appliquant à des vecteurs][vectoriels s'appliquant à des scalaires][vectoriels s'appliquant à des vecteurs]

#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [ⓒ])[Quel cas correspond à l'opérateur « gradient » ?][
        Réponse ⓒ. Il ne faut pas oublier d'indiquer qu'il s'agit d'un opérateur vectoriel : $grad f$, avec une flèche.
    ],
    question(réponse: [ⓑ])[Quel cas correspond à l'opérateur « divergence » ?][
        Réponse ⓑ. $div va(A)$ est un scalaire, sans flèche, et son argument est un vecteur.
    ],
)

#question(réponse: [ⓓ])[
    Quel cas correspond à l'opérateur « rotationnel » ?
][
    Réponse ⓓ. Là encore, l'opérateur porte une flèche : $rot va(A)$.
]

#question(réponse: [ⓐ])[
    Quel cas correspond à l'opérateur « laplacien » appliqué à un champ scalaire ?
][
    Réponse ⓐ. $Delta f = div(grad f)$ est la divergence d'un vecteur, donc un scalaire.
]

#question(réponse: [ⓓ])[
    Quel cas correspond à l'opérateur « laplacien » appliqué à un champ vectoriel ?
][
    Réponse ⓓ. Ses composantes cartésiennes sont les laplaciens scalaires de celles du champ. Cela fait neuf dérivées secondes à calculer, dont beaucoup sont souvent nulles du fait des symétries et des invariances.
]
