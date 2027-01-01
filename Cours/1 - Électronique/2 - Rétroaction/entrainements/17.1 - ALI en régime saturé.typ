#import "@local/prepa:0.1.1": *
#import "schémas.typ": comparateur-hystérésis, montage, point, tension

#show: entrainement.with(
    numéro: "17.1",
    titre: "ALI en régime saturé",
    durée: 1,
)

#block(sticky: true)[Parmi les montages suivants, indiquer si l'ALI utilisé est en régime saturé de manière certaine.]

#let non-bouclé = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -1.9
    wire((-2.4, 0.45), (-0.9, 0.45))
    wire((-0.9, -0.45), (-1.6, -0.45), (-1.6, bas))
    frame("masse", (-1.6, bas))
    wire((0.9, 0), (1.6, 0))
    tension((-2.4, 0.45), bas, $e$)
    tension((1.6, 0), bas, $s$, côté: "est")
})

// Cahier : l'entrée non-inverseuse est à la masse, et un fil relie la source e à la
// sortie s. Le corrigé y voit pourtant un montage suiveur : c'est lui qui est dessiné.
#let suiveur = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -1.9
    wire((-2.4, -0.45), (-0.9, -0.45))
    wire((-0.9, 0.45), (-1.6, 0.45), (-1.6, 1.35), (1.6, 1.35), (1.6, 0))
    wire((0.9, 0), (1.6, 0))
    tension((-2.4, -0.45), bas, $e$)
    tension((1.6, 0), bas, $s$, côté: "est")
})

#set par(justify: false)
#grid(
    columns: (auto,) * 3,
    column-gutter: 1fr,
    question(réponse: [Oui])[#box(baseline: 100% - 0.7em, non-bouclé)][
        #block(width: 3.6cm)[Oui. L'ALI n'est pas bouclé, la saturation s'impose.]
    ],
    question(réponse: [Non])[#box(baseline: 100% - 0.7em, suiveur)][
        #block(width: 4.2cm)[Non. La rétroaction a lieu sur l'entrée inverseuse : l'ALI peut _a priori_ fonctionner en régime linéaire. Il s'agit d'un montage suiveur.]
    ],
    question(réponse: [Oui])[#box(baseline: 100% - 0.7em, comparateur-hystérésis())][
        #block(width: 5.5cm)[Oui. La rétroaction a lieu sur l'entrée non-inverseuse : l'ALI fonctionne en régime saturé. Il s'agit d'un comparateur à hystérésis non-inverseur.]
    ],
)
