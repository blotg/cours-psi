#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "6.2",
    titre: "Moment magnétique d'un électron",
    durée: 1,
)

// L'orbite, parcourue dans le sens direct autour de ez : de gauche à droite devant.
#let orbite = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (2.1, 1.05)
    let P(t) = (a * calc.cos(t), b * calc.sin(t))
    // Hachures : les droites y = x + c, coupées par l'ellipse.
    for c in range(-5, 6).map(i => i * 0.42) {
        let (A, B, C) = (1 / (a * a) + 1 / (b * b), 2 * c / (b * b), c * c / (b * b) - 1)
        let Δ = B * B - 4 * A * C
        if Δ > 0 {
            let (x1, x2) = ((-B - calc.sqrt(Δ)) / (2 * A), (-B + calc.sqrt(Δ)) / (2 * A))
            line((x1, x1 + c), (x2, x2 + c), stroke: 0.4pt + luma(60%))
        }
    }
    arc(P(180deg), start: 180deg, stop: 360deg, radius: (a, b), stroke: 1.3pt)
    arc(P(0deg), start: 0deg, stop: 180deg, radius: (a, b), stroke: (dash: "dashed", thickness: 1.3pt))
    let flèche = (stroke: none, mark: (end: ">", fill: black, scale: 0.9))
    line((-0.3, -b), (0.1, -b), ..flèche)
    line((0.4, b), (0, b), ..flèche)
    let axe = (mark: (end: ">", fill: black, scale: 0.7), stroke: 0.8pt)
    line((0, 0), (0, 1.6), ..axe)
    content((0, 1.6), anchor: "south", padding: 0.05, $ez$)
    circle((0, 0), radius: 0.06, fill: black)
    line((0, 0), P(45deg), mark: (symbol: ">", fill: black, scale: 0.6), stroke: 0.6pt)
    content((0.95, 0.12), box(fill: white, inset: 1pt, $R$))
    circle(P(-45deg), radius: 0.08, fill: black)
    content(P(-45deg), anchor: "north-west", padding: 0.05, $-e$)
    content((0, -b), anchor: "north", padding: 0.12, $(cal(C))$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Considérons un électron de charge $q = -e$ gravitant autour du noyau à la vitesse angulaire $va(omega) = omega ez$. Le rayon de son orbite circulaire est $R$.

        Pour une boucle orientée $(cal(C))$, de surface $S$, parcourue par un courant $I$, on rappelle le moment magnétique associé $va(cal(M)) = I S va(n)$ où $va(n)$ est le vecteur unitaire normal à la surface, orienté en cohérence avec l'orientation de $(cal(C))$.

        #question(réponse: [$I = -(e omega)/(2 pi)$])[
            Exprimer l'intensité $I$ de cette boucle de courant créée par le mouvement de l'électron en fonction des grandeurs $e$ et $omega$.
        ][
            La charge $-e$ passe une fois par période $T = (2 pi)/omega$, donc $I = (-e)/T = -(e omega)/(2 pi)$.
        ]

        #question(réponse: [$va(cal(M)) = -(e omega)/2 R^2 ez$])[
            En déduire le moment magnétique $va(cal(M))$ associé à cette boucle de courant en fonction des grandeurs $e$, $omega$, $R$ et du vecteur unitaire $ez$.
        ][
            La surface de la boucle vaut $S = pi R^2$ et sa normale est $va(n) = ez$, donc $va(cal(M)) = -(e omega)/2 R^2 ez$.
        ]
    ],
    orbite,
)
