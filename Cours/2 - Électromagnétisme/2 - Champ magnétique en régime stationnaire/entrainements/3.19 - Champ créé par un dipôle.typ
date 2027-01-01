#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.19",
    titre: "Champ créé par un dipôle",
    durée: 1,
    lettres: false,
)

// Les lignes de champ ont pour équation r = K sin²θ. Des valeurs de 1/K
// régulièrement espacées donnent le même flux entre deux lignes voisines.
#let carte = canvas(length: 0.5cm, {
    import cetz.draw: *
    let (x-max, y-min, y-max) = (6, -2.8, 5)
    let bleu = blue.lighten(35%)
    let dedans((x, y)) = calc.abs(x) <= x-max and y >= y-min and y <= y-max
    for K in (2, 2.5, 10 / 3, 5, 10) {
        let départ = calc.asin(calc.sqrt(1 / K))
        for s in (1, -1) {
            let P(θ) = {
                let r = K * calc.pow(calc.sin(θ), 2)
                (s * r * calc.sin(θ), r * calc.cos(θ))
            }
            // La ligne est coupée aux bords du dessin.
            let morceau = ()
            let n = 240
            for i in range(n + 1) {
                let p = P(départ + (180deg - 2 * départ) * i / n)
                if dedans(p) { morceau.push(p) }
                if (not dedans(p) or i == n) and morceau.len() > 1 {
                    line(..morceau, stroke: 0.6pt + bleu)
                    morceau = ()
                }
            }
            let θ = if K > 6 { 27deg } else if K > 4 { 36deg } else { 90deg }
            if K < 4 or K > 4 { pointe(P(θ - 1deg), P(θ + 3deg), couleur: bleu, échelle: 0.5) }
        }
    }
    // L'axe du dipôle est lui aussi une ligne de champ.
    line((0, 1), (0, y-max), stroke: 0.6pt + bleu)
    line((0, y-min), (0, -1), stroke: 0.6pt + bleu)
    pointe((0, 2.6), (0, 3), couleur: bleu, échelle: 0.5)
    pointe((0, -2.2), (0, -1.8), couleur: bleu, échelle: 0.5)
    circle((0, 0), radius: 1, stroke: (dash: "dashed", thickness: 0.6pt), fill: white)
    // Le point M et la base locale.
    let (r, θ) = (4.5, 41deg)
    let M = (90deg - θ, r)
    line((0, 0), M, stroke: (dash: "dashed", thickness: 1pt))
    content((90deg - θ, 2.5), anchor: "north-west", padding: 0.15, $r$)
    arc((0, 1.9), start: 90deg, stop: 90deg - θ, radius: 1.9, ..trait-fléché(échelle: 0.5))
    content((90deg - 0.55 * θ, 2.35), box(fill: white, inset: 1pt, $theta$))
    let base = trait-fléché(couleur: red, épaisseur: 1.1pt, échelle: 0.7)
    for (a, nom, ancre) in ((90deg - θ, er, "west"), (-θ, etheta, "west")) {
        line(M, (rel: (a, 1.3), to: M), ..base)
        content((rel: (a, 1.3), to: M), anchor: ancre, padding: 0.12, text(red, nom))
    }
    content(M, anchor: "south-east", padding: 0.12, box(fill: white, inset: 1pt)[M])
    line((0, -0.5), (0, 0.65), ..trait-fléché(couleur: red, épaisseur: 1.6pt, échelle: 0.8))
    content((0.08, -0.15), anchor: "west", padding: 0.08, text(9pt, red, $va(m)$))
    content((-0.05, 0), anchor: "east", padding: 0.1, text(9pt)[O])
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        La carte de champ d'un dipôle magnétique de centre O et de moment magnétique $va(m)$ est représentée ci-contre. Le champ magnétostatique est noté $va(B)$.

        #question(réponse: [ⓓ])[
            En s'aidant de la carte fournie et en étudiant la situation pour certains angles particuliers, identifier l'expression correcte de $va(B)$ en un point M quelconque loin du dipôle.
            #choix(colonnes: 1)[$va(B)("M") = (mu_0 m)/(4 pi r^3) (2 sin(theta) er - cos(theta) etheta)$][$va(B)("M") = (mu_0 m)/(4 pi r^3) (2 sin(theta) er + cos(theta) etheta)$][$va(B)("M") = (mu_0 m)/(4 pi r^3) (2 cos(theta) er - sin(theta) etheta)$][$va(B)("M") = (mu_0 m)/(4 pi r^3) (2 cos(theta) er + sin(theta) etheta)$]
        ][
            Réponse ⓓ.
            - Pour $theta = 0$, sur l'axe du dipôle, le champ est dirigé selon $er$ : il faut un cosinus devant $er$ et un sinus devant $etheta$, ce qui élimine ⓐ et ⓑ.
            - Pour $theta = pi/2$, les lignes de champ descendent : le champ est dirigé selon $-va(m)$, donc selon $+etheta$, ce qui élimine ⓒ.
        ]
    ],
    carte,
)
