#import "@local/prepa:0.1.1": *
#import "schémas.typ": branche, cpl, graphe-iE, repère-E, repérage, rond

#show: entrainement.with(
    numéro: "29.3",
    titre: "Parties anodique et cathodique de la courbe $i(E)$",
    durée: 1,
)

// La flèche de chaque réaction manque : c'est la question posée.
#let courbe = graphe-iE(
    E: (-9, 1),
    i: (-5, 5),
    échelle: (0.45, 0.28),
    pas: (1, 1),
    noms: ([$E$ (V)], [$i$ (A)]),
    courbes: (
        (branches: (branche(-4.5, (-2.5, 5), pente: 0.18, exposant: 2.4),), de: -4.5, à: -2),
        (branches: (branche(-4.5, (-6.5, -5), pente: 0.18, exposant: 2.4),), de: -7, à: -4.5, couleur: red),
    ),
    dessin: P => {
        import cetz.draw: *
        repère-E(P(-4.5, 0), $E_"ab"$, côté: "north", écart: 0.18)
        for (e, j, nom) in ((-2.69, 3.5, 1), (-6.31, -3.5, 2)) {
            repérage(P(e, j), nom)
            content((rel: (-0.35, 0), to: P(e, j)), anchor: "east", text(8pt, ce("Fe")))
            content((rel: (0.35, 0), to: P(e, j)), anchor: "west", text(8pt, ce("Fe^2+")))
        }
    },
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        La courbe intensité-potentiel du couple #cpl("Fe^2+", "Fe") est donnée ci-contre. La partie anodique de la courbe $i(E)$ est la portion de courbe pour laquelle l'intensité du courant arrivant au niveau de l'électrode de travail est positive. Dans ces conditions, l'électrode de travail se comporte en anode.

        #question(réponse: [#ce("Fe -> Fe^2+ + 2 e^-")])[Quelle réaction se produit sur l'électrode de travail lorsque le courant est positif ?][
            Une anode est le siège d'une oxydation : #ce("Fe -> Fe^2+ + 2 e^-").
        ]

        #question(réponse: [ⓐ])[
            En #rond(1), nous devons placer une flèche indiquant le sens de la réaction se produisant. Laquelle choisir ?
            #choix[$-->$][$<--$]
        ][
            Réponse ⓐ : le fer #ce("Fe") est oxydé en #ce("Fe^2+").
        ]
    ],
    courbe,
)

La partie cathodique de la courbe $i(E)$ est la portion de courbe pour laquelle l'intensité du courant arrivant au niveau de l'électrode de travail est négative. Dans ces conditions, l'électrode de travail se comporte en cathode.

#question(réponse: [#ce("Fe^2+ + 2 e^- -> Fe")])[Quelle réaction se produit sur l'électrode de travail lorsque le courant est négatif ?][
    Une cathode est le siège d'une réduction : #ce("Fe^2+ + 2 e^- -> Fe").
]

#question(réponse: [ⓑ])[
    En #rond(2), nous devons placer une flèche indiquant le sens de la réaction se produisant. Laquelle choisir ?
    #choix[$-->$][$<--$]
][
    Réponse ⓑ : l'ion #ce("Fe^2+") est réduit en #ce("Fe").
]
