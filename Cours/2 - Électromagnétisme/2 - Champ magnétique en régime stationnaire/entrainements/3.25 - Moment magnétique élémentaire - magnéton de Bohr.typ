#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.25",
    titre: "Moment magnétique élémentaire : magnéton de Bohr",
    durée: 3,
)

// L'électron et le courant I tournent dans le sens direct autour de (Oz) : de
// gauche à droite à l'avant.
#let orbite = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (1.7, 0.75)
    let P(t) = (a * calc.cos(t), b * calc.sin(t))
    arc(P(0deg), start: 0deg, stop: 180deg, radius: (a, b), stroke: (paint: blue, dash: "dashed", thickness: 0.7pt))
    arc(P(180deg), start: 180deg, stop: 360deg, radius: (a, b), stroke: 1.3pt + blue)
    line((0, -1.2), (0, 1.4), ..trait-fléché())
    content((0, 1.4), anchor: "south", padding: 0.08, $z$)
    circle((0, 0), radius: 0.09, fill: black)
    content((-0.05, 0.05), anchor: "south-east", padding: 0.08)[O]
    pointe(P(218deg), P(226deg), couleur: blue)
    content(P(222deg), anchor: "north-east", padding: 0.08, text(blue, $I$))
    let e = P(-45deg)
    line((0, 0), e, stroke: (dash: "dotted", thickness: 0.8pt))
    line(e, (rel: (30deg, 1.7), to: e), ..trait-fléché(couleur: blue, épaisseur: 1pt, échelle: 0.7))
    content((rel: (30deg, 1.7), to: e), anchor: "south", padding: 0.08, text(blue, $va(v)$))
    line(e, (rel: (30deg, 1), to: e), ..trait-fléché(épaisseur: 1.1pt, échelle: 0.7))
    content((rel: (30deg, 1), to: e), anchor: "north-west", padding: 0.04, etheta)
    circle(e, radius: 0.1, fill: blue, stroke: none)
    content(e, anchor: "north", padding: 0.14, text(blue, $upright("e")^-$))
})

#let (e, me, h) = (1.602e-19, 9.11e-31, 6.63e-34)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Dans le cadre du modèle classique de Bohr, l'électron (charge $-e$, masse $m_e$) de l'atome d'hydrogène décrit un cercle (rayon $r$, période de révolution $T$) centré sur le noyau atomique (origine O du repère). L'orbite est supposée dans le plan $z = 0$. Le vecteur vitesse $va(v)$ indique le sens de rotation de l'électron.

        On donne $e = #quan[1.602e-19 C]$, $m_e = #quan[9.11e-31 kg]$ et la constante de Planck $h = #quan[6.63e-34 J s]$.

        #question(réponse: [ⓓ])[
            En considérant que l'électron définit une boucle de courant circulaire (une spire), comment s'exprime l'intensité $I$ correspondante (voir schéma pour l'orientation) ?
            #choix[$I = e T$][$I = e slash T$][$I = -e T$][$I = -e slash T$]
        ][
            Réponse ⓓ. En un point de l'orbite, la charge $-e$ passe une fois par période $T$, dans le sens positif choisi pour $I$.
        ]
    ],
    orbite,
)

#question(réponse: [$va(m) = -e/T pi r^2 ez$])[
    De loin, le système est équivalent à un dipôle magnétique de moment magnétique $va(m) = I va(S)$, avec $va(S)$ le vecteur surface de la spire. Donner l'expression de $va(m)$ en fonction de $e$, $T$, $r$ et $ez$.
][
    La spire a pour aire $pi r^2$. D'après la règle de la main droite et l'orientation choisie pour $I$, sa normale est $ez$ : $va(S) = pi r^2 ez$. Donc $va(m) = -e/T pi r^2 ez$.
]

#question(réponse: [$gamma = -e/(2 m_e)$])[
    Le moment cinétique de l'électron par rapport au noyau (point O) est $va(sigma) = (2 m_e)/T va(S)$. Montrer alors que $va(m) = gamma va(sigma)$, avec $gamma$ le rapport gyromagnétique de l'électron à exprimer en fonction de $e$ et $m_e$.
][
    $va(S) = T/(2 m_e) va(sigma)$, donc $va(m) = -e/T va(S) = -e/(2 m_e) va(sigma)$. On identifie $gamma = -e/(2 m_e)$.
]

#question(réponse: [ⓑ])[
    La quantification du moment cinétique $norm(va(sigma)) = n planck$, avec $n in NN^*$ et $planck = h/(2 pi)$, conduit à définir un moment magnétique élémentaire $mu_B$ (magnéton de Bohr). Indiquer alors la ou les propositions correctes.
    #choix[$mu_B = planck gamma$][$mu_B = (e planck)/(2 m_e)$][$mu_B = #quan[9.28e-24 N m]$]
][
    Réponse ⓑ. $norm(va(m)) = abs(gamma) norm(va(sigma)) = n (e planck)/(2 m_e)$, donc $mu_B = (e planck)/(2 m_e)$. ⓐ est incorrecte, car $gamma < 0$ : $mu_B = -planck gamma$. Pour ⓒ, on calcule
    $ mu_B = (e h)/(4 pi m_e) = (#quan[1.602e-19 C] times #quan[6.63e-34 J s])/(4 pi times #quan[9.11e-31 kg]) = #qty(e * h / (4 * calc.pi * me), "A m^2", chiffres: 3) $
    La valeur est bonne, mais l'unité #unit("N m") est celle d'une énergie, pas d'un moment magnétique.
]
