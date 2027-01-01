#import "@local/prepa:0.1.1": *
#import "schémas.typ": paquet, profil

#show: entrainement.with(
    numéro: "7.11",
    titre: "Onde représentée par son champ magnétique",
    durée: 2,
    lettres: false,
)

On étudie une onde électromagnétique dont le champ magnétique s'écrit $va(B)("M", t) = B_0 exp(-(t/tau - x/delta)^2) ey$.

// Le graphe est centré sur la lettre de la proposition.
#let graphe(..args) = box(baseline: 50%, profil(..args))

#question(réponse: [ⓐ])[
    Choisir la représentation qui convient :
    #choix(
        graphe($B_y (x, t_0)$, u => calc.exp(-calc.pow((u - 0.5) / 0.2, 2))),
        graphe($B_y (x, t_0)$, u => -calc.cos(2 * calc.pi * 10 * u)),
        graphe($B_y (x, t_0)$, paquet.with(demi-largeur: 0.2, période: 0.1)),
    )
][
    Réponse ⓐ. À $t_0$ fixé, $B_y$ est une fonction gaussienne de $x$, centrée en $x = delta t_0/tau$ et de largeur caractéristique $delta$. Elle est toujours du signe de $B_0$ : il n'y a pas d'oscillations.
]
