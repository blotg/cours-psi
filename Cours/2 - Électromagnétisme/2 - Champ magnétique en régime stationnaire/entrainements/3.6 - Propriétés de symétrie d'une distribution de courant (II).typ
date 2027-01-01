#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.6",
    titre: "Propriétés de symétrie d'une distribution de courant (II)",
    durée: 2,
)

#let schéma = canvas(length: 0.33cm, {
    import cetz.draw: *
    quadrillage((-8, -6), (8, 6))
    line((-8, 0), (6, 0), ..trait-fléché())
    content((6, 0), anchor: "west", padding: 0.2, $x$)
    line((0, -6), (0, 4), ..trait-fléché())
    content((0, 4), anchor: "south", padding: 0.2, $y$)
    for x in (-4, 4) { sortant((x, 0), rayon: 0.45, fond: white) }
    content((-4, -0.6), anchor: "north", text(blue, $I$))
    let cyan = rgb("#0091c8")
    for (p, nom, ancre) in (
        ((5, 4), [P#sub[1]], "south-west"),
        ((-5, 4), [P#sub[2]], "south-east"),
        ((-5, -4), [P#sub[3]], "north-east"),
        ((5, -4), [P#sub[4]], "north-west"),
        ((0, 0), [O], "north-east"),
    ) {
        circle(p, radius: 0.13, fill: cyan, stroke: none)
        content(p, anchor: ancre, padding: 0.2, text(cyan, nom))
    }
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère la situation ci-contre, où deux fils infinis sont parcourus par des courants de même intensité $I$ et de même sens (de l'arrière vers l'avant).

        On rappelle qu'en tout point d'un plan de symétrie (respectivement d'antisymétrie) de la distribution, le champ magnétostatique est perpendiculaire (respectivement appartient) à ce plan.

        #question(réponse: [ⓐ, ⓒ et ⓓ])[
            Le plan $(x O y)$ est un plan d'antisymétrie pour la distribution. Quelles sont les propositions correctes ?
            #choix(colonnes: 1)[Le vecteur $ez$ est normal à ce plan.][Au point O, le champ $va(B)$ est selon $plus.minus ez$.][Au point P#sub[1], le champ $va(B)$ appartient à ce plan.][Au point P#sub[3], le champ $va(B)$ appartient à ce plan.]
        ][
            Réponses ⓐ, ⓒ et ⓓ. Le point O et les quatre points P#sub[i] sont dans le plan $(x O y)$. Le champ y appartient donc à ce plan : $va(B)("M") = B_x ("M") ex + B_y ("M") ey$.
        ]
    ],
    schéma,
)

#question(réponse: [ⓑ, ⓒ et ⓓ])[
    Le plan $(y O z)$ est un plan de symétrie pour la distribution. Quelles sont les propositions incorrectes ?
    #choix(colonnes: 2)[Le vecteur $ex$ est normal à ce plan.][$va(B)("P"_4) = B_y ("P"_4) ey + B_z ("P"_4) ez$][Au point P#sub[2], le champ $va(B)$ est selon $plus.minus ey$.][$va(B)("O") = B("O") ez$]
][
    Réponses ⓑ, ⓒ et ⓓ. En tout point M du plan $(y O z)$, le champ est perpendiculaire à ce plan : $va(B)("M") = B_x ("M") ex$. C'est le cas en O, donc ⓓ est incorrecte. Les points P#sub[2] et P#sub[4] n'appartiennent pas à ce plan : la composante $B_x$ n'y est pas nulle, donc ⓑ et ⓒ sont incorrectes.
]

#question(réponse: [ⓐ, ⓒ et ⓓ])[
    Quelles sont les propositions incomplètes ou incorrectes ?
    #choix(colonnes: 2)[Le plan $(x O z)$ est un plan d'antisymétrie pour la distribution.][$va(B)("O") = va(0)$][Le champ $va(B)$ est toujours perpendiculaire au plan $(x O z)$.][$va(B)("P"_2) = -va(B)("P"_1)$]
][
    Réponses ⓐ, ⓒ et ⓓ.
    - ⓐ : les deux fils sont dans le plan $(x O z)$, qui est donc un plan de symétrie.
    - ⓑ est correcte : O appartient aux plans de symétrie $(x O z)$ et $(y O z)$. Le champ doit y être perpendiculaire à ces deux plans, donc il est nul.
    - ⓒ est incomplète : le champ n'est perpendiculaire au plan $(x O z)$ qu'aux points de ce plan.
    - ⓓ : le champ magnétique est antisymétrique par rapport au plan de symétrie $(y O z)$, donc $B_x ("P"_2) = B_x ("P"_1)$ et $B_y ("P"_2) = -B_y ("P"_1)$. Seule la composante selon $ey$ change de signe.
]
