#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.7",
    titre: "Grandeurs caractéristiques",
    durée: 1,
)

On montre que dans le cas d'une diffusion à une dimension suivant l'axe $(O x)$, l'équation de diffusion s'écrit sous la forme $pdv(n, t) = D pdv(n, x, 2)$.

#question(réponse: [ⓓ])[
    Quelle est l'expression de la longueur caractéristique $L$ en fonction de son temps caractéristique $tau$ ?
    #choix[$L = sqrt(D/tau)$][$L = sqrt(D)/tau$][$L = D tau^2$][$L = sqrt(D tau)$]
][
    Réponse ⓓ. En notant $n^star$ l'ordre de grandeur de $n$, l'équation de diffusion donne $n^star/tau = D n^star/L^2$.
]

#question(réponse: [ⓐ])[
    Réciproquement, quelle est l'expression du temps caractéristique $tau$ du phénomène en fonction de sa longueur caractéristique $L$ ?
    #choix[$tau = L^2/D$][$tau = L^2 D$][$tau = L/sqrt(D)$][$tau = L sqrt(D)$]
][
    Réponse ⓐ, d'après la même relation.
]
