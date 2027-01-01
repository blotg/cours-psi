#import "@local/prepa:0.1.1": *
#import "schémas.typ": charge

#show: entrainement.with(
    numéro: "2.9",
    titre: "Symétrie d'une distribution volumique de charge",
    durée: 1,
)

// (Π₁) est le plan (Oxz), celui de la feuille ; (Π₂) est le plan (Oxy), vu en
// perspective. Les charges sont centrées sur (Π₁).
#let distribution = canvas(length: 0.8cm, {
    import cetz.draw: *
    let axe = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    let y = (1.25, 0.95)
    line((0.35, 0), (3.6, 0), (rel: y), (0.35 + y.at(0), y.at(1)), close: true, fill: luma(88%), stroke: 0.6pt + luma(50%))
    content((3.6 + y.at(0), y.at(1)), anchor: "west", padding: 0.08, text(luma(35%))[($Pi_2$)])
    rect((0.75, -1.35), (3.3, 1.75), stroke: 0.9pt)
    content((3.3, 1.75), anchor: "south", padding: 0.08)[($Pi_1$)]
    line((0, 0), (4.4, 0), ..axe)
    content((4.4, 0), anchor: "west", padding: 0.08, $x$)
    line((0, 0), (0, 1.9), ..axe)
    content((0, 1.9), anchor: "south", padding: 0.08, $z$)
    line((0, 0), (y.at(0) * 1.35, y.at(1) * 1.35), ..axe)
    content((y.at(0) * 1.35, y.at(1) * 1.35), anchor: "south-west", padding: 0.03, $y$)
    content((0, 0), anchor: "north-east", padding: 0.06)[O]
    charge((1.45, 0.4), "+", rayon: 0.24)
    charge((1.45, -0.4), "-", rayon: 0.24)
    charge((2.65, 0.85), "+", rayon: 0.4)
    charge((2.65, -0.85), "-", rayon: 0.4)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Le champ électrique créé par la distribution volumique ci-contre est noté $va(E)$. Le plan $(Pi_1)$ est un plan de symétrie de la distribution. Le plan $(Pi_2)$ est un plan d'antisymétrie de la distribution.

        On rappelle qu'en tout point d'un plan de symétrie (resp. antisymétrie) de la distribution, le champ électrique appartient (resp. est perpendiculaire) à ce plan.

        #question(réponse: [$ey$])[
            Quel vecteur unitaire est normal au plan $(Pi_1)$ ?
        ][
            $(Pi_1)$ est le plan $(O x z)$ : le vecteur normal est $ey$.
        ]

        #question(réponse: [$ez$])[
            Quel vecteur unitaire est normal au plan $(Pi_2)$ ?
        ][
            $(Pi_2)$ est le plan $(O x y)$ : le vecteur normal est $ez$.
        ]
    ],
    distribution,
)

#question(réponse: [ⓓ])[
    En un point $"M"(x, 0, 0)$ de l'axe $(O x)$, identifier l'expression correcte parmi celles proposées.
    #choix[$va(E)("M") = va(0)$][$va(E)("M") = E("M") ex$][$va(E)("M") = E("M") ey$][$va(E)("M") = E("M") ez$]
][
    Réponse ⓓ. L'axe $(O x)$ appartient au plan d'antisymétrie $(Pi_2)$ : le champ électrique y est perpendiculaire à ce plan, donc suivant $ez$. Il est bien contenu dans le plan de symétrie $(Pi_1)$.
]
