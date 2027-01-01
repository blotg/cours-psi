#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "3.4",
    titre: "Vent solaire",
    durée: 1,
)

// Cahier : « majoritairement constitué de protons et de noyaux d'hélium », sans
// parler des électrons, qui rendent le vent solaire neutre et son courant total
// presque nul. On les ajoute, et on précise de quel courant il s'agit.
Le vent solaire est un flux de particules chargées, majoritairement constitué de protons, de noyaux d'hélium et d'électrons. Le Soleil est considéré comme ponctuel et placé à l'origine O d'un repère sphérique. En première approximation, le vent solaire est assimilé à un courant de particules radial et stationnaire. On étudie le courant électrique dû aux seules particules de charge positive.

#question(réponse: [ⓓ])[
    Si l'émission est isotrope, quelle est l'expression simplifiée du vecteur densité de courant en $"M"(r, theta, phi)$ ?
    #choix[$va(j)("M") = j_r (r, theta) etheta$][$va(j)("M") = j_theta (r) etheta$][$va(j)("M") = j_r (r, theta) er$][$va(j)("M") = j_r (r) er$]
][
    Réponse ⓓ. Le courant est radial, donc $va(j)$ est porté par $er$. L'émission est isotrope : la distribution de courant est invariante par rotation autour du point O, donc $j_r$ ne dépend que de $r$.
]

#question(réponse: [$I_R = 4 pi R^2 j_r (R)$])[
    Exprimer alors l'intensité $I_R$ du courant électrique traversant une sphère de rayon $R$.
][
    $va(dd(S)) = dd(S) er$ et $j_r (R)$ est uniforme sur la sphère, de surface $4 pi R^2$ :
    $ I_R = integral.surf va(j) dot va(dd(S)) = j_r (R) integral.surf dd(S) = 4 pi R^2 j_r (R) $
    En réalité, le vent solaire est globalement neutre : le courant dû aux électrons compense celui-ci.
]
