#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.7",
    titre: "Linéarisation",
    durée: 1,
)

// Cahier : que p₀ et ρ₀ soient uniformes n'est dit que dans le corrigé.
Une onde acoustique est une perturbation de l'état d'équilibre d'un fluide. Les champs de pression $p$, de vitesse $va(v)$ et de masse volumique $rho$ s'écrivent
$ p("M", t) = p_0 + p_1("M", t), quad va(v)("M", t) = va(v)_1("M", t) quad "et" quad rho("M", t) = rho_0 + rho_1("M", t) $
où $p_0$ et $rho_0$ ne dépendent ni du point M ni du temps. Dans l'approximation acoustique, les termes $abs(p_1/p_0)$, $abs(v_1/c)$ et $abs(rho_1/rho_0)$ sont des infiniment petits de même ordre. Établir l'expression de chacun des termes suivants à l'ordre 1.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1.5fr),
    column-gutter: 1em,
    question(réponse: [$rho pdv(va(v), t) approx rho_0 pdv(va(v)_1, t)$])[$rho pdv(va(v), t)$][
        $rho pdv(va(v), t) = (rho_0 + rho_1) pdv(va(v)_1, t) approx rho_0 pdv(va(v)_1, t)$
    ],
    question(réponse: [$rho thin div va(v) approx rho_0 thin div va(v)_1$])[$rho thin div va(v)$][
        $rho thin div va(v) = (rho_0 + rho_1) thin div va(v)_1 \ approx rho_0 thin div va(v)_1$
    ],
    question(réponse: [$rho_0 pdv(p_1, t)$])[$rho (pdv(p, t) + va(v) dot grad p)$][
        $pdv(p, t) = pdv(p_1, t)$ est d'ordre 1 et $va(v) dot grad p = va(v)_1 dot grad p_1$ est d'ordre 2. Il reste $rho_0 pdv(p_1, t)$.
    ],
)
