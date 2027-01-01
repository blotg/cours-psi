#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "18.1",
    titre: "Des équations complexes aux équations différentielles",
    durée: 2,
)

Pour chacune des équations complexes suivantes, exprimer l'équation différentielle associée.

// Cahier, question c : « jRCω u + ω₀² u + ω² u = A », qui n'est pas homogène
// (RCω est sans dimension, ω₀² est en s⁻²) : RC est passé au dénominateur.
#set par(justify: false)
#v(0.3em)
#grid(
    columns: (0.8fr, 1.15fr, 1.1fr, 1.25fr),
    column-gutter: 0.8em,
    question(réponse: [$dv(u, t) + u/tau = 0$])[$display(j omega underline(u) + underline(u)/tau = 0)$][
        On remplace une multiplication par $j omega$ par une dérivée temporelle :
        $ dv(u, t) + u/tau = 0 $
    ],
    question(réponse: [$1/tau dv(u, t) + omega_0^2 u + dv(u, t, 2) = 0$])[$display((j omega)/tau underline(u) + omega_0^2 underline(u) + (j omega)^2 underline(u) = 0)$][
        $(j omega)^2$ correspond à une dérivée seconde :
        $ 1/tau dv(u, t) + omega_0^2 u + dv(u, t, 2) = 0 $
    ],
    question(réponse: [$1/(R C) dv(u, t) + omega_0^2 u - dv(u, t, 2) = A$])[$display((j omega)/(R C) underline(u) + omega_0^2 underline(u) + omega^2 underline(u) = A)$][
        $omega^2 underline(u) = -(j omega)^2 underline(u)$, donc
        $ 1/(R C) dv(u, t) + omega_0^2 u - dv(u, t, 2) = A $
    ],
    question(réponse: [$1/tau dv(u, t) + omega_0^2 u + dv(u, t, 2) = 0$])[$display(1/(omega_0 tau) underline(u) - j omega_0/omega underline(u) + j omega/omega_0 underline(u) = A)$][
        On multiplie par $j omega omega_0$ :
        $ (j omega)/tau underline(u) + omega_0^2 underline(u) + (j omega)^2 underline(u) = j omega omega_0 A $
        $A$ est constant, donc
        $ 1/tau dv(u, t) + omega_0^2 u + dv(u, t, 2) = omega_0 dv(A, t) = 0 $
    ],
)
