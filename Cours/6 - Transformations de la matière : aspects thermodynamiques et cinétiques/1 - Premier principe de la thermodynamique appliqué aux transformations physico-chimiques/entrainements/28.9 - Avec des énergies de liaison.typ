#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.9",
    titre: "Avec des énergies de liaison",
    durée: 3,
)

// Cahier : ni la sublimation du carbone, ni la vaporisation de l'éthanol ne sont
// données ni prises en compte à la question e), d'où -1,66·10³ kJ/mol, très loin
// de la valeur tabulée (-277 kJ/mol).

// Une rangée de liaisons, et la valeur associée à chacune.
#let tableau(titre, grandeur, liaisons, valeurs) = table(
    columns: 1 + liaisons.len(),
    align: center + horizon,
    stroke: 0.5pt + luma(50%),
    inset: 0.45em,
    titre, ..liaisons,
    grandeur, ..valeurs,
)

On s'intéresse à la formation d'éthanol liquide #ce("C2H5OH(l)") à partir des corps simples pris dans leur état standard de référence. L'énergie de liaison $cal(E)("A–B")$ est l'énergie à fournir pour rompre la liaison A–B en phase gazeuse de manière homolytique, c'est-à-dire de telle sorte que les deux électrons de la liaison se partagent entre les deux atomes. Quelques énergies de liaison sont données ci-dessous.

#align(center, tableau(
    [Liaison],
    [Énergie de liaison $cal(E)$ (#unit("kJ/mol"))],
    ([C–C], [C–H], [C–O], [O–H], [H–H], [O=O]),
    (num("346"), num("411"), num("358"), num("459"), num("435"), num("502")),
))

On donne aussi l'enthalpie standard de sublimation du carbone, $Delta_"sub" H^circ (ce("C")) = #quan[717 kJ/mol]$, et l'enthalpie standard de vaporisation de l'éthanol, $Delta_"vap" H^circ (ce("C2H5OH")) = #quan[42 kJ/mol]$.

#question(réponse: [ⓐ, ⓑ et ⓓ])[
    Parmi les corps simples suivants, identifier ceux impliqués dans la formation de l'éthanol.
    #choix[#ce("O2(g)")][#ce("H2(g)")][#ce("N2(g)")][#ce("C(s)")]
][
    Réponses ⓐ, ⓑ et ⓓ. L'éthanol est constitué de carbone, d'hydrogène et d'oxygène : sa réaction de formation fait intervenir les corps simples correspondants, dans leur état standard.
]

#question(réponse: [$2 thin ce("C(s)") + 3 thin ce("H2(g)") + 1/2 thin ce("O2(g)") -> ce("C2H5OH(l)")$])[
    En supposant une stœchiométrie de 1 pour l'éthanol, établir l'équation de la réaction de formation de l'éthanol à partir des corps simples identifiés à la question précédente.
][
    Une mole d'éthanol contient 2 moles d'atomes de carbone, 6 moles d'atomes d'hydrogène et 1 mole d'atomes d'oxygène :
    $ 2 thin ce("C(s)") + 3 thin ce("H2(g)") + 1/2 thin ce("O2(g)") -> ce("C2H5OH(l)") $
]

#let lewis = canvas(length: 0.62cm, {
    import cetz.draw: *
    let atomes = (
        H1: (0, 0), C1: (1, 0), C2: (2, 0), O: (3, 0), H2: (4, 0),
        H3: (1, 1), H4: (1, -1), H5: (2, 1), H6: (2, -1),
    )
    for (nom, position) in atomes {
        content(position, nom.first(), name: nom, padding: 0.07)
    }
    for (a, b) in (("H1", "C1"), ("C1", "C2"), ("C2", "O"), ("O", "H2"), ("C1", "H3"), ("C1", "H4"), ("C2", "H5"), ("C2", "H6")) {
        line(a, b, stroke: 0.7pt)
    }
    // Les deux doublets non liants de l'oxygène.
    for y in (0.36, -0.36) { line((2.78, y), (3.22, y), stroke: 0.9pt) }
})

#grid(
    columns: (0.7fr, 1fr),
    column-gutter: 1em,
    question(réponse: auto)[
        Donner le schéma de Lewis de l'éthanol.
    ][
        #lewis
    ],
    question(réponse: auto)[
        Dénombrer le nombre de liaisons et remplir le tableau suivant.
        #tableau([Liaison], [Nombre de liaisons], ([C–C], [C–H], [C–O], [O–H]), (h(1.5em),) * 4)
    ][
        #tableau([Liaison], [Nombre de liaisons], ([C–C], [C–H], [C–O], [O–H]), ([1], [5], [1], [1]))
    ],
)

#question(réponse: [$Delta_f H^circ (ce("C2H5OH(l)")) = #quan[-270 kJ/mol]$])[
    Exprimer et calculer, en #unit("kJ/mol"), l'enthalpie standard de formation de l'éthanol liquide.
][
    On sublime le carbone et on rompt les liaisons des réactifs, on forme les liaisons de l'éthanol gazeux, puis on le liquéfie :
    $
        Delta_f H^circ (ce("C2H5OH(l)")) & = 2 Delta_"sub" H^circ (ce("C")) + 3 cal(E)("H–H") + 1/2 cal(E)("O=O") \
                                         & quad - (5 cal(E)("C–H") + cal(E)("C–C") + cal(E)("C–O") + cal(E)("O–H")) - Delta_"vap" H^circ (ce("C2H5OH")) \
                                         & = 2 times 717 + 3 times 435 + 1/2 times 502 - (5 times 411 + 346 + 358 + 459) - 42 = #quan[-270 kJ/mol]
    $
    La valeur tabulée est #quan[-277 kJ/mol] : l'écart vient des énergies de liaison, qui sont des moyennes sur plusieurs molécules.
]
