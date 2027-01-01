#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.8",
    titre: "Vitesse de phase",
    durée: 2,
)

On étudie la propagation des ondes de surface dans un bassin de profondeur $h$ contenant un fluide de masse volumique $mu$ et de tension superficielle $gamma$. Dans chacune des situations suivantes, pour lesquelles on donne la relation de dispersion $omega(k)$ en l'absence de tout phénomène d'absorption, déterminer l'expression de la vitesse de phase $v_phi (omega) = omega/k$. _Le résultat sera exprimé, entre autres, en fonction de $k$._

#question(réponse: [$v_phi = sqrt((gamma k^2 h)/mu)$])[
    Aux courtes longueurs d'onde et faibles profondeurs : $omega^2 = (gamma k^3)/mu times k h$.
][
    $omega^2/k^2 = (gamma k^2 h)/mu$, donc $v_phi = sqrt((gamma k^2 h)/mu)$. La vitesse de phase dépend du nombre d'onde $k$, donc de la pulsation $omega$ : le milieu est dispersif.
]

#question(réponse: [$v_phi = sqrt((gamma k)/mu)$])[
    Aux courtes longueurs d'onde et grandes profondeurs : $omega^2 = (gamma k^3)/mu$.
][
    // Cahier (corrigé) : « ω²/k² = γkh/μ », avec un h en trop.
    $omega^2/k^2 = (gamma k)/mu$, donc $v_phi = sqrt((gamma k)/mu)$.
]

#question(réponse: [$v_phi = sqrt(g h)$])[
    Aux grandes longueurs d'onde et faibles profondeurs : $omega^2 = g k times k h$.
][
    $omega^2/k^2 = g h$, donc $v_phi = sqrt(g h)$.
]

#question(réponse: [$v_phi = sqrt(g/k)$])[
    Aux grandes longueurs d'onde et grandes profondeurs : $omega^2 = g k$.
][
    $omega^2/k^2 = g/k$, donc $v_phi = sqrt(g/k)$. En injectant $k = omega^2/g$, on peut aussi l'écrire $v_phi = g/omega$.
]
