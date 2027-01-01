#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.17",
    titre: "Calcul de gradients en coordonnées sphériques",
    durée: 2,
)

// Cahier : « un repère cylindrique ».
On munit l'espace d'un repère sphérique dont le système de coordonnées est noté $(r, theta, phi)$. On donne l'expression de l'opérateur gradient dans ce système de coordonnées :
$ grad (f(r, theta, phi)) = pdv(f, r) er + 1/r pdv(f, theta) etheta + 1/(r sin(theta)) pdv(f, phi) ephi $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.9em,
    question(réponse: [$er + (2 a)/r etheta - (6 b)/(r sin(theta) phi^2) ephi$])[$grad (r + 2 a theta + (6 b)/phi)$][
        $pdv(f, r) = 1$, $pdv(f, theta) = 2 a$ et $pdv(f, phi) = -(6 b)/phi^2$, donc le gradient s'écrit
        $ er + (2 a)/r etheta - (6 b)/(r sin(theta) phi^2) ephi $
    ],
    question(réponse: [$3 r^2 sin^2(theta - phi) (sin(theta - phi) er + cos(theta - phi) etheta - cos(theta - phi)/sin(theta) ephi)$])[$grad ((r sin(theta - phi))^3)$][
        // Cahier : ∂f/∂φ = −cos(θ − φ) sin²(θ − φ) sin(θ) ; le résultat final est juste.
        $
                pdv(f, r) & = 3 r^2 sin^3(theta - phi) \
            pdv(f, theta) & = 3 r^3 cos(theta - phi) sin^2(theta - phi) = -pdv(f, phi)
        $
        donc le gradient s'écrit
        $ 3 r^2 sin^2(theta - phi) (sin(theta - phi) er + cos(theta - phi) etheta - cos(theta - phi)/sin(theta) ephi) $
    ],

    question(réponse: [$2 r sqrt(phi) sin(theta) er + r sqrt(phi) cos(theta) etheta + r/(2 sqrt(phi)) ephi$])[$grad (r^2 sqrt(phi) sin(theta))$][
        // Cahier : 2 sin(θ), r cos(θ) et r sin(θ)/(2φ) ; il manque un facteur r√φ dans
        // chacune des dérivées. Le résultat final est juste.
        $pdv(f, r) = 2 r sqrt(phi) sin(theta)$, $pdv(f, theta) = r^2 sqrt(phi) cos(theta)$ et $pdv(f, phi) = (r^2 sin(theta))/(2 sqrt(phi))$, donc le gradient s'écrit
        $ 2 r sqrt(phi) sin(theta) er + r sqrt(phi) cos(theta) etheta + r/(2 sqrt(phi)) ephi $
    ],
    question(réponse: [$1/(r cos^2 (theta)) etheta$])[$grad (tan(theta))$][
        La seule dérivée partielle non nulle est celle par rapport à $theta$, et $dv(, theta) tan(theta) = 1/(cos^2 (theta))$. Le gradient s'écrit
        $ 1/(r cos^2 (theta)) etheta $
    ],
)
