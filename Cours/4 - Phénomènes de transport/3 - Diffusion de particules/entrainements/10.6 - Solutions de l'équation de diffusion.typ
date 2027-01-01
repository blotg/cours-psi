#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.6",
    titre: "Solutions de l'équation de diffusion ?",
    durée: 3,
)

Dans chacun des cas suivants, on cherche à savoir à quelle condition l'expression donnée est solution de l'équation de diffusion à une dimension
$ pdv(n, x, 2)(x, t) - 1/D pdv(n, t)(x, t) = 0 $
Pour chaque cas ci-dessous, on injectera les propositions dans l'équation de diffusion.

#question(réponse: [$alpha^2 D - beta = 0$])[
    $n(x, t) = n_0 exp(alpha x + beta t)$
][
    $pdv(n, t) = beta n$ et $pdv(n, x, 2) = alpha^2 n$. En injectant dans l'équation de diffusion, on trouve $alpha^2 D - beta = 0$.
]

#question(réponse: [$delta = plus.minus sqrt((2 D)/omega)$])[
    $n(x, t) = n_0 exp(-x/delta) cos(omega t - x/delta)$
][
    On calcule les dérivées :
    $
             pdv(n, t) & = -omega n_0 exp(-x/delta) sin(omega t - x/delta) \
             pdv(n, x) & = n_0/delta exp(-x/delta) (-cos(omega t - x/delta) + sin(omega t - x/delta)) \
        pdv(n, x, 2) & = n_0/delta^2 exp(-x/delta) (cos(omega t - x/delta) - sin(omega t - x/delta) - sin(omega t - x/delta) - cos(omega t - x/delta)) \
                       & = -(2 n_0)/delta^2 exp(-x/delta) sin(omega t - x/delta)
    $
    En injectant dans l'équation de diffusion, on trouve $-(2 D)/delta^2 + omega = 0$, soit $delta = plus.minus sqrt((2 D)/omega)$.
]

#question(réponse: [$D = 1/(4 a)$])[
    $n(x, t) = K/sqrt(t) exp(-(a x^2)/t)$
][
    On calcule les dérivées :
    $
             pdv(n, x) & = -(2 a x K)/t^(3/2) exp(-(a x^2)/t) \
        pdv(n, x, 2) & = (-(2 a K)/t^(3/2) + (4 a^2 x^2 K)/t^(5/2)) exp(-(a x^2)/t) \
             pdv(n, t) & = (-K/(2 t^(3/2)) + (a x^2 K)/t^(5/2)) exp(-(a x^2)/t)
    $
    On remarque que $pdv(n, x, 2) = 4 a pdv(n, t)$. En injectant dans l'équation de diffusion, on trouve $D = 1/(4 a)$.
]
