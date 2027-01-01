#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.4",
    titre: "Dérivée temporelle et gradient",
    durée: 2,
)

// Cahier : « p(x, t) = … », alors que p dépend aussi de y.
Une onde acoustique se propage dans un fluide. La surpression $p$ en un point $"M"(x, y)$ s'écrit $p("M", t) = p_1 sin(omega t - k_x x - k_y y)$.

#question(réponse: [$grad p = -p_1 cos(omega t - k_x x - k_y y) (k_x ex + k_y ey)$])[
    Exprimer le gradient de $p$.
][
    $grad p = pdv(p, x) ex + pdv(p, y) ey = -p_1 cos(omega t - k_x x - k_y y) (k_x ex + k_y ey)$
]

#question(réponse: [$va(v) = p_1/(rho_0 omega) sin(omega t - k_x x - k_y y) (k_x ex + k_y ey)$])[
    L'équation d'Euler linéarisée permet de relier la surpression $p$ à la vitesse $va(v)$ du fluide de masse volumique à l'équilibre $rho_0$ ; elle s'écrit $rho_0 pdv(va(v), t) = -grad p$. Exprimer la vitesse du fluide. _Toute constante d'intégration sera supposée nulle._
][
    $pdv(va(v), t) = p_1/rho_0 cos(omega t - k_x x - k_y y) (k_x ex + k_y ey)$. On intègre par rapport au temps :
    $ va(v) = p_1/(rho_0 omega) sin(omega t - k_x x - k_y y) (k_x ex + k_y ey) $
    La vitesse est colinéaire au vecteur d'onde $va(k) = k_x ex + k_y ey$ : l'onde est longitudinale.
]
