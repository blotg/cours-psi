#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "25.7",
    titre: "Caractère divergent d'un écoulement",
    durée: 1,
)

Un écoulement incompressible vérifie la relation suivante en tout point :
$ div va(v)(x, y, z, t) = pdv(v_x (x, y, z, t), x) + pdv(v_y (x, y, z, t), y) + pdv(v_z (x, y, z, t), z) = 0 $
On considère l'écoulement uniforme suivant : $va(v)(x, y, z, t) = v_0 ey$.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.75em,
    question(réponse: [$div va(v) = 0$])[Calculer la divergence de cet écoulement.][
        // Cahier : « div(v₀ e_z) », alors que l'écoulement est selon e_y.
        $div va(v) = pdv(v_0, y) = 0$, car $v_0$ est uniforme.
    ],
    question(réponse: [Oui])[Est-ce que l'écoulement est incompressible ?][
        Oui, car $div va(v) = 0$ en tout point.
    ],

    question(réponse: [Non])[Un écoulement caractérisé par son champ de vitesse #box($va(v) = k x ex + k y ey$) ($k != 0$ constante) est-il incompressible ?][
        Non : $div va(v) = pdv((k x), x) + pdv((k y), y) = 2 k != 0$. L'écoulement est compressible.
    ],
    question(réponse: [Oui])[Un écoulement caractérisé par son champ de vitesse de la forme $va(v) = k z ex$ (dit écoulement de Couette plan) est-il incompressible ?][
        Oui : $div va(v) = pdv((k z), x) = 0$.
    ],
)
