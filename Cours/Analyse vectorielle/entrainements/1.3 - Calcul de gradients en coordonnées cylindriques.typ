#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.3",
    titre: "Calcul de gradients en coordonnées cylindriques",
    durée: 2,
)

On munit l'espace d'un repère cylindrique dont le système de coordonnées est noté $(r, theta, z)$. On donne l'expression de l'opérateur gradient dans ce système de coordonnées :
$ grad (f(r, theta, z)) = pdv(f, r) er + 1/r pdv(f, theta) etheta + pdv(f, z) ez $

#block(sticky: true, spacing: 0.75em)[Développer les expressions suivantes :]

#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.9em,
    question(réponse: [$-((2 r)/a + 2 theta) er - 2 etheta + 3 ez$])[$grad (3 z - r^2/a - 2 r theta)$][
        $pdv(f, r) = -(2 r)/a - 2 theta$, $pdv(f, theta) = -2 r$ et $pdv(f, z) = 3$, donc le gradient s'écrit
        $ -((2 r)/a + 2 theta) er - 2 etheta + 3 ez $
    ],
    question(réponse: [$-(2 a^2)/r^3 exp(5 theta) er + (5 a^2)/r^3 exp(5 theta) etheta$])[$grad (a^2/r^2 exp(5 theta))$][
        $pdv(f, r) = -(2 a^2)/r^3 exp(5 theta)$, $pdv(f, theta) = (5 a^2)/r^2 exp(5 theta)$ et $pdv(f, z) = 0$, donc le gradient s'écrit
        $ -(2 a^2)/r^3 exp(5 theta) er + (5 a^2)/r^3 exp(5 theta) etheta $
    ],

    question(réponse: [$r/sqrt(r^2 - a^2) er$])[$grad (sqrt(r^2 - a^2))$][
        $f$ ne dépend que de $r$ :
        $ r/sqrt(r^2 - a^2) er $
    ],
    question(réponse: [$28 (theta r^3)/a^4 er + 7 r^3/a^4 etheta + 1/z ez$])[$grad (7 theta (r/a)^4 + ln(z/b))$][
        // Cahier : ∂f/∂θ = 7 r²/a⁴ ; le résultat final est juste.
        $pdv(f, r) = 28 (theta r^3)/a^4$, $pdv(f, theta) = 7 r^4/a^4$ et $pdv(f, z) = 1/z$, donc le gradient s'écrit
        $ 28 (theta r^3)/a^4 er + 7 r^3/a^4 etheta + 1/z ez $
    ],

    question(réponse: [$-(z sin(theta))/r^2 er + (z cos(theta))/r^2 etheta + sin(theta)/r ez$])[$grad (z/r sin(theta))$][
        $pdv(f, r) = -(z sin(theta))/r^2$, $pdv(f, theta) = (z cos(theta))/r$ et $pdv(f, z) = sin(theta)/r$, donc le gradient s'écrit
        $ -(z sin(theta))/r^2 er + (z cos(theta))/r^2 etheta + sin(theta)/r ez $
    ],
)
