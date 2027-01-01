#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "31.6",
    titre: "Expression d'un potentiel standard à partir de deux autres",
    durée: 3,
)

#let G(i) = $Delta_(1\/2) G_#i^circ$

La relation entre l'enthalpie libre standard de demi-réaction $Delta_(1\/2) G^circ$ et le potentiel standard $E^circ$ du couple considéré est $Delta_(1\/2) G^circ = -n cal(F) E^circ$, avec $n$ le nombre d'électrons échangés et $cal(F)$ la constante de Faraday. On donne les potentiels standard suivants : $E_1^circ (cpl("Cu^2+", "Cu")) = #quan[0.34 V]$ et $E_2^circ (cpl("Cu^2+", "Cu+")) = #quan[0.16 V]$. Celui du couple #cpl("Cu+", "Cu") est noté $E_3^circ$.

#question(réponse: auto)[Écrire la demi-équation électronique, notée (1), associée au couple #cpl("Cu^2+", "Cu").][
    #ce("Cu^2+ + 2 e^- = Cu")
]

#question(réponse: auto)[Écrire la demi-équation électronique, notée (2), associée au couple #cpl("Cu^2+", "Cu+").][
    #ce("Cu^2+ + e^- = Cu+")
]

#question(réponse: auto)[Écrire la demi-équation électronique, notée (3), associée au couple #cpl("Cu+", "Cu").][
    #ce("Cu+ + e^- = Cu")
]

#question(réponse: [ⓐ])[
    Quelle est la combinaison linéaire reliant ces trois demi-équations ?
    #choix[$(1) = (2) + (3)$][$(1) = (3) - (2)$][$(1) = 2 times ((2) + (3))$]
][
    Réponse ⓐ. En additionnant (2) et (3), les ions #ce("Cu+") se simplifient.
]

#question(réponse: [ⓐ])[
    Quelle est la relation entre les trois enthalpies libres standard de demi-réaction ?
    #choix(colonnes: 2)[$#G(1) = #G(2) + #G(3)$][$#G(1) = #G(2) - #G(3)$][$#G(1) = #G(3) - #G(2)$][$#G(1) = 2 times (#G(2) + #G(3))$]
][
    Réponse ⓐ, d'après la loi de Hess.
]

#question(réponse: [ⓑ])[
    En déduire une relation entre les trois potentiels standard et calculer $E_3^circ$.
    #choix(colonnes: 2)[$E_3^circ = 2 E_2^circ - E_1^circ = #quan[-0.02 V]$][$E_3^circ = 2 E_1^circ - E_2^circ = #quan[0.52 V]$][$E_3^circ = E_1^circ - E_2^circ = #quan[0.18 V]$][$E_3^circ = E_2^circ - E_1^circ = #quan[-0.18 V]$]
][
    Réponse ⓑ. La relation précédente s'écrit $-2 cal(F) E_1^circ = -cal(F) E_2^circ - cal(F) E_3^circ$, donc $E_3^circ = 2 E_1^circ - E_2^circ = 2 times #num("0.34") - #num("0.16") = #quan[0.52 V]$.
]
