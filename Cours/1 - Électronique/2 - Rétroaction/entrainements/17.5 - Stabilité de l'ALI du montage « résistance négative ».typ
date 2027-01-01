#import "@local/prepa:0.1.1": *
#import "schémas.typ": montage, point, tension

#show: entrainement.with(
    numéro: "17.5",
    titre: "Stabilité de l'ALI du montage « résistance négative »",
    durée: 3,
)

#let schéma = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -2.6
    resistor("Rh", (-1.4, 1.4), (1.4, 1.4), label: $R$)
    wire((-1.4, 1.4), (-1.4, 0.45))
    resistor("Re", (-3.8, 0.45), (-1.4, 0.45), label: $R$)
    wire((-1.4, 0.45), (-0.9, 0.45))
    wire((-0.9, -0.45), (-1.4, -0.45), (-1.4, -1.5))
    resistor("Rb", (-1.4, -1.5), (1.4, -1.5), label: (content: $R$, anchor: "south"))
    wire((1.4, 1.4), (1.4, -1.5))
    resistor("Rm", (-1.4, -1.5), (-1.4, -3.5), label: (content: $R slash 2$, anchor: "south"))
    frame("masse", (-1.4, -3.5))
    wire((0.9, 0), (2.1, 0))
    tension((-3.8, 0.45), bas, $e$)
    tension((2.1, 0), bas, $s$, côté: "est")
    for p in ((-1.4, 0.45), (-1.4, -1.5), (1.4, 0)) { point(p) }
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On rappelle, pour les besoins de l'exercice, la fonction de transfert entre le potentiel de sortie $underline(s)$ et l'entrée différentielle $underline(v_+) - underline(v_-)$ de l'ALI :
        $ underline(mu) = underline(s)/(underline(v_+) - underline(v_-)) = mu_0/(1 + j omega tau) $
        On considère le montage ci-contre.

        #question(réponse: [ⓒ])[
            À l'aide d'une loi des nœuds appliquée à l'entrée inverseuse, déterminer laquelle parmi les relations suivantes est valide.
            #choix[$v_- = e + s$][$v_- = (e + s)/R$][$v_- = (e + s)/2$]
        ][
            Réponse ⓒ. Le courant entrant dans l'entrée inverseuse est nul, donc $display((v_- - e)/R + (v_- - s)/R = 0)$.
        ]

        #question(réponse: [ⓐ])[
            À l'aide d'une loi des nœuds appliquée à l'entrée non-inverseuse, déterminer laquelle de ces relations est valide.
            #choix[$3 v_+ = s$][$(v_+ - s)/R + 2 (v_+ - e)/R = 0$][$3 v_+ = e + s$]
        ][
            Réponse ⓐ. Le courant entrant dans l'entrée non-inverseuse est nul, donc $display((v_+ - s)/R + v_+/(R slash 2) = 0)$.
        ]
    ],
    schéma,
)

#question(réponse: [$epsilon = -(3 e + s)/6$])[
    Exprimer l'entrée différentielle $epsilon = v_+ - v_-$.
][
    $ epsilon = s/3 - (e + s)/2 = -(3 e + s)/6 $
]

#question(réponse: [$dv(s, t) + (mu_0/6 + 1) s/tau = -mu_0 e/(2 tau)$])[
    Établir l'équation différentielle reliant $s$ à $e$ en régime linéaire.
][
    La fonction de transfert de l'ALI donne $display((1 + j omega tau) underline(s) = -mu_0 (3 underline(e) + underline(s))/6)$. On regroupe les termes en $underline(s)$, on passe dans le domaine temporel et on divise par $tau$ :
    $ dv(s, t) + (mu_0/6 + 1) s/tau = -mu_0 e/(2 tau) $
]

// Cahier : la sortie tendrait vers −3e/2, et la tension d'entrée ne devrait pas
// dépasser −2V_sat/3. Or s = −(µ₀/2)/(µ₀/6 + 1) e ≈ −3e, comme avec ε = 0.
#question(réponse: [Oui])[
    Cet ALI peut-il fonctionner en régime linéaire ?
][
    Oui. Les coefficients de l'équation homogène sont de même signe, donc le montage est stable. En régime permanent, la dérivée est nulle :
    $ s = -(mu_0 slash 2)/(mu_0 slash 6 + 1) e approx -3 e $
    Le régime linéaire est possible tant que $abs(e) < V_"sat"/3 = #quan[5 V]$.
]
