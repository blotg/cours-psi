#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.21",
    titre: "Moment de force magnétique",
    durée: 1,
)

#let vecteur(p, a, l, nom, couleur: black, ancre: "west") = {
    import cetz.draw: *
    line(p, (rel: (a, l), to: p), ..trait-fléché(couleur: couleur, épaisseur: 1.1pt, échelle: 0.7))
    content((rel: (a, l), to: p), anchor: ancre, padding: 0.08, text(couleur, nom))
}

// Une spire de moment magnétique m, à l'angle α de ex, dans un champ selon ex.
// Le diamètre selon t est dans le plan de la figure ; le bord le plus proche de
// l'observateur (trait épais) est décalé à l'opposé de m. Le courant va de t vers
// l'avant : c'est la règle de la main droite, puisque t ∧ ez = m.
#let spire(α, I-ancre: "east", B-ancre: "north") = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (1.05, 0.36)
    let P(ψ) = {
        let (u, v) = (a * calc.cos(ψ), b * calc.sin(ψ))
        (-u * calc.sin(α) - v * calc.cos(α), u * calc.cos(α) - v * calc.sin(α))
    }
    let demi(ψ) = range(31).map(i => P(ψ + 180deg * i / 30))
    line(..demi(180deg), stroke: 0.7pt)
    line(..demi(0deg), stroke: 1.6pt)
    pointe(P(48deg), P(60deg))
    content(P(56deg), anchor: I-ancre, padding: 0.12, $I$)
    circle((0, 0), radius: 0.07, fill: black)
    vecteur((0, 0), α, 1.7, $va(m)$)
    vecteur((0, 0), 0deg, 1.25, $va(B)$, couleur: blue, ancre: B-ancre)
})

// Un aimant droit de moment magnétique m, à l'angle α de ex, dans un champ selon ey.
#let aimant(α, m-ancre: "west") = canvas(length: 0.8cm, {
    import cetz.draw: *
    let P(u, v) = (u * calc.cos(α) - v * calc.sin(α), u * calc.sin(α) + v * calc.cos(α))
    let (L, e) = (0.6, 0.17)
    vecteur((0, 0), α, 1.75, $va(m)$, ancre: m-ancre)
    vecteur((0, 0), 90deg, 1.5, $va(B)$, couleur: blue, ancre: "south")
    for (s, couleur, nom) in ((-1, black, [S]), (1, red, [N])) {
        line(P(0, -e), P(s * L, -e), P(s * L, e), P(0, e), close: true, fill: couleur, stroke: none)
        content(P(s * L / 2, 0), text(8pt, white, weight: "bold", nom))
    }
})

#let base = canvas(length: 0.8cm, {
    import cetz.draw: *
    line((0, 0), (0.9, 0), ..trait-fléché())
    content((0.9, 0), anchor: "west", padding: 0.08, $ex$)
    line((0, 0), (0, 0.9), ..trait-fléché())
    content((0, 0.9), anchor: "south", padding: 0.08, $ey$)
    sortant((0, 0), rayon: 0.13, couleur: black, fond: white)
    content((-0.13, 0), anchor: "east", padding: 0.05, $ez$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    align: horizon,
    [
        On rappelle qu'un dipôle de moment magnétique $va(m)$, baignant dans un champ magnétostatique extérieur uniforme $va(B)$, subit des forces magnétiques de moment $va(Gamma) = va(m) and va(B)$.

        Pour chaque situation suivante (boucle de courant ou aimant droit), les vecteurs $va(m)$ et $va(B)$ sont dans le plan $(O x y)$. Indiquer la direction et le sens du moment $va(Gamma)$.
    ],
    base,
)

// Cahier : dans la deuxième boucle, la flèche du courant était à l'envers et
// contredisait le sens de m.
#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.4em,
    align: (x, y) => if y == 0 { center + horizon } else { left },
    spire(25deg), spire(-25deg, B-ancre: "south"), aimant(-60deg, m-ancre: "west"), aimant(60deg),
    question(réponse: [$va(Gamma)$ est selon $-ez$])[][$va(Gamma)$ est selon $-ez$ : on tourne de $va(m)$ vers $va(B)$ dans le sens horaire.],
    question(réponse: [$va(Gamma)$ est selon $+ez$])[][$va(Gamma)$ est selon $+ez$ : on tourne de $va(m)$ vers $va(B)$ dans le sens direct.],
    question(réponse: [$va(Gamma)$ est selon $+ez$])[][$va(Gamma)$ est selon $+ez$ : on tourne dans le sens direct.],
    question(réponse: [$va(Gamma)$ est selon $+ez$])[][$va(Gamma)$ est selon $+ez$ : on tourne dans le sens direct.],
)
