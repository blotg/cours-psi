#import "@local/prepa:0.1.1": *
#import "schémas.typ": chronogramme, stockage-inductif

// Le cahier écrit « hacheur à couplage inductif » ; le cours et le TD, « à
// stockage inductif ».
#show: entrainement.with(
    numéro: "22.6",
    titre: "Hacheur à stockage inductif",
    durée: 2,
)

// α = 0,2 : la moyenne est nulle si αE = (1 − α)E′, donc si E = 4 E′.
#let graphe(E, E2) = box(baseline: 50%, chronogramme(
    $u_L (t)$, (((0, E), (0.7, E), (0.7, -E2), (3.5, -E2), (3.5, E), (4.1, E)),),
    fin: 4.6, y: (-1.5, 2), graduations: ((E, $E$), (-E2, $-E'$)),
    x: ((0.7, $alpha T$), (3.5, $T$)), bas: -E2,
))

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On s'intéresse au circuit ci-contre. L'interrupteur $K_1$ (respectivement $K_2$) est fermé (respectivement ouvert) entre $0$ et $alpha T$ et ouvert (respectivement fermé) entre $alpha T$ et $T$. Les tensions $E$ et $E'$ sont positives.
    ],
    stockage-inductif(),
)

#question(réponse: [ⓒ])[
    Sachant que la tension moyenne aux bornes de la bobine est nulle, déterminer parmi les propositions suivantes le graphe correspondant à $u_L$.
    #choix(graphe(0.3, 1.2), graphe(0.75, 0.75), graphe(1.2, 0.3))
][
    Réponse ⓒ. C'est la seule courbe dont la valeur moyenne est nulle : l'aire comptée positivement y est égale à l'aire comptée négativement.
]

#question(réponse: [$E' = alpha/(1 - alpha) E$])[
    Exprimer $E'$ en fonction de $E$ et $alpha$.
][
    $mean(u_L (t)) = (alpha T E - (T - alpha T) E')/T = alpha E - (1 - alpha) E' = 0$, donc $E' = alpha/(1 - alpha) E$.
]
