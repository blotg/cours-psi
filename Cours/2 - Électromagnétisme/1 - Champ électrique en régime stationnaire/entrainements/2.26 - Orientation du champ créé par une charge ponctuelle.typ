#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.26",
    titre: "Orientation du champ créé par une charge ponctuelle",
    durée: 1,
)

// Cahier : −8 V, −2 V et −0,5 V, pour des rayons doublés d'un cercle au suivant.
// Le potentiel d'une charge ponctuelle varie en 1/r : il est divisé par 2, non par 4.
#let équipotentielles = canvas(length: 0.8cm, {
    import cetz.draw: *
    let rouge = rgb("#ff5555")
    let polaire(r, θ) = (r * calc.cos(θ), r * calc.sin(θ))
    for (r, V, θ) in ((0.55, quan[-8 V], -90deg), (1.1, quan[-4 V], -118deg), (2.2, quan[-2 V], -130deg)) {
        circle((0, 0), radius: r, stroke: (paint: rouge, dash: "dashed", thickness: 0.9pt))
        content(polaire(r, θ), box(fill: white, inset: 1pt, text(0.9em, rouge, V)))
    }
    circle((0, 0), radius: 0.06, fill: black)
    // La base locale, en un point repéré par l'angle de 30°.
    let O = polaire(1.4, 30deg)
    let flèche = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.6pt)
    line(O, (rel: polaire(0.6, 30deg), to: O), ..flèche)
    line(O, (rel: polaire(0.6, 120deg), to: O), ..flèche)
    content((rel: polaire(0.6, 30deg), to: O), anchor: "south", padding: 0.08, box(fill: white, inset: 0.5pt, $er$))
    content((rel: polaire(0.6, 120deg), to: O), anchor: "south", padding: 0.05, $etheta$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Sur le schéma ci-contre, on trouve trois surfaces équipotentielles générées par une charge ponctuelle placée au centre.

        #question(réponse: [ⓓ])[
            Donner l'orientation du vecteur $grad V$.
            #choix[$etheta$][$-er$][$-etheta$][$er$]
        ][
            Réponse ⓓ. Le gradient est dirigé dans le sens des potentiels croissants, orthogonalement aux équipotentielles. Ici, le potentiel croît de #quan[-8 V] à #quan[-2 V] quand on s'éloigne de la charge.
        ]

        #question(réponse: [ⓑ])[
            Donner l'orientation du vecteur champ électrique $va(E)$.
            #choix[$etheta$][$-er$][$-etheta$][$er$]
        ][
            Réponse ⓑ. Comme $va(E) = -grad V$, le champ est de sens opposé à celui du gradient : il pointe vers la charge, qui est donc négative.
        ]
    ],
    équipotentielles,
)
