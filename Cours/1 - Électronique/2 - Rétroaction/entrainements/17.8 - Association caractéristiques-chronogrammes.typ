#import "@local/prepa:0.1.1": *
#import "schémas.typ": caractéristique, chronogramme, créneau, légende

#show: entrainement.with(
    numéro: "17.8",
    titre: "Association caractéristiques/chronogrammes",
    durée: 2,
)

#block(sticky: true)[On considère des montages à ALI fonctionnant en régime saturé. Les relations entre leurs tensions d'entrée $e$ et de sortie $s$ sont représentées sur les caractéristiques suivantes :]

#grid(
    columns: (auto,) * 6,
    column-gutter: 1fr,
    caractéristique(nom: [(1)]),
    caractéristique(inverseur: true, nom: [(2)]),
    caractéristique(seuils: (0.4,), nom: [(3)]),
    caractéristique(seuils: (0.4,), inverseur: true, nom: [(4)]),
    caractéristique(seuils: (-0.55, 0.55), nom: [(5)]),
    caractéristique(seuils: (-0.55, 0.55), inverseur: true, nom: [(6)]),
)

// Les seuils sont à ± 0,7 fois l'amplitude de e, soit un huitième de période
// de part et d'autre de son maximum.
#let chrono(départ, bascules) = box(baseline: 50%, chronogramme(
    plein: t => 1.1 * calc.cos(2 * calc.pi * t),
    interrompu: créneau(départ, bascules),
    x: 1.7cm,
    y: 0.7cm,
))
#let zéro = (-0.75, -0.25, 0.25, 0.75)
#let décalé = (-1.125, -0.875, -0.125, 0.125, 0.875, 1.125)
#let hystérésis = (-1.125, -0.625, -0.125, 0.375, 0.875)

Associer un chronogramme à chacune des caractéristiques données ci-dessus. #h(1fr) #légende($s(t)$, $e(t)$)

#set par(justify: false)
#grid(
    columns: (1fr,) * 3,
    column-gutter: 1em,
    row-gutter: 0.5em,
    question(réponse: [Caractéristique (3)])[#chrono(-1, décalé)][
        Caractéristique (3). Il n'y a qu'une tension de bascule, non nulle : c'est un comparateur simple décalé, (3) ou (4). $s$ est positive quand $e$ est supérieure à la tension de bascule.
    ],
    question(réponse: [Caractéristique (1)])[#chrono(1, zéro)][
        Caractéristique (1). Il n'y a qu'une tension de bascule, nulle : c'est (1) ou (2). $s$ est positive quand $e$ est positive.
    ],
    question(réponse: [Caractéristique (5)])[#chrono(-1, hystérésis)][
        Caractéristique (5). Il y a deux tensions de bascule : c'est un comparateur à hystérésis, (5) ou (6). $s$ devient positive quand $e$ atteint la tension de bascule positive en augmentant.
    ],
    question(réponse: [Caractéristique (6)])[#chrono(1, hystérésis)][
        Caractéristique (6). Il y a deux tensions de bascule : c'est (5) ou (6). $s$ devient négative quand $e$ atteint la tension de bascule positive en augmentant.
    ],
    question(réponse: [Caractéristique (4)])[#chrono(1, décalé)][
        Caractéristique (4). Il n'y a qu'une tension de bascule, non nulle : c'est (3) ou (4). $s$ est négative quand $e$ est supérieure à la tension de bascule.
    ],
    question(réponse: [Caractéristique (2)])[#chrono(-1, zéro)][
        Caractéristique (2). Il n'y a qu'une tension de bascule, nulle : c'est (1) ou (2). $s$ est négative quand $e$ est positive.
    ],
)
