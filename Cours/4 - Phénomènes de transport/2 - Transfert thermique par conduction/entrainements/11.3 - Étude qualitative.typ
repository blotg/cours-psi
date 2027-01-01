#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "11.3",
    titre: "Étude qualitative",
    durée: 1,
)

L'équation de diffusion caractérise l'évolution temporelle du profil de température dans un matériau. En raisonnant en ordre de grandeur, cette équation fait le lien entre un temps caractéristique $tau$ et une longueur caractéristique de diffusion $L$ : #box($L = sqrt(D tau)$) où $D = lambda/(mu c)$ est le coefficient de diffusion thermique.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5em,
    [
        Par combien est multipliée la longueur caractéristique de diffusion lorsque l'on double :
        #question(réponse: [$L$ est multipliée par $sqrt(2)$])[la conductivité du matériau ?][
            $D$ est doublé et $L = sqrt(D tau)$, donc $L$ est multipliée par $sqrt(2)$.
        ]
        #question(réponse: [$L$ est multipliée par $1/sqrt(2)$])[la capacité thermique du matériau ?][
            $D$ est divisé par 2, donc $L$ est multipliée par $1/sqrt(2)$.
        ]
    ],
    [
        Par combien est multiplié le temps caractéristique de diffusion si on double :
        #question(réponse: [$tau$ est multiplié par 4])[la longueur du matériau $L$ ?][
            $tau = L^2/D$, donc $tau$ est multiplié par 4.
        ]
        #question(réponse: [$tau$ est multiplié par 2])[la masse volumique $mu$ ?][
            $D$ est divisé par 2, donc $tau$ est multiplié par 2.
        ]
    ],
)
