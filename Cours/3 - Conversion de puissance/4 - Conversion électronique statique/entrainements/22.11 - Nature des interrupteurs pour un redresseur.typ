#import "@local/prepa:0.1.1": *
#import "schémas.typ": caractéristique, intensité, interrupteur, tension

#show: entrainement.with(
    numéro: "22.11",
    titre: "Nature des interrupteurs pour un redresseur",
    durée: 2,
)

// Le pont, orienté comme dans le cahier : i₁ va du nœud du haut à celui de gauche,
// i₂ du nœud de droite à celui du haut, i₃ du nœud du bas à celui de droite, i₄ du
// nœud de gauche à celui du bas ; les quatre tensions sont fléchées vers le haut.
#let schéma = circuit(length: 0.68cm, {
    import zap: *
    import cetz.draw: *
    let (xg, xd, h) = (2.6, 5.8, 2.4)
    vsource("E", (0, -h), (0, h))
    isource("I", (xg, 0), (xd, 0))
    wire((0, h), (xd, h))
    wire((0, -h), (xd, -h))
    // Chaque interrupteur occupe le milieu de sa branche ; un bout de fil du côté
    // de la charge ou du nœud porte l'intensité.
    let l = 0.7
    switch("K1", (xg, h), (xg, l))
    intensité((xg, l), (xg, 0), $i_1$, côté: "west")
    switch("K2", (xd, 0), (xd, h - l))
    intensité((xd, h - l), (xd, h), $i_2$, côté: "east")
    switch("K3", (xd, -h), (xd, -l))
    intensité((xd, -l), (xd, 0), $i_3$, côté: "east")
    switch("K4", (xg, 0), (xg, l - h))
    intensité((xg, l - h), (xg, -h), $i_4$, côté: "west")
    tension((xg - 0.55, 0.6), (xg - 0.55, h - 0.35), $u_1$, "east")
    tension((xg - 0.55, 0.35 - h), (xg - 0.55, -0.6), $u_4$, "east")
    tension((xd + 0.55, 0.6), (xd + 0.55, h - 0.35), $u_2$, "west")
    tension((xd + 0.55, 0.35 - h), (xd + 0.55, -0.6), $u_3$, "west")
})

// Insécable, pour que le titre ne reste pas seul en bas de page.
#block(breakable: false, width: 100%)[
    Les caractéristiques de la diode et du transistor sont rappelées ci-dessous.
    #align(center, grid(
        columns: 7,
        column-gutter: 1em,
        align: horizon,
        [ⓐ], interrupteur("diode"), caractéristique("diode"),
        h(2em),
        [ⓑ], interrupteur("transistor"), caractéristique("transistor"),
    ))
]

#set par(justify: false)
#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    align: horizon,
    [
        Déterminer la nature des interrupteurs dans le montage ci-contre. On donne les signes des courants et des tensions :
        $
            cases(
                u_1 = 0 ";" & i_1 >= 0,
                u_2 >= 0 ";" & i_2 = 0,
                u_3 = 0 ";" & i_3 <= 0,
                u_4 >= 0 ";" & i_4 = 0,
            ) quad "en début de période et" quad
            cases(
                u_1 <= 0 ";" & i_1 = 0,
                u_2 = 0 ";" & i_2 >= 0,
                u_3 <= 0 ";" & i_3 = 0,
                u_4 = 0 ";" & i_4 <= 0,
            ) quad "sinon."
        $
    ],
    schéma,
)

#grid(
    columns: (1fr,) * 4,
    column-gutter: 0.8em,
    question(réponse: [ⓐ])[Interrupteur 1][
        Réponse ⓐ. $u_1 <= 0$ et #box($i_1 >= 0$) en convention récepteur : c'est une diode (en convention directe).
    ],
    question(réponse: [ⓐ])[Interrupteur 2][
        Réponse ⓐ. Attention, $u_2$ et $i_2$ ne sont pas en convention récepteur. On pose $u'_2 = -u_2$ : on a $u'_2 <= 0$ et $i_2 >= 0$, c'est une diode (en convention directe).
    ],
    question(réponse: [ⓐ])[Interrupteur 3][
        Réponse ⓐ. Attention, $u_3$ et $i_3$ ne sont pas en convention récepteur. On pose $u'_3 = -u_3$ : on a $u'_3 >= 0$ et $i_3 <= 0$, c'est une diode (en convention inverse).
    ],
    question(réponse: [ⓐ])[Interrupteur 4][
        Réponse ⓐ. $u_4 >= 0$ et #box($i_4 <= 0$) en convention récepteur : c'est une diode (en convention inverse).
    ],
)
