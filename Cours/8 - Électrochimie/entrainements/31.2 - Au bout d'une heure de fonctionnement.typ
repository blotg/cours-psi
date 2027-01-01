#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl, pile

#show: entrainement.with(
    numéro: "31.2",
    titre: "Au bout d'une heure de fonctionnement",
    durée: 2,
)

// Cahier : « Pb²⁺ + NO₃⁻ » sur le schéma ; la solution neutre contient 2 NO₃⁻.
#let pile-plomb = pile(
    (métal: ce("Ag"), solution: ce("Ag+ + NO3^-"), électrode: luma(75%), liquide: luma(90%)),
    (métal: ce("Pb"), solution: ce("Pb^2+ + 2 NO3^-"), électrode: luma(45%), liquide: luma(90%)),
)

#let (I, durée, V) = (65.0e-3, 3600, 0.1)
#let ne = I * durée / 96500

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        La pile ci-contre (deux demi-piles, reliées par un pont salin) débite un courant d'intensité constante $I$ pendant la durée $Delta t$. Le compartiment de gauche correspond à une lame d'argent plongeant dans une solution de nitrate d'argent (volume $V_1 = #quan[100.0 mL]$ et concentration $C_1 = #quan[0.100 mol/L]$), mettant en jeu le couple #cpl("Ag+", "Ag"). Celui de droite correspond à une lame de plomb plongeant dans une solution de nitrate de plomb ($V_2 = V_1$ et $C_2 = C_1$), mettant en jeu le couple #cpl("Pb^2+", "Pb").

        Les ions argent sont réduits sur l'électrode d'argent : #ce("Ag+ + e^- = Ag"). Le plomb est oxydé sur l'électrode de plomb : #ce("Pb = Pb^2+ + 2 e^-"). Finalement, l'équation de réaction est :
        $ 2 thin ce("Ag+(aq)") + ce("Pb(s)") = 2 thin ce("Ag(s)") + ce("Pb^2+(aq)") $
    ],
    pile-plomb,
)

#question(réponse: [$Q = I Delta t$])[
    Exprimer la quantité d'électricité $Q$ échangée pendant $Delta t$ en fonction de $I$ et $Delta t$.
][
    L'intensité est constante, donc $Q = I Delta t$.
]

#question(réponse: [ⓓ])[
    Quelle(s) relation(s) correspond(ent) à la quantité de matière d'électrons $n_"e"$ échangée pendant $Delta t$ ?
    #choix[$n_"e" = Q e\/Na$][$n_"e" = Q cal(F)$][$n_"e" = I Delta t\/Na$][$n_"e" = Q\/cal(F)$]
][
    Réponse ⓓ. Chaque électron porte, en valeur absolue, la charge $e$, donc $Q = n_"e" Na e = n_"e" cal(F)$.
]

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$n_ce("Ag+") = n_"e"$])[Exprimer la quantité de matière $n_ce("Ag+")$ consommée pendant $Delta t$ en fonction de $n_"e"$.][
        D'après la demi-équation à la cathode, $n_ce("Ag+") = n_"e"$.
    ],
    question(réponse: [$n_ce("Pb^2+") = n_"e"\/2$])[Exprimer la quantité de matière $n_ce("Pb^2+")$ formée pendant $Delta t$ en fonction de $n_"e"$.][
        D'après la demi-équation à l'anode, $n_ce("Pb^2+") = n_"e"\/2$.
    ],
)

#question(réponse: [$ce("[Ag+]")_f = #qty(0.1 - ne / V, "mol/L", chiffres: 3)$])[
    Calculer la concentration finale $ce("[Ag+]")_f$ pour $Delta t = #quan[1.00 h]$ et $I = #quan[65.0 mA]$.
][
    $ ce("[Ag+]")_f = C_1 - (I Delta t)/(V_1 cal(F)) = #num("0.100") - (#num("65.0e-3") times 3600)/(#num("100.0e-3") times #num("96500")) = #qty(0.1 - ne / V, "mol/L", chiffres: 3) $
]

#question(réponse: [$ce("[Pb^2+]")_f = #quan[0.112 mol/L]$])[
    Calculer la concentration finale $ce("[Pb^2+]")_f$ pour $Delta t = #quan[1.00 h]$ et $I = #quan[65.0 mA]$.
][
    $ ce("[Pb^2+]")_f = C_2 + (I Delta t)/(2 V_2 cal(F)) = #num("0.100") + (#num("65.0e-3") times 3600)/(2 times #num("100.0e-3") times #num("96500")) = #quan[0.112 mol/L] $
]
