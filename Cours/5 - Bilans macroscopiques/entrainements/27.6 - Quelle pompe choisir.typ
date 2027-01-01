#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "27.6",
    titre: "Quelle pompe choisir ?",
    durée: 3,
)

#let fontaine = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (eau, métal) = (luma(85%), luma(65%))
    let (g, d) = (0, 0.42) // les deux bords du tube
    let milieu = (g + d) / 2
    // L'eau, du coude d'arrivée au jet.
    line((-1.2, 0), (d, 0), (d, 6), (g, 6), (g, 0.42), (-1.2, 0.42), close: true, fill: eau, stroke: none)
    line((-1.2, 0), (d, 0), (d, 4.75), stroke: 0.8pt)
    line((-1.2, 0.42), (g, 0.42), (g, 4.75), stroke: 0.8pt)
    // La pompe et le robinet.
    rect((g - 0.5, 0.7), (d + 0.5, 1.35), fill: métal, stroke: 0.8pt)
    rect((g - 0.15, 4.75), (d + 0.15, 5.02), fill: métal, stroke: 0.8pt)
    let (A, B) = ((milieu, 0.42), (milieu, 5.35))
    for P in (A, B) { circle(P, radius: 0.06, fill: black) }
    content((d + 0.3, 0.25), $A$)
    content((g - 0.3, 5.35), $B$)
    content((-1.25, 0.21), anchor: "east", $P_0$)
    content((d + 0.12, 5.8), anchor: "west", $P_0$)
    content((g - 0.65, 1.02), anchor: "east", $(P)$)
    content((g - 0.35, 3.4), $T$)
    line((1.4, 0.42), (1.4, 5.35), mark: (symbol: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((1.52, 2.9), anchor: "west", $L$)
})

#let (L, D, ξ, U, g, μ) = (10, 10e-3, 0.022, 7.0, 9.81, 1000)
#let Dv = calc.pi * D * D / 4 * U
#let wu = U * U / 2 + g * L + ξ * L / D * U * U / 2

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie une fontaine dont le circuit d'eau est présenté ci-contre. Il comprend une pompe $(P)$ fournissant un travail utile massique $w_u$, reliée à un tube $T$ de longueur $L = #quan[10 m]$ et de diamètre $D = #quan[10 mm]$. Lors de son passage dans le tube, le fluide subit une perte de charge régulière correspondant à une perte d'énergie massique $Delta e_"pcr" = 1/2 xi L/D U^2$, où $U$ est la vitesse débitante du fluide dans le tube et $xi = #num("0.022")$.

        On suppose que, avant la pompe, le fluide est à une pression $P_0$ et de vitesse négligeable.

        On rappelle que le débit volumique s'écrit $D_v = S U$, avec $S$ la section de l'écoulement, et que l'expression de la relation de Bernoulli généralisée est :
        $ 1/2 Delta v^2 + (Delta P)/mu + g Delta z = w_u - Delta e_"pcr" $

        #question(réponse: [$D_v = #quan[0.55 L/s]$])[
            On souhaite une vitesse $U = #quan[7.0 m/s]$. Calculer le débit volumique nécessaire $D_v$ en #unit("L/s").
        ][
            $ D_v = S U = (pi D^2)/4 U = (pi times (#num("10e-3"))^2)/4 times #num("7.0") = #qty(Dv, "m^3/s", chiffres: 2) = #quan[0.55 L/s] $
        ]

        #question(réponse: [ⓒ])[
            Choisir la bonne façon d'appliquer la relation de Bernoulli généralisée au fluide parcourant ce circuit le long d'une ligne de courant $A B$, $A$ étant avant la pompe et $B$ après le robinet :
            #choix(colonnes: 2)[$1/2 U^2 + g L = w_u - 1/2 xi mu g L/D U^2$][$1/2 U^2 + P_0/mu + g L = w_u - 1/2 mu g xi L/D U^2$][$1/2 U^2 + g L = w_u - 1/2 xi L/D U^2$][$1/2 U^2 + P_0/mu + g L = w_u - 1/2 xi L/D U^2$]
        ][
            Réponse ⓒ.
            - La vitesse est négligeable en $A$ et vaut $U$ en $B$ : $Delta v^2 = U^2$.
            - La pression vaut $P_0$ avant la pompe comme après le robinet : $Delta P = 0$.
            - $B$ est à la distance $L$ au-dessus de $A$ : $Delta z = L$.
        ]
    ],
    fontaine,
)

#question(réponse: [ⓑ])[
    Pour obtenir un bilan de puissance à partir de la relation précédente, il faut la multiplier par :
    #choix[$D_v$][$mu D_v$][$mu$]
][
    Réponse ⓑ. La relation est un bilan d'énergie massique. On la multiplie par une masse et on la divise par un temps pour obtenir une puissance : on multiplie donc par le débit massique $D_m = mu D_v$.
]

#question(réponse: [$cal(P) = #qty(μ * Dv * wu, "W", chiffres: 2)$])[
    Quelle puissance la pompe doit-elle fournir pour atteindre le débit volumique souhaité ?
][
    La relation de la question b) donne $w_u = g L + 1/2 U^2 (1 + xi L/D) = #qty(wu, "J/kg", chiffres: 2)$, donc
    $ cal(P) = mu D_v w_u = mu D_v (g L + 1/2 U^2 (1 + xi L/D)) = #qty(μ * Dv * wu, "W", chiffres: 2) $
]

#question(réponse: [ⓒ])[
    Pour atteindre le débit volumique souhaité, on a le choix entre plusieurs pompes de différentes puissances $cal(P)_i$. Laquelle choisir ?
    #choix[$cal(P)_1 = #quan[100 W]$][$cal(P)_2 = #quan[300 W]$][$cal(P)_3 = #quan[500 W]$][$cal(P)_4 = #quan[700 W]$]
][
    Réponse ⓒ. Il faut une puissance supérieure à #qty(μ * Dv * wu, "W", chiffres: 2) : on prend la pompe de puissance immédiatement supérieure.
]
