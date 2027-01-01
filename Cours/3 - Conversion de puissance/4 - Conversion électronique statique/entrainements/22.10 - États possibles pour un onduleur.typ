#import "@local/prepa:0.1.1": *
#import "schémas.typ": pont

#show: entrainement.with(
    numéro: "22.10",
    titre: "États possibles pour un onduleur",
    durée: 2,
    lettres: false,
)

#let schéma = pont(5, longueur: 0.62cm, {
    zap.isource("I", (1.8, 0), (5, 0))
})

// Les 16 états, comptés en binaire (K₁ change le moins souvent) et répartis en
// deux tableaux. `corrigé: true` barre les états interdits.
#let états = range(16).map(n => (8, 4, 2, 1).map(poids => calc.rem(calc.quo(n, poids), 2) == 1))
#let permis((K1, K2, K3, K4)) = K1 != K4 and K2 != K3
#assert.eq(états.filter(permis).len(), 4)
#let tableau(états, corrigé) = table(
    columns: 4,
    align: center,
    stroke: (x, y) => (
        left: if x > 0 { 0.5pt },
        bottom: if y == 0 { 0.5pt },
    ),
    inset: (x, y) => (x: 0.6em, top: 0.22em, bottom: if y == 0 { 0.45em } else { 0.22em }),
    table.header($K_1$, $K_2$, $K_3$, $K_4$),
    ..états
        .map(état => état.map(fermé => {
            let mot = if fermé [Fermé] else [Ouvert]
            if corrigé and not permis(état) { strike(mot) } else { mot }
        }))
        .flatten(),
)
#let tableaux(corrigé: false) = grid(
    columns: 2,
    column-gutter: 1.5em,
    tableau(états.slice(0, 8), corrigé), tableau(états.slice(8), corrigé),
)

Les dipôles de type source de tension ne peuvent pas être placés en parallèle ni court-circuités. Les dipôles de type source de courant ne peuvent pas être placés en série ni placés en circuit ouvert.

On donne le schéma de l'onduleur et la liste des états pour les quatre interrupteurs :

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    align: center + horizon,
    schéma, tableaux(),
)

#question(réponse: [4 états])[
    Parmi les états listés, combien sont permis ?
][
    - $K_1$ et $K_4$ ne peuvent pas être ouverts en même temps, car la source de courant serait en circuit ouvert. De même pour $K_2$ et $K_3$.
    - $K_1$ et $K_4$ ne peuvent pas être fermés en même temps, car la source de tension serait court-circuitée. De même pour $K_2$ et $K_3$.
    Il reste *4 états* :
    #tableaux(corrigé: true)
]
