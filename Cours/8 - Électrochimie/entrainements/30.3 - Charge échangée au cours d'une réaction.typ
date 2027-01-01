#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "30.3",
    titre: "Charge échangée au cours d'une réaction",
    durée: 3,
)

#let ξ = 0.55 / 2 * 1e-3 / 55.8

Un morceau de fer de masse $m_1 = #quan[1 mg]$ s'oxyde sous l'action du dioxygène en milieu acide selon la réaction
$ alpha thin ce("Fe") + ce("O2") + beta thin ce("H+") = gamma thin ce("Fe^2+") + delta thin ce("H2O") $
Données : $E^circ (cpl("Fe^2+", "Fe")) = #quan[-0.44 V]$, $E^circ (cpl("O2", "H2O")) = #quan[1.23 V]$ et $M_ce("Fe") = #quan[55.8 g/mol]$.

#question(réponse: [ⓒ])[
    Déterminer les valeurs correctes du quadruplet $(alpha, beta, gamma, delta)$.
    #choix[$(1, 2, 1, 1)$][$(2, 2, 2, 2)$][$(2, 4, 2, 2)$][$(1, 4, 1, 2)$]
][
    Réponse ⓒ. On combine #ce("O2 + 4 H+ + 4 e^- = 2 H2O") et deux fois #ce("Fe = Fe^2+ + 2 e^-") : #ce("2 Fe + O2 + 4 H+ = 2 Fe^2+ + 2 H2O").
]

#question(réponse: [$xi = #qty(ξ, "mol", chiffres: 2)$])[
    Au bout d'un temps $tau = #quan[1 h]$, il ne reste que #quan[45 %] de la masse initiale de fer. Après avoir dressé un tableau d'avancement, déterminer l'avancement $xi$ de la réaction.
][
    #align(center, table(
        columns: 6,
        align: center + horizon,
        stroke: 0.5pt + luma(50%),
        inset: 0.4em,
        [], ce("2 Fe"), ce("O2"), ce("4 H+"), ce("2 Fe^2+"), ce("2 H2O"),
        [État initial], $n_1$, $n_2$, $n_3$, $0$, [excès],
        [À l'instant $tau$], $n_1 - 2 xi$, $n_2 - xi$, $n_3 - 4 xi$, $2 xi$, [excès],
    ))
    Il a disparu #quan[55 %] du fer, donc $2 xi = #num("0.55") n_1$ avec $n_1 = m_1/M_ce("Fe")$. Ainsi,
    $ xi = #num("0.55")/2 times #num("1e-3")/#num("55.8") = #qty(ξ, "mol", chiffres: 2) $
]

#question(réponse: [ⓓ])[
    En raisonnant sur la demi-équation électronique du couple #cpl("Fe^2+", "Fe"), déterminer le nombre de moles d'électrons échangées en fonction de l'avancement $xi$.
    #choix[$xi$][$2 xi$][$3 xi$][$4 xi$]
][
    Réponse ⓓ. $2 xi$ moles de fer sont consommées, et chacune libère deux moles d'électrons.
]

#question(réponse: [$Q = #qty(4 * ξ * 96500, "C", chiffres: 2)$])[
    En déduire $Q$, la quantité d'électricité (ou charge) échangée entre les deux couples durant le temps $tau$, en coulombs.
][
    $Q = 4 xi cal(F) = 4 times #num(ξ, chiffres: 2) times #num("96500") = #qty(4 * ξ * 96500, "C", chiffres: 2)$
]
