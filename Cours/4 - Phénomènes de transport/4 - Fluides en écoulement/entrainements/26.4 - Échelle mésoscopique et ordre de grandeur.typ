#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.4",
    titre: "Échelle mésoscopique et ordre de grandeur",
    durée: 2,
)

#let n = 1e5 * 6.02e23 / (8.314 * 288)

On considère un système constitué d'un litre d'air dans les conditions ambiantes usuelles (on prend $p = #quan[1 bar]$ ; $T = #quan[15 °C]$). L'air est assimilé à un gaz parfait, vérifiant l'équation d'état $p V = n R T = (N R T)/Na$, où $n$ est la quantité de matière et $N$ le nombre de particules.

#question(réponse: [ⓐ])[
    Déterminer la densité volumique $n^* = N/V$ de particules de ce système (en #unit("/m^3")).
    #choix[#quan[2.5e25 /m^3]][#quan[2.5e20 /m^3]][#quan[4.8e26 /m^3]][#quan[4.8e21 /m^3]]
][
    Réponse ⓐ.
    $ n^* = (p Na)/(R T) = (#quan[1e5 Pa] times #quan[6.02e23 /mol])/(#quan[8.314 J/K/mol] times #quan[288 K]) = #qty(n, "/m^3", chiffres: 2) $
]

#question(réponse: [ⓐ])[
    Évaluer le nombre de particules $N_0$ contenues dans le litre d'air.
    #choix[#num("2.5e22")][#num("2.5e25")][#num("4.8e29")][#num("4.8e26")]
][
    // Cahier : le volume y est donné en m et non en m³.
    Réponse ⓐ. $N_0 = n^* V = #qty(n, "/m^3", chiffres: 2) times #quan[1e-3 m^3] = #num(n * 1e-3, chiffres: 2)$.
]

#question(réponse: [$N_0 = #num(n * 1e-12, chiffres: 2)$])[
    On assimile une « particule de fluide » à un cube d'air de côté $d = #quan[0.1 mm]$. Évaluer le nombre de particules $N_0$ contenues dans cette particule de fluide.
][
    $N_0 = n^* d^3 = #qty(n, "/m^3", chiffres: 2) times (#quan[1e-4 m])^3 = #num(n * 1e-12, chiffres: 2)$. Une particule de fluide, minuscule à notre échelle, contient un très grand nombre de particules.
]
