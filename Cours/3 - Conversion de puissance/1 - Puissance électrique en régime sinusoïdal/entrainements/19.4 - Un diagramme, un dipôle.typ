#import "@local/prepa:0.1.1": *
#import "schémas.typ": axe, bleu, fresnel, rouge, tension, vecteur

#show: entrainement.with(
    numéro: "19.4",
    titre: "Un diagramme, un dipôle",
    durée: 1,
)

// Dipôles (1) et (2) : R en série avec C ou L. Le courant entre par le haut et
// revient par le fil du bas : tensions et courant en convention récepteur.
#let série(composant, nom, numéro) = circuit(length: 0.8cm, {
    import zap: *
    import cetz.draw: *
    node("A", (0, 0))
    node("B", (0, -2.2))
    resistor("R", (0, 0), (2, 0), label: (content: $R$, anchor: "south", distance: 4pt))
    composant("X", (2, 0), (2, -2.2), label: (content: nom, distance: 4pt))
    fil((2, -2.2), (0, -2.2), i: (content: $i$, anchor: "south"))
    tension((0, -2), (0, -0.2), $U$)
    tension((1.8, 0.45), (0.2, 0.45), $U_1$, ancre: "south")
    tension((3.2, -2), (3.2, -0.2), $U_2$, ancre: "west")
    content((1.4, -3), numéro)
})

// Dipôles (3) et (4) : deux composants en parallèle, i₁ dans le premier et i₂
// dans le second.
#let dérivation(composant1, nom1, composant2, nom2, numéro) = circuit(length: 0.8cm, {
    import zap: *
    import cetz.draw: *
    node("A", (0, 0))
    node("B", (0, -2.2))
    fil((0, 0), (1.8, 0), i: $i$)
    fil((1.8, 0), (3.4, 0), i: $i_2$)
    composant1("X1", (1.8, 0), (1.8, -2.2), label: (content: nom1, distance: 4pt), position: 44%)
    composant2("X2", (3.4, 0), (3.4, -2.2), label: (content: nom2, distance: 4pt))
    wire((0, -2.2), (3.4, -2.2))
    mark((1.8, -1.97), (1.8, -2.05), symbol: ">", fill: black, stroke: 0pt, anchor: "center")
    content((1.98, -1.97), anchor: "west", $i_1$)
    tension((0, -2), (0, -0.2), $U$)
    content((1.9, -3), numéro)
})

On considère les quatre dipôles donnés ci-dessous.

#align(center, grid(
    columns: 4,
    column-gutter: 1fr,
    align: bottom,
    série(zap.capacitor, $C$)[(1)],
    série(zap.inductor, $L$)[(2)],
    dérivation(zap.capacitor, $C$, zap.resistor, $R$)[(3)],
    dérivation(zap.resistor, $R$, zap.inductor, $L$)[(4)],
))

// Cahier : « Pour les propositions a) et b), U constitue la référence des phases
// et, pour les propositions c) et d), I ». C'est l'inverse : l'axe en tirets
// porte U₁ = R i dans a) et b), et le courant de R, en phase avec U, dans c) et d).
À chacun des diagrammes de Fresnel proposés, associer l'un des dipôles donnés ci-dessus. _Pour les propositions a) et b), $va(I)$ constitue la référence des phases et, pour les propositions c) et d), $va(U)$ constitue la référence des phases._

// `sens` : +1 si le second vecteur est en avance de π/2, -1 s'il est en retard.
#let diagramme(sens, total, horizontal, vertical) = fresnel({
    let (dessous, dessus) = if sens > 0 { ("north", "south") } else { ("south", "north") }
    axe((1.7, 0), longueur: 0.6)
    vecteur((0, 0), (1.7, 0), horizontal, couleur: rouge, ancre: dessous)
    vecteur((1.7, 0), (1.7, sens * 1), vertical, couleur: bleu, ancre: "west")
    vecteur((0, 0), (1.7, sens * 1), total, ancre: dessus + "-east", écart: 0.04)
})

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [Dipôle (2)])[#diagramme(1, $va(U)$, $va(U)_1$, $va(U)_2$)][
        Dipôle (2). $va(U)_1$ est en phase avec $va(I)$ : c'est la tension aux bornes d'une résistance. $va(U)_2$ fait un angle $+pi/2$ avec $va(I)$ : c'est la tension aux bornes d'une bobine.
    ],
    question(réponse: [Dipôle (1)])[#diagramme(-1, $va(U)$, $va(U)_1$, $va(U)_2$)][
        // Cahier : U₁ et U₂ échangées (« La tension U₂ est proportionnelle à i »).
        Dipôle (1). $va(U)_1$ est en phase avec $va(I)$ : c'est la tension aux bornes d'une résistance. $va(U)_2$ fait un angle $-pi/2$ avec $va(I)$ : c'est la tension aux bornes d'un condensateur.
    ],
    question(réponse: [Dipôle (3)])[#diagramme(1, $va(I)$, $va(I)_2$, $va(I)_1$)][
        // Cahier : « I₁ fait un angle -π/2 avec U […] dans une bobine ».
        Dipôle (3). $va(I)_2$ est en phase avec $va(U)$ : c'est le courant dans une résistance. $va(I)_1$ fait un angle $+pi/2$ avec $va(U)$ : c'est le courant dans un condensateur.
    ],
    question(réponse: [Dipôle (4)])[#diagramme(-1, $va(I)$, $va(I)_1$, $va(I)_2$)][
        // Cahier : « I₂ fait un angle +π/2 avec U […] dans un condensateur ».
        Dipôle (4). $va(I)_1$ est en phase avec $va(U)$ : c'est le courant dans une résistance. $va(I)_2$ fait un angle $-pi/2$ avec $va(U)$ : c'est le courant dans une bobine.
    ],
)
