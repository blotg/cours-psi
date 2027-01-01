#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "8.11",
    titre: "Vérification des équations de Maxwell (I)",
    durée: 2,
)

Nous nous plaçons dans le vide ($rho = 0$ et $va(j) = va(0)$) et nous supposons que $va(E)$ et $va(B)$ s'écrivent
$ va(E)(z, t) = E_0 cos(omega t - k z) ez quad "et" quad va(B)(z, t) = (k E_0)/omega cos(omega t - k z) ex quad "avec" quad k = omega/c $

#question(réponse: [Non])[
    Le champ électrique vérifie-t-il l'équation de Maxwell-Gauss ?
][
    Non : $div va(E) = pdv(E_z, z) = k E_0 sin(omega t - k z)$ n'est pas nul, alors que $rho = 0$.
]

#question(réponse: [Non])[
    Les champs électrique et magnétique vérifient-ils l'équation de Maxwell-Faraday ?
][
    Non : $rot va(E) = va(0)$, car $va(E)$ est dirigé suivant $ez$ et ne dépend que de $z$, alors que $-pdv(va(B), t) != va(0)$.
]

#question(réponse: [Non])[
    Les champs électrique et magnétique vérifient-ils l'équation de Maxwell-Ampère ?
][
    // Cahier : « rot B = −ωE₀/c² cos(ωt−kz) e_y et μ₀ε₀∂E/∂t = ωE₀/c² cos(ωt−kz) e_z »,
    // des cosinus au lieu de sinus, et les deux signes opposés.
    Non : les deux membres n'ont pas la même direction.
    $ rot va(B) = pdv(B_x, z) ey = (k^2 E_0)/omega sin(omega t - k z) ey quad "et" quad mu_0 epsilon_0 pdv(va(E), t) = -(omega E_0)/c^2 sin(omega t - k z) ez $
]

#question(réponse: [Oui])[
    Le champ magnétique vérifie-t-il l'équation de Maxwell-Thomson ?
][
    Oui : $div va(B) = pdv(B_x, x) = 0$, car $B_x$ ne dépend pas de $x$.
]
