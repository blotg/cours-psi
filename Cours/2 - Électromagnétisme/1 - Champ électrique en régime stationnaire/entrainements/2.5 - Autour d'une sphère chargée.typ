#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.5",
    titre: "Autour d'une sphère chargée",
    durée: 2,
)

#let R = 0.25
#let V = 4 / 3 * calc.pi * calc.pow(R, 3)
#let A = 4 * calc.pi * R * R

// Cahier : « sphère » partout ; le cours réserve ce mot à la surface.
_Tous les résultats devront être donnés en écriture scientifique._

#question(réponse: [$V = #qty(V, "m^3", chiffres: 2)$])[
    Quel est le volume, en #unit("m^3"), d'une boule de rayon $R = #quan[25 cm]$ ?
][
    $V = 4/3 pi R^3 = #qty(V, "m^3", chiffres: 2)$, avec deux chiffres significatifs comme pour $R$.
]

#question(réponse: [$Q = #qty(50.0e-9 * V, "C", chiffres: 2)$])[
    Que vaut la charge totale de la boule, en coulombs, si celle-ci est chargée avec une densité volumique uniforme #box[$rho_0 = #quan[50.0 nC/m^3]$] ?
][
    La densité volumique de charge est uniforme, donc $Q = rho_0 V = #qty(50.0e-9 * V, "C", chiffres: 2)$.
]

#question(réponse: [$cal(A) = #qty(A, "m^2", chiffres: 2)$])[
    Quelle est l'aire de la surface de la boule, en #unit("m^2") ?
][
    $cal(A) = 4 pi R^2 = #qty(A, "m^2", chiffres: 2)$
]

#question(réponse: [$Q = #qty(8e-6 * A, "C", chiffres: 1)$])[
    Que vaut la charge totale de la boule, en coulombs, si celle-ci est chargée avec une densité surfacique uniforme #box[$sigma = #quan[8 uC/m^2]$] ?
][
    La densité surfacique de charge est uniforme, donc $Q = sigma cal(A) = #qty(8e-6 * A, "C", chiffres: 1)$. On garde un seul chiffre significatif, comme pour $sigma$.
]
