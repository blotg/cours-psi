#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.10",
    titre: "Vitesse de groupe",
    durée: 3,
)

On étudie la propagation des ondes de surface dans un bassin de profondeur $h$ contenant un fluide de masse volumique $mu$ et de tension superficielle $gamma$. À partir de la relation de dispersion $omega(k)$, la vitesse de groupe $v_g = dv(omega, k)$ peut se mettre sous la forme $v_g = alpha omega/k$. Déterminer $alpha$ pour chacune des situations suivantes :

#question(réponse: [$v_g = 2 omega/k$ et $alpha = 2$])[
    Aux courtes longueurs d'onde et faibles profondeurs : $omega^2 = (gamma k^3)/mu times k h$.
][
    $omega = sqrt((gamma h)/mu) k^2$, donc $v_g = 2 k sqrt((gamma h)/mu) = 2 omega/k$ et $alpha = 2$.
]

#question(réponse: [$v_g = 3/2 omega/k$ et $alpha = 3/2$])[
    Aux courtes longueurs d'onde et grandes profondeurs : $omega^2 = (gamma k^3)/mu$.
][
    On dérive cette relation par rapport à $k$ : $2 omega dv(omega, k) = 3 (gamma k^2)/mu = 3 omega^2/k$, donc $v_g = 3/2 omega/k$ et $alpha = 3/2$.
]

#question(réponse: [$v_g = omega/k$ et $alpha = 1$])[
    Aux grandes longueurs d'onde et faibles profondeurs : $omega^2 = g k times k h$.
][
    $2 omega dv(omega, k) = 2 g h k = 2 omega^2/k$, donc $v_g = omega/k$ et $alpha = 1$. La propagation n'est pas dispersive.
]

#question(réponse: [$v_g = 1/2 omega/k$ et $alpha = 1/2$])[
    Aux grandes longueurs d'onde et grandes profondeurs : $omega^2 = g k$.
][
    $2 omega dv(omega, k) = g = omega^2/k$, donc $v_g = 1/2 omega/k$ et $alpha = 1/2$.
]
