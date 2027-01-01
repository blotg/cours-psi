#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.3",
    titre: "Feuille d'aluminium chargée",
    durée: 1,
)

#let (N, e, L, l) = (1000, 1.60e-19, 0.297, 0.210)

#let feuille = canvas(length: 0.8cm, {
    import cetz.draw: *
    line((0, 0), (2.97, 0), (3.75, 0.8), (0.78, 0.8), close: true, fill: rgb("#b3b3ff"), stroke: 0.6pt)
    content((1.48, -0.05), anchor: "north", padding: 0.08, $L = #quan[29.7 cm]$)
    content((3.42, 0.35), anchor: "west", padding: 0.12, $ell = #quan[21.0 cm]$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Soit une feuille d'aluminium de format A4 à laquelle #num("1000") électrons ont été arrachés. La feuille porte alors la charge électrique $Q$.

        #question(réponse: [$Q = +#num("1000") e$])[
            Exprimer la charge $Q$ en fonction de la charge électrique élémentaire $e$.
        ][
            Chaque électron arraché emporte la charge $-e$, donc la feuille se charge positivement : #box[$Q = +#num("1000") e$.]
        ]
    ],
    feuille,
)

#question(réponse: [$S = L ell$])[
    Exprimer la surface $S$ de la feuille en fonction des longueurs $L$ et $ell$.
][
    La feuille est un rectangle : $S = L ell$.
]

#question(réponse: [$sigma = #qty(N * e / (L * l), "C/m^2", chiffres: 3)$])[
    En déduire la valeur de la charge surfacique moyenne $sigma = Q slash S$ portée par la feuille.
][
    $ sigma = (#num("1000") e)/(L ell) = (#num("1000") times #quan[1.60e-19 C])/(#quan[0.297 m] times #quan[0.210 m]) = #qty(N * e / (L * l), "C/m^2", chiffres: 3) $
]
