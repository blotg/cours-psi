#import "@local/prepa:0.1.1": *
#import "schémas.typ": branche, cpl, graphe-iE, repérage, rond

#show: entrainement.with(
    numéro: "29.9",
    titre: "Détermination graphique d'un couple",
    durée: 1,
)

// Cahier : la courbe ① part presque de E = 0, alors que E°(Cl₂/Cl⁻) = 1,36 V. Les
// courbes sont placées ici à des potentiels plausibles, 0,5 V par carreau.
#let courbe = graphe-iE(
    E: (-0.5, 3),
    i: (-1, 5),
    échelle: (1.5, 0.45),
    pas: (0.5, 1),
    noms: ([$E$ (V)], [$i$ (A)]),
    courbes: (
        (branches: (branche(1.4, (1.7, 4.5), exposant: 2.5, palier: 4.5),), de: 1.4, à: 2.25),
        (branches: (branche(2.0, (2.5, 5),),), de: 2.0, à: 2.6),
    ),
    dessin: P => {
        repérage(P(1.36, 2.6), 1)
        repérage(P(2.18, 2.6), 2)
    },
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Le graphe ci-contre présente les courbes anodiques des couples #cpl("O2", "H2O") et #cpl("Cl2", "Cl^-"). Le solvant est l'eau.

        #question(réponse: [#ce("2 Cl^- -> Cl2 + 2 e^-")])[Quelle est la réaction associée à la courbe #rond(1) ?][
            Le courant est positif : c'est une oxydation. Il y a un palier de diffusion, donc ce ne peut pas être l'oxydation du solvant. C'est #ce("2 Cl^- -> Cl2 + 2 e^-").
        ]

        #question(réponse: [#ce("2 H2O -> O2 + 4 H+ + 4 e^-")])[Quelle est la réaction associée à la courbe #rond(2) ?][
            L'autre oxydation possible est celle de l'eau, le solvant. On n'observe d'ailleurs pas de palier de diffusion. C'est #ce("2 H2O -> O2 + 4 H+ + 4 e^-").
        ]
    ],
    courbe,
)
