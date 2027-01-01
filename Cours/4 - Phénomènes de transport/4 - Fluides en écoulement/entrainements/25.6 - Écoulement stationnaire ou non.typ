#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "25.6",
    titre: "Écoulement stationnaire ou non ?",
    durée: 1,
    lettres: false,
)

Un écoulement stationnaire vérifie la relation $pdv(va(v)(x, y, z, t), t) = va(0)$.

#question(réponse: [ⓒ])[
    Sachant que $omega$, $tau$ et $v_0$ sont des constantes, lequel parmi ces écoulements n'est pas stationnaire ?
    #choix[$va(v)(x, y, z, t) = omega y ex$][$va(v)(x, y, z, t) = v_0 ey$][$va(v)(x, y, z, t) = v_0 sin(omega t) ey$][$va(v)(x, y, z, t) = y/tau ey$]
][
    Réponse ⓒ. $pdv(, t) (v_0 sin(omega t) ey) = omega v_0 cos(omega t) ey != va(0)$. Les trois autres champs ne dépendent pas de $t$.
]
