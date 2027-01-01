#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "21.8",
    titre: "Machine synchrone",
    durée: 1,
)

L'énergie magnétique stockée dans l'entrefer d'une machine synchrone est :
$ cal(E)_"mag" = (k'^2 pi I_e^2 V)/(2 mu_0) + (k^2 pi I^2 V)/mu_0 + (sqrt(2) k k' pi I I_e V)/mu_0 cos(omega t - theta_r) $
// Cahier : k, k' et V ne sont pas définis.
où $k$, $k'$ et $V$ (un volume) sont des constantes.

_On rappelle que, pour un mouvement de rotation, le couple est la dérivée de l'énergie stockée dans l'entrefer par rapport à l'angle entre rotor et stator :_ $Gamma = lr(pdv(cal(E)_"mag", theta_r) \))_i$.

Le rotor tourne à la vitesse angulaire $Omega$ : on a $theta_r = Omega t - alpha$, où $alpha$ est un déphasage constant.

#set par(justify: false)
#grid(
    columns: (0.9fr, 1.1fr, 1.1fr),
    column-gutter: 1em,
    question(réponse: [$Gamma = (sqrt(2) k k' pi I I_e V)/mu_0 sin(omega t - theta_r)$])[Déterminer le couple $Gamma$.][
        $ Gamma & = lr(pdv(cal(E)_"mag", theta_r) \))_i \ & = (sqrt(2) k k' pi I I_e V)/mu_0 sin(omega t - theta_r) $
    ],
    question(réponse: [$omega = Omega$])[À quelle condition sur $omega$, $mean(Gamma)$ est-il non nul ?][
        $omega t - theta_r = (omega - Omega) t + alpha$. La valeur moyenne d'un sinus est nulle si celui-ci n'est pas constant : il faut $omega = Omega$.
    ],
    question(réponse: [$mean(Gamma) = (sqrt(2) k k' pi I I_e V)/mu_0 sin(alpha)$])[Déterminer $mean(Gamma)$ dans le cas de la question précédente.][
        Dans ce cas, $Gamma$ est constant :
        $ mean(Gamma) = Gamma = (sqrt(2) k k' pi I I_e V)/mu_0 sin(alpha) $
    ],
)
