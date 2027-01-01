#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.11",
    titre: "Prise en masse d'un mur de béton",
    durée: 4,
    sans-calculatrice: true,
)

#let mur = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (r, l, h) = (2.4, 1.6, 2)
    rect((-r, 0), (0, h), fill: rgb("#d2a679"), stroke: 0.6pt)
    rect((0, 0), (l, h), fill: luma(60%), stroke: 0.6pt)
    rect((l, 0), (l + 0.09, h), fill: black, stroke: 0.6pt)
    content((-r / 2, 1.2))[roche]
    content((l / 2, 1.2))[béton]
    line((l + 0.09, 0.8), (l + 0.3, 0.92), stroke: 0.5pt)
    content((l + 0.3, 0.95), anchor: "west", padding: 0.08)[coffrage]
    line((-r, -0.25), (l + 0.8, -0.25), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((l + 0.75, -0.5), $x$)
    for (x, nom) in ((0, $0$), (l, $L$)) {
        line((x, -0.12), (x, -0.38), stroke: 0.6pt)
        content((x, -0.62), nom)
    }
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un mur de béton est coulé entre une paroi rocheuse de température stationnaire #box($T_0 = #quan[20 °C]$) et un coffrage métallique maintenu à la température $T_1 = #quan[10 °C]$. Le mur de béton est d'épaisseur $L = #quan[1.0 m]$ et de conductivité thermique $lambda = #quan[1.2 W/K/m]$. La prise en masse du béton est le siège d'une réaction chimique exothermique dégageant une puissance volumique $p_v$.

        En régime stationnaire, la température $T(x)$ à l'abscisse $x$ vérifie l'équation différentielle #box($dv(T, x, 2) = -p_v/lambda$).
    ],
    mur,
)

#question(réponse: [$T(x) = p_v/(2 lambda) x (L - x) + (T_1 - T_0) x/L + T_0$])[
    Exprimer le profil de température $T(x)$ dans le béton.
][
    On intègre deux fois : $dv(T, x) = -p_v/lambda x + A$, puis $T(x) = -p_v/lambda x^2/2 + A x + B$. Les conditions aux limites $T(0) = T_0$ et $T(L) = T_1$ donnent $B = T_0$ et $A = (T_1 - T_0)/L + (p_v L)/(2 lambda)$, donc
    $ T(x) = p_v/(2 lambda) x (L - x) + (T_1 - T_0) x/L + T_0 $
]

#question(réponse: [ⓓ])[
    La température est maximale à l'abscisse $x_1 = 3 L slash 10$. L'expression de $p_v$ est :
    #choix[$3 lambda L (T_0 - T_1)$][$(3 lambda)/L^2 (T_0 - T_1)$][$5 lambda L (T_0 - T_1)$][$(5 lambda)/L^2 (T_0 - T_1)$]
][
    Réponse ⓓ. La dérivée $dv(T, x) = -p_v/lambda x + A$ s'annule en $x_1$, donc $p_v/lambda x_1 = A$ :
    $ p_v/lambda times (3 L)/10 = (T_1 - T_0)/L + (p_v L)/(2 lambda) quad "donc" quad p_v/lambda times L/5 = (T_0 - T_1)/L quad "et" quad p_v = (5 lambda)/L^2 (T_0 - T_1) $
]

#question(réponse: [$p_v = #qty(calc.round(5 * 1.2 * 10), "W/m^3")$])[
    Calculer $p_v$.
][
    $ p_v = (5 times #quan[1.2 W/K/m])/(#quan[1.0 m])^2 times #quan[10 K] = #qty(calc.round(5 * 1.2 * 10), "W/m^3") $
]
