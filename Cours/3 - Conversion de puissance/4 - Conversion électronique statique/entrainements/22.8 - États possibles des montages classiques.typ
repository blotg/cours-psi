#import "@local/prepa:0.1.1": *
#import "schémas.typ": stockage-inductif

#show: entrainement.with(
    numéro: "22.8",
    titre: "États possibles des montages classiques",
    durée: 1,
)

// Une source de tension et une source de courant, K₂ étant en parallèle de celle-ci.
#let hacheur-série = circuit(length: 0.68cm, {
    import zap: *
    let (l, h) = (2.5, 2.4)
    vsource("E", (0, 0), (0, h))
    switch("K1", (0, h), (l, h), label: (content: $K_1$, distance: 3pt))
    switch("K2", (l, h), (l, 0), label: (content: $K_2$, anchor: "south", distance: 3pt))
    isource("I", (l + 1.4, 0), (l + 1.4, h))
    wire((l, h), (l + 1.4, h))
    wire((0, 0), (l + 1.4, 0))
})

Les dipôles de type source de tension ne peuvent pas être placés en parallèle ni court-circuités. Les dipôles de type source de courant ne peuvent pas être placés en série ni placés en circuit ouvert. La bobine est considérée comme un dipôle de type source de courant.

Parmi les états suivants, lequel est autorisé ?

#set par(justify: false)
#let cas(schéma, états, réponse, corrigé) = question(réponse: réponse)[
    #box(width: 100% - 1.6em, baseline: 100% - 1em, grid(
        columns: (auto, 1fr),
        column-gutter: 0.4em,
        align: horizon,
        schéma, choix(colonnes: 1, ..états),
    ))
][#corrigé]
#grid(
    columns: (1.04fr, 1fr),
    column-gutter: 0.4em,
    cas(
        stockage-inductif(décor: false),
        ([$K_1$ et $K_2$ ouverts], [$K_1$ et $K_2$ fermés], [$K_1$ ouvert et $K_2$ fermé]),
    )[ⓒ][
        Réponse ⓒ. $K_1$ et $K_2$ ouverts, la bobine, considérée comme une source de courant, serait en circuit ouvert. $K_1$ et $K_2$ fermés, les sources de tension seraient en parallèle. L'état $K_1$ fermé et $K_2$ ouvert est lui aussi autorisé, mais ne figure pas dans les propositions.
    ],
    cas(
        hacheur-série,
        ([$K_1$ et $K_2$ ouverts], [$K_1$ et $K_2$ fermés], [$K_1$ fermé et $K_2$ ouvert]),
    )[ⓒ][
        Réponse ⓒ. $K_1$ et $K_2$ ouverts, la source de courant serait en circuit ouvert. $K_1$ et $K_2$ fermés, la source de tension serait court-circuitée. L'état $K_1$ ouvert et $K_2$ fermé est lui aussi autorisé, mais ne figure pas dans les propositions.
    ],
)
