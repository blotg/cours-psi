#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.7",
    titre: "Ondes sonores dans un fluide",
    durée: 2,
)

On envisage la propagation unidimensionnelle d'une onde sonore dans un fluide de masse volumique $mu_0$. On suppose que la surpression acoustique $p$ dans le fluide est de la forme $p = p_0 e^(j(omega t - underline(k) x))$. Établir la relation de dispersion $underline(k)(omega)$ vérifiée par $p(x, t)$ dans chacune des situations suivantes.

// Le corrigé du cahier ne donne que la méthode et les résultats : les étapes
// des quatre calculs sont ajoutées.
#set par(justify: false)
#grid(
    columns: (0.93fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$underline(k) = omega/c$])[Fluide idéal : $c^2 pdv(p, x, 2) - pdv(p, t, 2) = 0$][
        Dériver par rapport à $x$ revient à multiplier par $-j underline(k)$, et par rapport à $t$ à multiplier par $j omega$. Ainsi, $-c^2 underline(k)^2 + omega^2 = 0$ et $underline(k) = k = omega/c$.
    ],
    question(réponse: [$underline(k) = omega/c (1 + j omega eta/(mu_0 c^2))^(-1\/2)$])[Fluide de viscosité $eta$ : $pdv(p, x, 2) = 1/c^2 pdv(p, t, 2) - eta/(mu_0 c^2) pdv(p, t, x, [1, 2])$][
        $-underline(k)^2 = -omega^2/c^2 + eta/(mu_0 c^2) j omega underline(k)^2$, donc $underline(k)^2 (1 + j omega eta/(mu_0 c^2)) = omega^2/c^2$ et
        $ underline(k) = omega/c (1 + j omega eta/(mu_0 c^2))^(-1\/2) $
    ],
)

#question(réponse: [$omega^2 = underline(k)^2 c^2 + j m c^2 underline(k)$])[Pavillon de section droite $S_0 e^(m x)$ : $pdv(p, t, 2) = c^2 1/(S_0 e^(m x)) pdv(, x) (S_0 e^(m x) pdv(p, x))$][
    On développe la dérivée du produit : $pdv(p, t, 2) = c^2 (pdv(p, x, 2) + m pdv(p, x))$. Ainsi, $-omega^2 = c^2 (-underline(k)^2 - j m underline(k))$, soit $omega^2 = underline(k)^2 c^2 + j m c^2 underline(k)$.
]

#question(réponse: [$underline(k) = omega/(u plus.minus c)$])[Écoulement de vitesse $u$ : $(c^2 - u^2) pdv(p, x, 2) = pdv(p, t, 2) + 2 u pdv(p, x, t)$][
    $-(c^2 - u^2) underline(k)^2 = -omega^2 + 2 u omega underline(k)$, donc $c^2 underline(k)^2 = (omega - u underline(k))^2$ et $omega - u underline(k) = plus.minus c underline(k)$. Ainsi, $underline(k) = k = omega/(u plus.minus c)$.
]
