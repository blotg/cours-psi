#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "18.5",
    titre: "Critère d'oscillations sinusoïdales (critère de Barkhausen)",
    durée: 2,
)

On considère un oscillateur constitué d'un filtre passe-bande et d'un amplificateur bouclés l'un sur l'autre. La fonction de transfert de l'amplificateur est $underline(H_"a") = A$ et celle du filtre est
$ underline(H_"f") = H_0/(1 + j Q (omega/omega_0 - omega_0/omega)) $
L'équation différentielle associée s'écrit alors : $dv(u, t, 2) + omega_0/Q (1 - H_0 A) dv(u, t) + omega_0^2 u = 0$.

#question(réponse: [ⓑ])[
    Pour que des oscillations apparaissent, indiquer l'état que doit avoir le montage bouclé.
    #choix[stable][instable]
][
    Réponse ⓑ. Si le système est stable, il y a amortissement, donc pas d'oscillations.
]

#question(réponse: [ⓐ])[
    Indiquer la condition pratique de démarrage des oscillations.
    #choix[$H_0 A > 1$][$H_0 A = 1$][$H_0 A < 1$]
][
    Réponse ⓐ. Pour démarrer, il faut qu'il y ait amplification et non amortissement : le coefficient de $dv(u, t)$ dans l'équation différentielle doit être négatif, donc $1 - H_0 A < 0$.
]

#question(réponse: [ⓒ])[
    Que vaut alors la pulsation des oscillations si celles-ci sont quasi sinusoïdales ?
    #choix[$omega_0 (1 - H_0 A)$][$(omega_0 (1 - H_0 A))/Q$][$omega_0$]
][
    Réponse ⓒ. Les oscillations sinusoïdales sont décrites par l'équation différentielle $dv(u, t, 2) + omega_0^2 u = 0$, de pulsation $omega_0$.
]

#question(réponse: [ⓑ])[
    Quelles sont les conditions pour que le système soit le siège d'oscillations *parfaitement* sinusoïdales ?
    #choix(colonnes: 3)[$H_0 A > 1$ et $omega = omega_0$][$H_0 A = 1$ et $omega = omega_0$][$H_0 A < 1$ et $omega = omega_0$][$H_0 A > 1$ et $omega eq.not omega_0$][$H_0 A = 1$ et $omega eq.not omega_0$][$H_0 A < 1$ et $omega eq.not omega_0$]
][
    Réponse ⓑ. Il faut que le produit $underline(H_"a") thin underline(H_"f")$ soit égal à 1, donc que $A H_0 = 1 + j Q (omega/omega_0 - omega_0/omega)$. La partie imaginaire est nulle si $omega = omega_0$, et il reste $H_0 A = 1$. C'est le critère de Barkhausen.
]
