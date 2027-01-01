#import "@local/prepa:0.1.1": *
#import "schémas.typ": paquet, profil

#show: entrainement.with(
    numéro: "7.10",
    titre: "Caractérisation d'une onde",
    durée: 2,
)

// b) onde stationnaire E₀ cos(kx) cos(ω(t − t₀)) avec ωΔt = π/4 : les amplitudes
// sont 1 ; 0,71 ; 0 ; −0,71. Cahier : 1 ; 0,5 ; 0 ; −0,5, qui ne sont pas les
// valeurs d'une sinusoïde à des instants régulièrement espacés.
#let stationnaire(n) = u => calc.cos(n * calc.pi / 4) * calc.cos(2 * calc.pi * 8 * u)
// c) onde progressive : quatre longueurs d'onde environ, puis la même en
// quadrature (−sin kx), comme dans le cahier.
#let sinusoïde(φ) = u => calc.cos(2 * calc.pi * 4.2 * u + φ)

Dans chaque cas, dire si l'onde représentée est progressive (c'est-à-dire de la forme $f(x - c t)$ ou $g(x + c t)$) et/ou harmonique (dont la dépendance temporelle est sinusoïdale).

#let rouge = red.darken(10%)
#let vert = green.darken(30%)
#let planche(colonnes: 1, ..profils) = grid(columns: colonnes, column-gutter: 1fr, row-gutter: 0.5em, ..profils)

#set par(justify: false)
#grid(
    columns: (1fr, 2fr, 1fr),
    column-gutter: 1.5em,
    question(réponse: [Progressive, non harmonique])[
        #planche(
            profil($E(x, t_0)$, paquet.with(u0: 0.25)),
            profil($E(x, t_0 + Delta t)$, paquet.with(u0: 0.6)),
        )
    ][
        Progressive : le signal s'est translaté sans se déformer. Elle n'est pas harmonique : en un point donné, le champ n'est non nul que pendant le passage du signal.
    ],
    question(réponse: [Stationnaire et harmonique])[
        #planche(
            colonnes: 2,
            ..($E(x, t_0)$, $E(x, t_0 + Delta t)$, $E(x, t_0 + 2 Delta t)$, $E(x, t_0 + 3 Delta t)$)
                .enumerate()
                .map(((n, étiquette)) => profil(étiquette, stationnaire(n), couleur: rouge)),
        )
    ][
        Stationnaire, donc non progressive : les nœuds et les ventres restent aux mêmes positions, seule l'amplitude change. Harmonique : le champ s'écrit $E_0 cos(k x) cos(omega (t - t_0))$, avec ici $omega Delta t = pi\/4$ (les amplitudes successives sont $E_0$, $E_0\/sqrt(2)$, $0$ et $-E_0\/sqrt(2)$).
    ],
    question(réponse: [Progressive et harmonique])[
        #planche(
            profil($E(x, t_0)$, sinusoïde(0), couleur: vert),
            profil($E(x, t_0 + Delta t)$, sinusoïde(calc.pi / 2), couleur: vert),
        )
    ][
        Progressive et harmonique : la sinusoïde s'est translatée sans se déformer ni changer d'amplitude.
    ],
)
