#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.1",
    titre: "Libre parcours moyen",
    durée: 2,
)

#let densité(p, T) = p * 6.02e23 / (8.314 * T)
#let (na, nb) = (densité(3e5, 280), densité(2e5, 323))

Considérons un gaz parfait à la pression $p$ et à la température $T$. Les particules composant ce gaz sont de diamètre #box($d_m = #quan[0.3 nm]$). Le « libre parcours moyen » noté $ell$, distance moyenne parcourue par une particule entre deux chocs, admet comme expression :
$ ell = 1/(sqrt(2) pi d_m^2 n^*) $
où $n^*$ est la densité volumique de particules dans le gaz.

#question(réponse: [ⓑ])[
    En comparant les densités de particules, estimer dans laquelle des deux conditions suivantes le libre parcours moyen est le plus grand :
    #choix[$p = #quan[3 bar]$ et $T = #quan[280 K]$][$p = #quan[2e5 Pa]$ et $T = #quan[50 °C]$]
][
    Réponse ⓑ. D'après la loi des gaz parfaits, $n^* = N/V = (p Na)/(R T)$. On trouve
    $ n^*_a = (#quan[3e5 Pa] times #quan[6.02e23 /mol])/(#quan[8.314 J/K/mol] times #quan[280 K]) = #qty(na, "/m^3", chiffres: 2) $
    et, de même, $n^*_b = #qty(nb, "/m^3", chiffres: 2)$. Comme $n^*_b < n^*_a$, $ell_b > ell_a$.
]

#question(réponse: [$ell_a = #quan[32 nm]$])[
    Calculer le libre parcours moyen des particules composant le gaz dans le cas ⓐ en #unit("nm").
][
    $ ell_a = 1/(sqrt(2) pi times (#quan[3e-10 m])^2 times #qty(na, "/m^3", chiffres: 2)) = #quan[3.2e-8 m] = #quan[32 nm] $
]
