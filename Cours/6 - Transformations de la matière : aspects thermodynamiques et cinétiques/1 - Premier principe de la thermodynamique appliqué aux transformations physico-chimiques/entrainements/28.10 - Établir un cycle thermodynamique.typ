#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.10",
    titre: "Établir un cycle thermodynamique",
    durée: 4,
    sans-calculatrice: true,
)

// Une proposition trop longue pour la ligne : la suite s'aligne sur le début du
// texte, et non sous la lettre.
#let sur-deux-lignes(corps) = box(width: 1fr, corps)

#let cycle = canvas(length: 0.8cm, {
    import cetz.draw: *
    let nœud(position, corps, nom) = content(position, corps, name: nom, padding: 0.12)
    nœud((0, 2), $ce("N2(g)") + 3 thin ce("H2(g)")$, "réactifs")
    nœud((4.9, 2), $2 thin ce("NH3(l)")$, "liquide")
    nœud((0, 0), $2 thin ce("N(g)") + 6 thin ce("H(g)")$, "atomes")
    nœud((4.9, 0), $2 thin ce("NH3(g)")$, "gaz")
    let flèche = (mark: (end: "straight", scale: 0.6), stroke: 0.6pt)
    line("réactifs", "liquide", ..flèche)
    line("réactifs", "atomes", ..flèche)
    line("atomes", "gaz", ..flèche)
    line("gaz", "liquide", ..flèche)
    content((2.75, 1.72))[(1)]
    content((5.25, 1))[(2)]
    content((0.12, 1), anchor: "west", text(9pt, $cal(E)("N≡N") + 3 times cal(E)("H–H")$))
    content((2.75, -0.35), text(9pt, $-6 times cal(E)("N–H")$))
})

// Cahier : « à 208 K » (la question c) et le reste de la fiche sont à 298 K) et
// « la réaction de formation de l'ammoniac liquide », dont l'équation aurait
// alors un coefficient 1 devant l'ammoniac.
#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère la réaction de synthèse de l'ammoniac liquide #ce("NH3(l)") à #quan[298 K], dont l'équation est :
        $ ce("N2(g)") + 3 thin ce("H2(g)") -> 2 thin ce("NH3(l)") $
    ],
    table(
        columns: 4,
        align: center + horizon,
        stroke: 0.5pt + luma(50%),
        inset: 0.45em,
        [Liaison], [H–H], [N–H], $"N≡N"$,
        [Énergie de liaison $cal(E)$ (#unit("kJ/mol"))], num("450"), num("400"), num("960"),
    ),
)
L'enthalpie standard de formation de l'ammoniac liquide est notée $Delta_f H^circ (ce("NH3(l)"))$. Son enthalpie standard de vaporisation est $Delta_"vap" H^circ (ce("NH3(l)")) = #quan[20 kJ/mol]$. Quelques énergies de liaison sont données ci-dessus.

L'énergie de liaison, notée $cal(E)("A–B")$, est définie comme étant l'énergie à fournir pour rompre la liaison A–B en phase gazeuse de manière homolytique, c'est-à-dire de telle sorte que les deux électrons de la liaison covalente se partagent entre A et B.

#question(réponse: [ⓐ, ⓒ et ⓓ])[
    Indiquer les réponses exactes.
    #choix(colonnes: 1)[L'énergie de liaison $cal(E)("H–H")$ est l'énergie à fournir pour rompre une liaison simple H–H.][Pour former une mole de #ce("N2(g)") à partir de deux moles de #ce("N(g)"), il faut fournir une énergie égale à $2 times cal(E)("N≡N")$.][Pour former une mole de #ce("NH3(g)"), il faut disposer d'une mole de #ce("N(g)") et de trois moles de #ce("H(g)").][#sur-deux-lignes[La formation d'une mole de #ce("NH3(g)") à partir d'une mole de #ce("N(g)") et de trois moles de #ce("H(g)") libère une énergie égale à $3 times cal(E)("N–H")$.]]
][
    Réponses ⓐ, ⓒ et ⓓ. L'affirmation ⓐ est la définition de l'énergie de liaison. L'affirmation ⓑ est fausse : la formation d'une mole de #ce("N2(g)") à partir de deux moles de #ce("N(g)") libère une énergie égale à $cal(E)("N≡N")$. Les affirmations ⓒ et ⓓ sont exactes, car la molécule d'ammoniac compte trois liaisons N–H.
]

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    question(réponse: [ⓓ])[
        Indiquer les expressions des énergies associées aux étapes (1) et (2) du cycle ci-contre.
        #choix(colonnes: 1)[$(1) = Delta_f H^circ (ce("NH3(l)"))$ et $(2) = -Delta_"vap" H^circ (ce("NH3(l)"))$][$(1) = 2 Delta_f H^circ (ce("NH3(l)"))$ et $(2) = 2 Delta_"vap" H^circ (ce("NH3(l)"))$][$(1) = Delta_f H^circ (ce("NH3(l)"))$ et $(2) = Delta_"vap" H^circ (ce("NH3(l)"))$][$(1) = 2 Delta_f H^circ (ce("NH3(l)"))$ et $(2) = -2 Delta_"vap" H^circ (ce("NH3(l)"))$]
    ][
        Réponse ⓓ. L'étape (1) forme deux moles d'ammoniac liquide à partir des corps simples. L'étape (2) est la liquéfaction de deux moles d'ammoniac, inverse de la vaporisation : elle libère de l'énergie.
    ],
    cycle,
)

#question(réponse: [$Delta_f H^circ (ce("NH3(l)")) = #quan[-65 kJ/mol]$])[
    Calculer $Delta_f H^circ (ce("NH3(l)"))$ à #quan[298 K], en #unit("kJ/mol").
][
    L'enthalpie est une fonction d'état : l'étape (1) a la même variation d'enthalpie que le chemin qui passe par les atomes.
    $
        2 Delta_f H^circ (ce("NH3(l)")) & = cal(E)("N≡N") + 3 cal(E)("H–H") - 6 cal(E)("N–H") - 2 Delta_"vap" H^circ (ce("NH3(l)")) \
                                        & = 960 + 3 times 450 - 6 times 400 - 2 times 20 = #quan[-130 kJ/mol]
    $
    Donc $Delta_f H^circ (ce("NH3(l)")) = #quan[-65 kJ/mol]$.
]
