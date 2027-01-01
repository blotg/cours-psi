#import "@local/prepa:0.1.1": *
#import "schémas.typ": caractéristique, chronogramme, interrupteur

#show: entrainement.with(
    numéro: "22.9",
    titre: "Nature de l'interrupteur et chronogramme",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Les caractéristiques de la diode, du transistor et de l'interrupteur bidirectionnel sont rappelées ci-contre.

        Dans chacune des situations ci-dessous, indiquer la lettre correspondant à l'interrupteur le plus simple qu'il faut choisir.
    ],
    grid(
        columns: 3,
        column-gutter: 1.6em,
        row-gutter: 0.6em,
        align: center + horizon,
        [ⓐ], [ⓑ], [ⓒ],
        interrupteur("diode"), interrupteur("transistor"), interrupteur("bidirectionnel", diode-en-haut: true),
        caractéristique("diode"), caractéristique("transistor"), caractéristique("bidirectionnel"),
    ),
)

// Un couple de chronogrammes : l'interrupteur est bloqué sur [0, 1], passant sur
// [1, 3], puis de nouveau bloqué.
#let graphe(nom, courbe, y) = chronogramme(nom, (courbe,), y: y, taille: 0.56cm, nom-à-gauche: true)
#let u-positif = graphe($u(t)$, ((0, 1.4), (1, 1.4), (1, 0), (3, 0), (3, 1.4), (3.9, 1.4)), (0, 2.1))
#let i-positif = graphe($i(t)$, ((0, 0), (1, 0), (1, 1.4), (3, 1.4), (3, 0), (3.7, 0)), (0, 2.1))
// Un quart d'ellipse, de −1,7 à 0.
#let arc-ellipse(t0) = range(0, 21).map(k => (t0 + calc.sin(k * 4.5deg), -1.7 * calc.cos(k * 4.5deg)))
#let u-négatif = graphe(
    $u(t)$, (..arc-ellipse(0), (3, 0), ..arc-ellipse(3).slice(0, 19)), (-1.8, 0.5),
)
#let i-négatif = graphe($i(t)$, ((0, 0), (1, 0), (1, -0.55), (3, -1.7), (3, 0), (3.7, 0)), (-1.8, 0.5))
#let i-alternatif = graphe($i(t)$, ((0, 0), (1, 0), (1, -0.8), (3, 0.8), (3, 0), (3.7, 0)), (-1.1, 1.1))

#set par(justify: false)
#let cas(u, i, réponse, corrigé) = question(réponse: réponse)[
    #box(baseline: 100% - 1em, grid(columns: 2, column-gutter: 0.6em, align: horizon, u, i))
][#corrigé]
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.6em,
    cas(u-positif, i-positif)[ⓑ][
        Réponse ⓑ. On a $u >= 0$ et $i >= 0$ : il faut un transistor.
    ],
    cas(u-positif, i-négatif)[ⓐ][
        Réponse ⓐ. On a $u >= 0$ et $i <= 0$ : il faut une diode (en convention inverse).
    ],

    cas(u-négatif, i-positif)[ⓐ][
        Réponse ⓐ. On a $u <= 0$ et $i >= 0$ : il faut une diode (en convention directe).
    ],
    cas(u-positif, i-alternatif)[ⓒ][
        Réponse ⓒ. On a $u >= 0$ et $i$ peut être positif ou négatif : il faut un interrupteur bidirectionnel.
    ],
)
