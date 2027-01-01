#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "30.4",
    titre: "Thermodynamique de la corrosion",
    durée: 2,
)

// Les pentes : −60 mV par unité de pH pour l'eau et pour Al₂O₃/Al, −80 mV pour
// AlO₂⁻/Al (4 H⁺ pour 3 électrons).
#let diagramme = canvas(length: 1cm, {
    import cetz.draw: *
    let P(pH, E) = (pH * 0.45, E * 0.85)
    let axe = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line(P(-0.4, 0), P(12.9, 0), ..axe)
    content(P(13, 0), anchor: "west", pH)
    line(P(0, -2.6), P(0, 2.1), ..axe)
    content(P(0, 2.2), anchor: "south", [$E$ (V)])
    let (a, b, fin) = (4.2, 9.2, 12.4)
    let (Ea, Eb) = (-1.78, -1.78 - 0.06 * (b - a))
    line(P(0, Ea), P(a, Ea), P(b, Eb), P(fin, Eb - 0.08 * (fin - b)), stroke: 1.2pt)
    for (x, E, nom) in ((a, Ea, "4.2"), (b, Eb, "9.2")) {
        line(P(x, E), P(x, 2), stroke: 1.2pt)
        content(P(x, 2.2), anchor: "south", text(9pt, num(nom)))
    }
    for E0 in (0, 1.23) {
        line(P(0, E0), P(fin, E0 - 0.06 * fin), stroke: (paint: red, thickness: 1pt, dash: "dashed"))
    }
    line((rel: (0, -0.07), to: P(7, 0)), (rel: (0, 0.07), to: P(7, 0)), stroke: 0.6pt)
    content((rel: (0, 0.1), to: P(7, 0)), anchor: "south", text(9pt)[7])
    content((rel: (-0.1, 0), to: P(0, Ea)), anchor: "east", text(9pt, num("-1.78")))
    content(P(2.1, 1.65), text(9pt, ce("Al^3+(aq)")))
    content(P(6.9, 1.65), text(9pt, ce("Al2O3(s)")))
    content(P(11.2, 1.65), text(9pt, ce("AlO2^-(aq)")))
    content(P(2.1, -2.2), text(9pt, ce("Al(s)")))
    let rouge(x, E, espèce) = content(P(x, E), anchor: "west", text(9pt, red, ce(espèce)))
    rouge(9.5, 1.02, "O2(g)")
    rouge(4.4, 0.45, "H2O")
    rouge(4.4, -0.65, "H2(g)")
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On représente ci-contre le diagramme potentiel-pH de corrosion de l'aluminium, en traits pleins, auquel est superposé celui de l'eau, en traits pointillés. _Certaines questions peuvent admettre plusieurs réponses._

        #question(réponse: [ⓑ])[
            L'aluminium est-il stable dans l'eau du point de vue thermodynamique ?
            #choix(colonnes: 2)[Oui, toujours][Non, jamais][Cela dépend de la teneur en dioxygène.][Cela dépend du pH.]
        ][
            Réponse ⓑ. #ce("Al") et #ce("H2O") n'ont aucun domaine commun, quel que soit le pH : #ce("Al") n'est jamais stable dans l'eau.
        ]
    ],
    diagramme,
)

#question(réponse: [ⓑ])[
    On dit qu'un métal se passive lorsque son oxydation forme un solide à sa surface. L'aluminium peut-il se passiver dans l'eau ?
    #choix[Oui, sous forme de #ce("Al^3+")][Oui, sous forme de #ce("Al2O3")][Oui, sous forme de #ce("AlO2^-")][Non]
][
    Réponse ⓑ. Seul l'oxyde solide #ce("Al2O3") peut protéger le métal. Les ions passent en solution : ils ne restent pas accrochés à la surface.
]

#question(réponse: [ⓒ])[
    On laisse une plaque d'aluminium dans une solution maintenue à $"pH" = 3$. Si l'on attend suffisamment longtemps, que va-t-il se passer ?
    #choix(colonnes: 1)[La plaque va rester stable sans modification.][L'épaisseur de la plaque va diminuer, mais elle ne disparaitra jamais complètement.][La plaque va totalement se dissoudre.][Un dépôt solide va se former à la surface de la plaque.]
][
    Réponse ⓒ. À ce pH, l'espèce stable est l'ion #ce("Al^3+") : l'aluminium passe en solution et la plaque se dissout progressivement.
]

#question(réponse: [ⓑ et ⓓ])[
    Même question, avec les mêmes propositions, pour l'eau du robinet. On rappelle que l'eau du robinet vérifie $"pH" approx #num("7.5")$ et contient du dioxygène dissous.
][
    Réponses ⓑ et ⓓ. À ce pH, l'espèce stable est le solide #ce("Al2O3"), qui reste accroché à la surface et protège la plaque : c'est la passivation. Une partie de l'aluminium est néanmoins consommée pour former l'oxyde.
]
