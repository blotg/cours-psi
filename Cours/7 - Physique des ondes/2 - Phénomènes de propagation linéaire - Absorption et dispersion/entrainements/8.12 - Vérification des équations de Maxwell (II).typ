#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "8.12",
    titre: "Vérification des équations de Maxwell (II)",
    durée: 3,
)

// Cahier : l'expression de B est suivie de « avec k = ω/c », ce qui contredit
// le vecteur d'onde donné juste avant (et l'équation de Maxwell-Ampère ne
// serait alors pas vérifiée) : c'est un reste du 8.11, retiré.
On se place dans un plasma où l'on a
$ underline(va(j))(z, t) = -i (epsilon_0 omega_p^2)/omega underline(va(E))(z, t), quad underline(rho)(z, t) = 0 quad "et" quad va(k) = k ez = omega/c sqrt(1 - omega_p^2/omega^2) ez quad "avec" quad omega > omega_p $
On suppose que
$ underline(va(E))(z, t) = E_0 exp(i(omega t - k z)) ex quad "et" quad underline(va(B))(z, t) = (k E_0)/omega exp(i(omega t - k z)) ey $

#question(réponse: [Oui])[
    Le champ électrique vérifie-t-il l'équation de Maxwell-Gauss ?
][
    Oui : $div underline(va(E)) = pdv(underline(E)_x, x) = 0$ et $underline(rho) = 0$.
]

#question(réponse: [Oui])[
    Les champs électrique et magnétique vérifient-ils l'équation de Maxwell-Faraday ?
][
    // Cahier : « rot E = −kE₀ exp[…] e_y » et de même pour −∂B/∂t : il manque i.
    Oui :
    $ rot underline(va(E)) = pdv(underline(E)_x, z) ey = -i k E_0 exp(i(omega t - k z)) ey quad "et" quad -pdv(underline(va(B)), t) = -i omega (k E_0)/omega exp(i(omega t - k z)) ey $
]

#question(réponse: [Oui])[
    Les champs électrique et magnétique vérifient-ils l'équation de Maxwell-Ampère ?
][
    // Cahier : le terme μ₀j est oublié, et la vérification faite avec k = ω/c.
    Oui. D'une part, $rot underline(va(B)) = -pdv(underline(B)_y, z) ex = i k^2/omega E_0 exp(i(omega t - k z)) ex = i k^2/omega underline(va(E))$. D'autre part,
    $ mu_0 underline(va(j)) + mu_0 epsilon_0 pdv(underline(va(E)), t) = (-i omega_p^2/(omega c^2) + i omega/c^2) underline(va(E)) = i (omega^2 - omega_p^2)/(omega c^2) underline(va(E)) $
    Les deux sont égaux car $k^2 = (omega^2 - omega_p^2)/c^2$.
]

#question(réponse: [Oui])[
    Le champ magnétique vérifie-t-il l'équation de Maxwell-Thomson ?
][
    Oui : $div underline(va(B)) = pdv(underline(B)_y, y) = 0$.
]
