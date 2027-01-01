#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl, haute

#show: entrainement.with(
    numéro: "31.5",
    titre: "Constante d'équilibre et potentiels standard",
    durée: 3,
)

#let (E-Cu, E-Zn) = ($E^circ (cpl("Cu^2+", "Cu"))$, $E^circ (cpl("Zn^2+", "Zn"))$)
#let (cCu, cZn) = ($ce("[Cu^2+]")$, $ce("[Zn^2+]")$)
#let éq(c) = $#c _"éq"$
// Les mêmes en exposant : ce() ne réduit pas ses formules de lui-même.
#let mini(a, b) = $E^circ (#text(0.7em, cpl(a, b)))$
#let (e-Cu, e-Zn) = (mini("Cu^2+", "Cu"), mini("Zn^2+", "Zn"))
#let demi = $#num("0.059")/2$

On considère une pile Daniell cuivre-zinc, d'équation de fonctionnement $ce("Cu^2+(aq)") + ce("Zn(s)") --> ce("Zn^2+(aq)") + ce("Cu(s)")$ et de constante d'équilibre $K^circ$. On donne : $#E-Zn = #quan[-0.76 V]$ et $#E-Cu = #quan[0.34 V]$. On prendra $(R T ln(10))/cal(F) approx #quan[0.059 V]$.

#question(réponse: auto)[Exprimer $K^circ$ en fonction des activités des composés à l'équilibre.][
    $ K^circ = (a(ce("Cu"))_"éq" times a(ce("Zn^2+"))_"éq")/(a(ce("Zn"))_"éq" times a(ce("Cu^2+"))_"éq") $
]

#question(réponse: [$display(K^circ = #éq(cZn)/#éq(cCu))$])[Exprimer $K^circ$ en fonction des concentrations des solutés à l'équilibre.][
    L'activité d'un solide pur vaut 1 et celle d'un soluté est $c\/C^circ$. Les $C^circ$ se simplifient : $display(K^circ = #éq(cZn)/#éq(cCu))$.
]

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: auto)[Écrire la relation de Nernst à #quan[25 °C] pour le couple #cpl("Zn^2+", "Zn").][
        $display(E = #E-Zn + #demi log(#cZn/C^circ))$
    ],
    question(réponse: auto)[Écrire la relation de Nernst à #quan[25 °C] pour le couple #cpl("Cu^2+", "Cu").][
        $display(E = #E-Cu + #demi log(#cCu/C^circ))$
    ],
)
#set par(justify: true)

#question(réponse: [ⓐ et ⓓ])[
    L'unicité du potentiel à l'équilibre implique une égalité entre les potentiels de Nernst des deux couples d'oxydoréduction. Appliquer l'unicité du potentiel à l'équilibre pour en déduire les relations correctes.
    #choix(colonnes: 2)[#haute($display(#E-Cu - #E-Zn = #demi log #éq(cZn)/#éq(cCu))$)][#haute($display(#E-Zn - #E-Cu = #demi log #éq(cZn)/#éq(cCu))$)][#haute($display(#E-Cu - #E-Zn = #demi log #éq(cCu)/#éq(cZn))$)][#haute($display(#E-Zn - #E-Cu = #demi log #éq(cCu)/#éq(cZn))$)]
][
    Réponses ⓐ et ⓓ. À l'équilibre,
    $ #E-Zn + #demi log(#éq(cZn)/C^circ) = #E-Cu + #demi log(#éq(cCu)/C^circ) $
    On regroupe les logarithmes d'un côté : on trouve ⓐ. En changeant les signes des deux membres, on trouve ⓓ.
]

// Cahier : la proposition ⓓ est identique à la ⓒ.
#question(réponse: [ⓐ])[
    En déduire l'expression correcte de $K^circ$ en fonction des potentiels standard.
    #choix(colonnes: 2)[$K^circ = 10^(2\/#num("0.059") times (#e-Cu - #e-Zn))$][$K^circ = 10^(#num("0.059")\/2 times (#e-Cu - #e-Zn))$][$K^circ = 10^(2\/#num("0.059") times (#e-Zn - #e-Cu))$][$K^circ = 10^(#num("0.059")\/2 times (#e-Zn - #e-Cu))$]
][
    Réponse ⓐ. La relation ⓐ de la question précédente s'écrit $#E-Cu - #E-Zn = #demi log K^circ$.
]

#question(réponse: [$K^circ approx 10^37$])[Calculer $K^circ$ à #quan[25 °C].][
    $K^circ = 10^(2\/#num("0.059") times (#num("0.34") + #num("0.76"))) approx 10^37$. Cette constante est très supérieure à 1 : la réaction est quasi totale.
]
