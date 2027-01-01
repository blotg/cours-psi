#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.2",
    titre: "Charge totale d'une distribution linéique",
    durée: 1,
)

Dans chacun des cas suivants, déterminer la charge totale des distributions linéiques suivantes à l'aide de la relation #box[$Q = integral lambda("M") dd(ell_"M")$.]

#question(réponse: [$Q = lambda_0 ell$])[
    Pour une tige de longueur $ell$ chargée avec une densité linéique de charge uniforme $lambda_0$.
][
    $ Q = integral_0^ell lambda_0 dd(x) = lambda_0 [x]_0^ell = lambda_0 ell $
]

// Cahier : l'intervalle de θ n'est pas donné.
#question(réponse: [$Q = 2 pi^2 q_0$])[
    Pour un anneau de rayon $a$ dont la densité linéique de charge, non uniforme, est $lambda("M") = q_0 theta slash a$ avec $q_0$ une constante et $theta$ l'angle, compris entre 0 et $2 pi$, qui repère le point M sur l'anneau.
][
    $
        Q = integral_0^(2 pi) lambda("M") a dd(theta) = integral_0^(2 pi) q_0 theta/a a dd(theta) = q_0 [theta^2/2]_0^(2 pi) = 2 pi^2 q_0
    $
]
