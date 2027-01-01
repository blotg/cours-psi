#import "@local/prepa:0.1.1": *
#import "schémas.typ": base

#show: entrainement.with(
    numéro: "2.18",
    titre: "Orientation du champ au sein d'un condensateur plan",
    durée: 1,
)

// Entre les armatures, V est une fonction affine de x.
#let condensateur = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (e, h) = (3.6, 2.7)
    let rouge = rgb("#ff5555")
    for (x, nom) in ((0, $V_1 = #quan[-6 V]$), (e, $V_2 = #quan[3 V]$)) {
        line((x, 0), (x, h), stroke: 1.8pt)
        content((x, 0), anchor: "north", padding: 0.12, nom)
    }
    for (V, nom) in ((-3, quan[-3 V]), (0, quan[0 V])) {
        let x = (V + 6) / 9 * e
        line((x, 0), (x, h), stroke: (paint: rouge, dash: "dashed", thickness: 0.9pt))
        content((x, 0.78 * h), box(fill: white, inset: 1.5pt, text(rouge, nom)))
    }
    base((e + 0.85, 1.2), longueur: 0.7)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Le schéma ci-contre représente un condensateur plan dont les armatures sont portées aux potentiels $V_1 = #quan[-6 V]$ et $V_2 = #quan[3 V]$. Deux surfaces équipotentielles sont représentées par des lignes en tirets.

        #question(réponse: [ⓐ])[
            Donner l'orientation du vecteur $grad V$.
            #choix[$ex$][$-ey$][$-ex$][$ez$]
        ][
            Réponse ⓐ. Le gradient est dirigé dans le sens des potentiels croissants, orthogonalement aux équipotentielles.
        ]

        #question(réponse: [ⓒ])[
            Donner l'orientation du vecteur champ électrique $va(E)$.
            #choix[$ex$][$-ey$][$-ex$][$ez$]
        ][
            Réponse ⓒ. Comme $va(E) = -grad V$, le champ est de sens opposé à celui du gradient.
        ]
    ],
    condensateur,
)
