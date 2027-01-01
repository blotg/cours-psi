#import "@local/prepa:0.1.1": *
#import "schémas.typ": allure

#show: entrainement.with(
    numéro: "2.12",
    titre: "Tracé d'une composante du champ",
    durée: 1,
    lettres: false,
)

// Les quatre courbes passent par (R, Emax) ; la bonne est calculée avec les
// expressions de l'énoncé.
#let graphe(intérieur, extérieur, nom) = {
    let (R, fin) = (0.95, 2.45)
    let points = range(0, 21).map(i => i / 20 * R).map(r => (r, 1.2 * intérieur(r / R)))
    points += range(1, 31).map(i => R + i / 30 * (fin - R)).map(r => (r, 1.2 * extérieur(r / R)))
    allure(points, nom, y: (0, 1.35), repères: ((R, $R$, (0, -0.22)),))
}
#let fin = 2.45 / 0.95
#let droite(x) = 1 - 0.9 * (x - 1) / (fin - 1)

// Cahier : E_r(r > R) = 3 ρ₀ R³ / (ε₀ r²), qui n'est pas continu en R.
La composante radiale du champ électrique créé au point M par une boule de centre O, de rayon $R$, dotée d'une densité volumique de charge $rho_0$ uniforme, est donnée en fonction de la distance $r = "OM"$ par
$ E_r (r < R) = (rho_0 r)/(3 epsilon_0) quad "et" quad E_r (r > R) = (rho_0 R^3)/(3 epsilon_0 r^2) $

#question(réponse: [ⓒ])[
    Laquelle de ces courbes décrit l'évolution de $E_r$ en fonction de $r$ ?
    #align(center, grid(
        columns: 4,
        column-gutter: 1.2em,
        graphe(x => x * x, droite)[ⓐ],
        graphe(x => x, x => 1 - 0.9 * calc.pow((x - 1) / (fin - 1), 2) * 0.6 - 0.36 * (x - 1) / (fin - 1))[ⓑ],
        graphe(x => x, x => 1 / (x * x))[ⓒ],
        graphe(x => 2 * x - x * x, droite)[ⓓ],
    ))
][
    Réponse ⓒ. $E_r$ est proportionnel à $r$ dans la boule, puis décroit en $1 slash r^2$ : la courbe se rapproche de l'axe de moins en moins vite. Les deux expressions prennent la même valeur en $r = R$ : $E_r (R) = (rho_0 R)/(3 epsilon_0)$.
]
