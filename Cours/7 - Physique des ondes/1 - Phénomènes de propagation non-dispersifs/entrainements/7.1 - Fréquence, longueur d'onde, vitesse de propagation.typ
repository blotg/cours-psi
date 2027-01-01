#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.1",
    titre: "Fréquence, longueur d'onde, vitesse de propagation",
    durée: 1,
    sans-calculatrice: true,
)

#let (c, μ0, ε0) = (3e8, 4e-7 * calc.pi, 9e-12)

Calculer, avec un chiffre significatif, les grandeurs suivantes :

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$c approx #qty(1 / calc.sqrt(μ0 * ε0), "m/s", chiffres: 1)$])[la vitesse de propagation des ondes électromagnétiques dans le vide $c = 1/sqrt(mu_0 epsilon_0)$][
        $c = 1/sqrt(4 pi times 10^(-7) times #num("9e-12")) approx #qty(1 / calc.sqrt(μ0 * ε0), "m/s", chiffres: 1)$
    ],
    question(réponse: [$f = #qty(c / 600e-9, "Hz", chiffres: 1)$])[la fréquence $f$ d'une onde de longueur d'onde dans le vide $lambda = #quan[600 nm]$][
        $f = c/lambda = #quan[3.00e8 m/s]/#quan[600e-9 m] = #qty(c / 600e-9, "Hz", chiffres: 1)$. C'est une lumière visible (orange).
    ],
)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$lambda = #quan[1e-1 m]$])[la longueur d'onde dans le vide d'une onde de fréquence $f = #quan[3 GHz]$][
        $lambda = c/f = #quan[3.00e8 m/s]/#quan[3e9 Hz] = #quan[1e-1 m]$
    ],
    question(réponse: [$T = #quan[1e-20 s]$])[la période d'une onde de longueur d'onde dans le vide $lambda = #quan[3 pm]$][
        $T = 1/f = lambda/c = #quan[3e-12 m]/#quan[3.00e8 m/s] = #quan[1e-20 s]$
    ],
)
