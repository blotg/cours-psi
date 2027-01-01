#import "@local/prepa:0.1.1": *
#import "schémas.typ": branche, cpl, graphe-iE, repère-E, réaction

#show: entrainement.with(
    numéro: "29.5",
    titre: "Surpotentiels anodique et cathodique",
    durée: 1,
)

// 0,1 V et 5 mA par carreau. Les branches partent de 0,4 V et de 0,1 V et
// passent par (0,6 V ; 20 mA) et (−0,1 V ; −20 mA).
#let courbe = graphe-iE(
    E: (-0.2, 0.8),
    i: (-25, 25),
    échelle: (5, 0.08),
    pas: (0.1, 5),
    noms: ([$E$ (V)], [$i$ (mA)]),
    courbes: ((branches: (branche(0.4, (0.6, 20)), branche(0.1, (-0.1, -20))), de: -0.2, à: 0.7),),
    dessin: P => {
        import cetz.draw: *
        repère-E(P(0.1, 0), num("0.1"))
        repère-E(P(0.2, 0), $E_"ab"$, côté: "north", écart: 0.18)
        content((rel: (-0.08, -0.14), to: P(0, 0)), anchor: "north-east", text(8pt)[0])
        line((rel: (-0.1, 0), to: P(0, 5)), (rel: (0.1, 0), to: P(0, 5)), stroke: 0.8pt)
        content((rel: (-0.16, 0), to: P(0, 5)), anchor: "east", text(8pt)[5])
        réaction(P(0.5871, 17.5), [Red], [Ox])
        réaction(P(-0.0871, -17.5), [Red], [Ox], sens: -1)
    },
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        La courbe intensité-potentiel du couple Ox/Red est présentée ci-contre. Le surpotentiel est également appelé _surtension_.

        Le surpotentiel anodique est défini pour un courant de fonctionnement anodique $i_0 > 0$ par la relation $eta_a (i_0) = E(i_0) - E_"ab"$.

        Le surpotentiel cathodique est défini pour un courant de fonctionnement cathodique $i'_0 < 0$ par la relation $eta_c (i'_0) = E(i'_0) - E_"ab"$.

        #question(réponse: [$eta_a = #quan[0.4 V]$])[Évaluer le surpotentiel anodique pour $i_0 = #quan[20 mA]$.][
            On lit $E(#quan[20 mA]) = #quan[0.6 V]$ et $E_"ab" = #quan[0.2 V]$, donc $eta_a = #num("0.6") - #num("0.2") = #quan[0.4 V]$.
        ]

        #question(réponse: [$eta_c = #quan[-0.3 V]$])[Évaluer le surpotentiel cathodique pour $i'_0 = #quan[-20 mA]$.][
            On lit $E(#quan[-20 mA]) = #quan[-0.1 V]$, donc $eta_c = #num("-0.1") - #num("0.2") = #quan[-0.3 V]$.
        ]
    ],
    courbe,
)

#question(réponse: [$eta_(a,0) = #quan[0.2 V]$])[Estimer le surpotentiel anodique à courant nul : $eta_(a,0) = lim_(i_0 -> 0^+) eta_a (i_0)$.][
    Le courant anodique devient non nul à partir de #quan[0.4 V], donc $eta_(a,0) = #num("0.4") - #num("0.2") = #quan[0.2 V]$.
]

#question(réponse: [$eta_(c,0) = #quan[-0.1 V]$])[Estimer le surpotentiel cathodique à courant nul : $eta_(c,0) = lim_(i'_0 -> 0^-) eta_c (i'_0)$.][
    Le courant cathodique devient non nul en dessous de #quan[0.1 V], donc $eta_(c,0) = #num("0.1") - #num("0.2") = #quan[-0.1 V]$.
]
