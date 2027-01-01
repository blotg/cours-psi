#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.13",
    titre: "Cavité électromagnétique",
    durée: 3,
)

On envisage la propagation d'une onde électromagnétique entre deux plans conducteurs parfaits placés en $z = 0$ et $z = L$. L'onde est stationnaire dans la direction $(O z)$ et reste transverse dans la cavité supposée vide. On recherche donc son champ électrique de la forme $va(E) = E(z) cos(omega t - k x) ey$. On rappelle l'équation de d'Alembert : $va(Delta) va(E) - 1/c^2 pdv(va(E), t, 2) = va(0)$.

#question(réponse: [$dv(E, z, 2) = (k^2 - omega^2/c^2) E(z)$])[
    Établir l'équation différentielle vérifiée par $E(z)$.
][
    On projette sur $ey$ :
    $ dv(E, z, 2) cos(omega t - k x) - k^2 E(z) cos(omega t - k x) + omega^2/c^2 E(z) cos(omega t - k x) = 0 $
    Cette égalité est vraie à tout instant, donc $dv(E, z, 2) = (k^2 - omega^2/c^2) E(z)$.
]

Les conditions aux limites $E(z = 0) = 0$ et $E(z = L) = 0$, issues de la continuité de la composante tangentielle du champ électrique aux interfaces, imposent la solution $E(z) = E_0 sin(K z)$ où $E_0 in RR$ avec $K^2 = omega^2/c^2 - k^2$.

#question(réponse: [$K = (p pi)/L$ avec $p in NN^*$])[
    Établir les expressions de $K$ en fonction de $L$.
][
    // Cahier : p ∈ ℤ ; p = 0 donne un champ nul, et −p le même mode que p.
    $E(z = L) = 0$, donc $sin(K L) = 0$ et $K = (p pi)/L$ avec $p in NN^*$ (pour $p = 0$, le champ est nul).
]

#question(réponse: auto)[
    Établir la forme définitive du champ électrique $va(E)$.
][
    $va(E) = E_0 sin((p pi)/L z) cos(omega t - k x) ey$
]

La pulsation de coupure $omega_c$ de la cavité est donnée par la relation $k^2 = (omega^2 - omega_c^2)/c^2$. On appelle $f_(c 1)$ la fréquence de coupure du mode propre de rang $p = 1$ de cette onde transverse électrique si $L = #quan[3 cm]$.

#let (c, L) = (3e8, 3e-2)
#question(réponse: [$f_(c 1) = #qty(c / (2 * L) / 1e9, "GHz", chiffres: 1)$])[
    Calculer la fréquence $f_(c 1)$.
][
    Pour $p = 1$, $k^2 = omega^2/c^2 - K^2 = omega^2/c^2 - pi^2/L^2$. Par identification, $omega_(c 1) = (pi c)/L$. Or $omega_(c 1) = 2 pi f_(c 1)$, donc
    $ f_(c 1) = c/(2 L) = #quan[3.0e8 m/s]/(2 times #quan[3e-2 m]) = #qty(c / (2 * L) / 1e9, "GHz", chiffres: 1) $
]
