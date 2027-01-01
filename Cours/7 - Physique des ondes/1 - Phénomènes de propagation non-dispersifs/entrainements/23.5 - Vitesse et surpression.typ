#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.5",
    titre: "Vitesse et surpression",
    durée: 2,
)

Lors du passage d'une onde acoustique dans un fluide de masse volumique $rho_0$, la surpression $p$ et la vitesse du fluide $va(v)_1$ sont reliées par l'équation d'Euler linéarisée : $rho_0 pdv(va(v)_1, t) = -grad p$. Dans chaque cas, déterminer l'expression de $va(v)_1$. _Toute constante d'intégration sera supposée nulle._

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$va(v)_1 = (k p_1)/(rho_0 omega) cos(k x - omega t) ex$])[$p(x, t) = p_1 cos(k x - omega t)$][
        // Cahier : « −grad p = p₁ k sin(ωt − kx) e_x », de signe opposé.
        $-grad p = k p_1 sin(k x - omega t) ex$, donc
        $ va(v)_1 = (k p_1)/(rho_0 omega) cos(k x - omega t) ex $
    ],
    question(réponse: [$va(v)_1 = (k p_1)/(rho_0 omega) sin(k x) sin(omega t) ex$])[$p(x, t) = p_1 cos(k x) cos(omega t)$][
        $-grad p = k p_1 sin(k x) cos(omega t) ex$, donc
        $ va(v)_1 = (k p_1)/(rho_0 omega) sin(k x) sin(omega t) ex $
    ],
)

#question(réponse: [$va(v)_1 = A/(rho_0 omega r) (-1/r sin(k r - omega t) + k cos(k r - omega t)) er$])[$p(r, t) = A/r cos(k r - omega t)$ avec $grad p = pdv(p, r) er$][
    $-grad p = A/r (1/r cos(k r - omega t) + k sin(k r - omega t)) er$. On intègre par rapport au temps et on divise par $rho_0$ :
    $ va(v)_1 = A/(rho_0 omega r) (-1/r sin(k r - omega t) + k cos(k r - omega t)) er $
]
