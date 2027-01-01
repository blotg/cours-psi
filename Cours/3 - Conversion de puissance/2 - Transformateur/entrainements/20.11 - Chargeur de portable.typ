#import "@local/prepa:0.1.1": *
#import "schémas.typ": tension

#show: entrainement.with(
    numéro: "20.11",
    titre: "Chargeur de portable",
    durée: 2,
)

// Le cahier ne marque pas les bornes homologues ; elles sont ici en haut toutes
// les deux, ce que suppose l'expression N₁i₁ + N₂i₂.
#let montage = circuit(length: 0.8cm, {
    import zap: *
    transformateur("transfo", (0, 0))
    wire((-4.6, 1), "transfo.P+")
    wire((-4.6, -1), "transfo.P-")
    tension((-4.6, -0.8), (-4.6, 0.8), $u_1$)
    resistor("R", (-3.6, 1), (-3.6, -1), label: (content: $R$, anchor: "south", distance: 4pt))
    inductor("L", (-2.2, 1), (-2.2, -1), label: (content: $L$, anchor: "south", distance: 4pt))
    wire("transfo.S+", (2.6, 1))
    wire("transfo.S-", (2.6, -1))
    tension((2.6, -0.8), (2.6, 0.8), $u_2$, ancre: "west")
})

Un chargeur de portable est laissé branché sur le réseau EDF sans être connecté à un téléphone. Le chargeur comprend, entre autres, un transformateur. L'application du théorème d'Ampère dans le noyau du transformateur permet d'écrire :
$ integral.cont va(H) dot va(dd(ell)) = (B ell)/(mu_0 mu_r) = N_1 i_1 + N_2 i_2 $

#question(réponse: [$m = #num(6 / 230, chiffres: 2)$])[La tension efficace fournie par EDF est de $U = #quan[230 V]$. Calculer la valeur du rapport de transformation pour avoir une tension de sortie efficace de #quan[6.0 V] en fonctionnement nominal.][
    $m = #quan[6.0 V]/#quan[230 V] = #num(6 / 230, chiffres: 2)$
]

#grid(
    columns: (1fr, 2fr),
    column-gutter: 1.5em,
    question(réponse: [$i_2 = #quan[0 A]$])[Que vaut $i_2$ ?][
        Aucun téléphone n'est branché : le circuit secondaire est ouvert, donc $i_2 = #quan[0 A]$.
    ],
    question(réponse: [$i_1 = #quan[0 A]$])[Dans le modèle du transformateur idéal, la loi de transformation des courants est vérifiée ; quelle serait la valeur de $i_1$ ?][
        $i_1 = -m i_2 = #quan[0 A]$
    ],
)

#let (U, P) = (230, 0.30)
#let E = P * 365.25 * 86400
#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    [
        En fait, dans cette situation, le terme $(B ell)/(mu_0 mu_r)$ ne peut plus être négligé devant les autres termes. Le transformateur est alors équivalent au circuit ci-contre.

        #question(réponse: [$R = #quan[180 kΩ]$])[Calculer la valeur de $R$ sachant que la puissance consommée par le transformateur est $cal(P) = #quan[0.30 W]$.][
            La bobine ne consomme pas de puissance moyenne : $cal(P) = U^2/R$, donc $R = U^2/cal(P) = (#quan[230 V])^2/#quan[0.30 W] = #quan[1.8e5 Ω] = #quan[180 kΩ]$.
        ]
    ],
    montage,
)

#grid(
    columns: (1.2fr, 1fr),
    column-gutter: 1.5em,
    question(réponse: [$cal(E) = #qty(calc.round(E / 1e6, digits: 1), "MJ")$])[Calculer l'énergie consommée sur un an en mégajoules.][
        $cal(E) = cal(P) Delta t = #quan[0.30 W] times #num("365.25") times 24 times #quan[3600 s] = #qty(calc.round(E / 1e6, digits: 1), "MJ")$
    ],
    question(réponse: [$cal(E) = #qty(calc.round(E / 3.6e6, digits: 1), "kW h")$])[Convertir l'énergie trouvée en #unit("kW h").][
        $#quan[1 kW h] = #quan[3.6 MJ]$, donc $cal(E) = #num("9.5")/#num("3.6") thick unit("kW h") = #qty(calc.round(E / 3.6e6, digits: 1), "kW h")$.
    ],
)
