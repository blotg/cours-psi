#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.4",
    titre: "Solutions de l'équation de d'Alembert",
    durée: 1,
)

On note $c$ la vitesse de propagation d'une onde sonore dans l'air et $p$ la surpression due au passage de l'onde.

#question[
    Quelle est la seule égalité homogène ?
    #choix[$c^2 pdv(p, t, 2) = pdv(p, x, 2)$][$c^2 pdv(p, t) = pdv(p, x, 2)$][$pdv(p, t, 2) = c^2 pdv(p, x, 2)$]
][
    Réponse ⓒ. $pdv(p, x, 2)$ s'exprime en #unit("Pa/m^2") et $pdv(p, t, 2)$ en #unit("Pa/s^2") : leur rapport est homogène au carré d'une vitesse.
]

#question[
    En supposant que $p(x, t) = p_0 cos(omega t - k x)$, quelle relation vérifient $k$ et $omega$ ?
][
    On injecte dans l'équation précédente : $-omega^2 p_0 cos(omega t - k x) = -c^2 k^2 p_0 cos(omega t - k x)$, donc $omega^2 = c^2 k^2$. Comme $omega$ et $k$ sont strictement positifs, $k = omega/c$.
]

#question[
    En supposant que $p(x, t) = f(x) g(t)$, quelle relation vérifient $f$, $g$, $f''$ et $g''$ ?
][
    On injecte : $f(x) g''(t) = c^2 f''(x) g(t)$, soit $c^2 (f'')/f = (g'')/g$ (là où $f$ et $g$ ne s'annulent pas).
]
