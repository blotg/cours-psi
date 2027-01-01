#import "@local/prepa:0.1.1": *
#import "schémas.typ": allure

#show: entrainement.with(
    numéro: "2.25",
    titre: "Tracé d'une composante du champ – Bis repetita",
    durée: 2,
    lettres: false,
)

// Trois morceaux, en fonction de x = r/R₁, avec R₂ = 2 R₁. L'unité de champ est
// α R₁²/(3 ε₀) ; σ est choisi pour que le champ soit positif au-delà de R₂.
#let graphe(f1, f2, f3, nom) = {
    let échelle = 0.9
    let morceau(f, début, fin) = range(0, 21).map(i => début + (fin - début) * i / 20).map(x => (échelle * x, 0.95 * f(x)))
    allure(
        morceau(f1, 0, 1) + morceau(f2, 1, 2) + morceau(f3, 2, 2.75),
        nom,
        largeur: 2.65,
        y: (-1.1, 1.1),
        x-nom: 1.5 * échelle,
        repères: ((échelle, $R_1$, (0.24, 0.22)), (2 * échelle, $R_2$, (0.24, -0.24))),
    )
}
#let extérieur(x) = 1.6 / x

// Cahier : le signe du champ au-delà de R₂ n'est pas donné ; il dépend de α et σ.
#block(breakable: false)[
    Une distribution de charge à symétrie cylindrique, d'axe $(O z)$, de rayons caractéristiques $R_1$ et $R_2$, produit en un point de coordonnée radiale $r$ un champ électrique de composante radiale donnée par
    $
        cases(
            E_r (r < R_1) & = -(alpha r^2)/(3 epsilon_0),
            E_r (R_1 < r < R_2) & = -(alpha R_1^3)/(3 epsilon_0 r),
            E_r (r > R_2) & = 1/(epsilon_0 r) (-(alpha R_1^3)/3 + sigma R_2),
        )
    $
]
avec $alpha$ et $sigma$ deux constantes positives telles que $sigma R_2 > alpha R_1^3 slash 3$.

#question(réponse: [ⓐ])[
    Laquelle de ces courbes décrit l'évolution de $E_r$ en fonction de $r$ ?
    #align(center, grid(
        columns: 4,
        column-gutter: 1.1em,
        graphe(x => -x * x, x => -1 / x, extérieur)[ⓐ],
        graphe(x => -x * x, x => -1 + 0.65 * (x - 1), x => 0.8 - 0.5 * (x - 2))[ⓑ],
        graphe(x => -2 * x + x * x, x => -1 / x, extérieur)[ⓒ],
        graphe(x => -x * x, x => -0.4 / x, extérieur)[ⓓ],
    ))
][
    Réponse ⓐ.
    - Pour $r < R_1$, la courbe est une parabole de sommet $r = 0$ : sa tangente y est horizontale, ce qui exclut ⓒ.
    - En $r = R_1$, les deux premières expressions valent $-(alpha R_1^2)/(3 epsilon_0)$ : le champ est continu, ce qui exclut ⓓ.
    - Pour $R_1 < r < R_2$ et pour $r > R_2$, $E_r$ est proportionnel à $1 slash r$ : ce ne sont pas des segments de droite, ce qui exclut ⓑ.
    En $r = R_2$, le champ est discontinu : il augmente de $sigma slash epsilon_0$ à la traversée d'une surface chargée.
]
