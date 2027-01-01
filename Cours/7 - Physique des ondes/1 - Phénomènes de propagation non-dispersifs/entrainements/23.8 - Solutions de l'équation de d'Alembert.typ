#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.8",
    titre: "Solutions de l'équation de d'Alembert",
    durée: 2,
)

On note $c$ la vitesse de propagation d'une onde sonore dans l'air et $p$ la surpression due au passage de l'onde.

#question(réponse: [ⓒ])[
    Quelle est la seule égalité homogène ?
    #choix[$c^2 pdv(p, t, 2) = pdv(p, x, 2)$][$c^2 pdv(p, t) = pdv(p, x, 2)$][$pdv(p, t, 2) = c^2 pdv(p, x, 2)$]
][
    Réponse ⓒ. $pdv(p, x, 2)$ est homogène à une pression divisée par une surface et $pdv(p, t, 2)$ à une pression divisée par un temps au carré : leur rapport est homogène au carré d'une vitesse.
]

// Cahier : « ∂²p/∂t² = c² ∂²p/∂x² = 0 » dans les deux corrigés suivants.
#question(réponse: [$k^2 = omega^2/c^2$])[
    On cherche une solution de cette égalité sous la forme $p(x, t) = p_0 cos(omega t - k x)$. Quelle relation doivent vérifier $k$ et $omega$ ?
][
    On injecte la solution proposée dans l'équation de d'Alembert : $-omega^2 p_0 cos(omega t - k x) = -c^2 k^2 p_0 cos(omega t - k x)$. Cette égalité est vraie à tout instant, donc $k^2 = omega^2/c^2$.
]

#question(réponse: [$c^2 (f'')/f = dot.double(g)/g$])[
    On cherche une solution de cette égalité sous la forme $p(x, t) = f(x) g(t)$. Quelle relation doivent vérifier $f$, $g$, $f''$ et $dot.double(g)$ ?
][
    On injecte : $f(x) dot.double(g)(t) = c^2 f''(x) g(t)$, soit $c^2 (f'')/f = dot.double(g)/g$ (là où $f$ et $g$ ne s'annulent pas).
]
