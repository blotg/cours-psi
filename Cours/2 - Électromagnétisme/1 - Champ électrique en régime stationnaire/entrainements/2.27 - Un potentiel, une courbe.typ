#import "@local/prepa:0.1.1": *
#import "schémas.typ": allure

#show: entrainement.with(
    numéro: "2.27",
    titre: "Un potentiel, une courbe",
    durée: 1,
)

// Les courbes sont calculées avec les expressions de l'énoncé.
#let graphe(f, nom) = allure(
    range(0, 41).map(i => 0.35 + 2.05 * i / 40).map(x => (1.15 * x, f(x))),
    nom,
    largeur: 3.1,
    y: (-0.45, 1.45),
    ordonnée: $V$,
    abscisse: [$r$ ou $x$],
)

Les expressions des potentiels électriques $V_"a"$, $V_"b"$ et $V_"c"$ données ci-après rendent compte de situations physiques volontairement non détaillées ici. Les fonctions $V_"a"$ et $V_"b"$ sont définies pour des valeurs de $r$ strictement positives. Enfin, $lambda$, $sigma$ et $rho$ sont des constantes positives.
$
    V_"a" (r) = -lambda/(2 pi epsilon_0) ln(r/r_0), quad
    V_"b" (r) = cases(rho/(6 epsilon_0) (3 R^2 - r^2) & "si" r <= R, rho/(3 epsilon_0) R^3/r & "si" r >= R) quad "et" quad
    V_"c" (x) = V_0 - sigma/epsilon_0 x
$

#align(center, grid(
    columns: 3,
    column-gutter: 1.8em,
    graphe(x => 1.4 * if x < 1 { (3 - x * x) / 3 } else { 2 / (3 * x) })[courbe 1],
    graphe(x => 1.45 - 0.75 * x)[courbe 2],
    graphe(x => -0.75 * calc.ln(x / 1.7))[courbe 3],
))

Attribuer à chaque potentiel électrique une courbe.

#set par(justify: false)
#grid(
    columns: (1fr, 1.35fr, 1fr),
    column-gutter: 1em,
    question(réponse: [Courbe 3])[$V_"a"$][
        Courbe 3. Le potentiel s'annule en $r = r_0$, est positif pour $r < r_0$ et négatif pour $r > r_0$. Il décroit de moins en moins vite.
    ],
    question(réponse: [Courbe 1])[$V_"b"$][
        Courbe 1. Pour $r <= R$, c'est une parabole tournée vers les valeurs négatives ; pour $r >= R$, une branche d'hyperbole, toujours positive. Les deux expressions prennent la même valeur en $r = R$ : la fonction est continue.
    ],
    question(réponse: [Courbe 2])[$V_"c"$][
        Courbe 2. Le potentiel est une fonction affine décroissante de $x$ : c'est la seule droite.
    ],
)
