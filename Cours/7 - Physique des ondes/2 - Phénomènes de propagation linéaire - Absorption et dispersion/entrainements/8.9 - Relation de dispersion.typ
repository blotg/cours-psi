#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "8.9",
    titre: "Relation de dispersion",
    durée: 1,
    lettres: false,
)

On considère l'équation de propagation complexe dans un plasma :
$ va(Delta) underline(va(E)) - 1/c^2 pdv(underline(va(E)), t, 2) = mu_0 pdv(underline(va(j)), t) $
Le champ électrique qui se propage dans le plasma vaut $underline(va(E)) = E_0 exp(i(omega t - underline(k) z)) ex$ avec $underline(va(k)) = underline(k) ez$.

#question(réponse: [$underline(k)^2 = (omega^2 - omega_p^2)/c^2$])[
    En tenant compte de l'expression du vecteur densité de courant $underline(va(j)) = underline(alpha) underline(va(E)) = (n e^2)/(i omega m) underline(va(E))$, établir la relation de dispersion, liant $underline(k)$, $omega$, $c$ et $omega_p^2 = (n e^2)/(m epsilon_0)$.
][
    // Cahier : un facteur α en trop, « iωαμ₀E = (ne²/m)αμ₀E », repris dans ω_p².
    Le laplacien se réduit ici à $pdv(underline(va(E)), z, 2) = -underline(k)^2 underline(va(E))$. De même, $pdv(underline(va(E)), t, 2) = -omega^2 underline(va(E))$ et $pdv(underline(va(j)), t) = i omega underline(alpha) underline(va(E)) = (n e^2)/m underline(va(E))$. On injecte :
    $ -underline(k)^2 underline(va(E)) + omega^2/c^2 underline(va(E)) = mu_0 (n e^2)/m underline(va(E)) $
    Or $mu_0 (n e^2)/m = mu_0 epsilon_0 omega_p^2 = omega_p^2/c^2$. Comme $underline(va(E))$ n'est pas nul, $underline(k)^2 = (omega^2 - omega_p^2)/c^2$.
]
