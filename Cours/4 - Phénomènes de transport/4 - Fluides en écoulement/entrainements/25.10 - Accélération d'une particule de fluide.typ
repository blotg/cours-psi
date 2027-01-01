#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "25.10",
    titre: "Accélération d'une particule de fluide",
    durée: 2,
)

L'accélération d'une particule de fluide $va(a)_"M" (t)$ se calcule avec la dérivée particulaire du champ de vitesse :
$ va(a)_"M" (t) = partdv(va(v)_"M" (t)) = pdv(va(v)(x, y, z, t), t) + (va(v)(x, y, z, t) dot grad) va(v)(x, y, z, t) $
On étudie un écoulement uniforme de la forme $va(v)(x, y, z, t) = v_0 ey$.

#set par(justify: false)
#grid(
    columns: (1fr, 1.25fr, 0.9fr),
    column-gutter: 1em,
    question(réponse: [$pdv(va(v), t) = va(0)$])[Calculer l'accélération locale de la particule $pdv(va(v)(x, y, z, t), t)$.][
        $pdv(va(v), t) = pdv((v_0 ey), t) = va(0)$
    ],
    question(réponse: [$(va(v) dot grad) va(v) = va(0)$])[Calculer l'accélération convective de la particule $(va(v)(x, y, z, t) dot grad) va(v)(x, y, z, t)$.][
        $(va(v) dot grad) va(v) = v_0 pdv((v_0 ey), y) = va(0)$
    ],
    question(réponse: [$va(a)_"M" = va(0)$])[En déduire l'accélération de la particule.][
        $va(a)_"M" = va(0) + va(0) = va(0)$
    ],
)
