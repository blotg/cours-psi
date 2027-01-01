#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "30.5",
    titre: "Passivation",
    durée: 1,
)

#let processus = canvas(length: 1cm, {
    import cetz.draw: *
    let (large, h) = (5.6, 1.7)
    rect((0, -1), (large, 0), fill: luma(80%), stroke: 0.6pt)
    rect((0, 0), (large, h), fill: rgb("#e4e8ff"), stroke: 0.6pt)
    let flèche = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.7pt)
    // O₂ se réduit à la surface.
    content((0.5, 0.65), ce("O2"))
    bezier((0.55, 0.38), (2.0, 0.85), (0.9, -0.25), (2.05, -0.1), ..flèche)
    content((2.0, 1.1), ce("HO^-"))
    // Les électrons traversent le métal, du zinc oxydé vers le dioxygène.
    bezier((3.7, -0.4), (1.7, -0.12), (3.1, -0.6), (2.3, -0.55), ..flèche)
    content((2.7, -0.72), ce("e^-"))
    // Zn passe en solution.
    content((4.65, -0.3), ce("Zn"))
    bezier((4.35, -0.3), (3.95, 0.5), (3.7, -0.3), (3.6, 0.2), ..flèche)
    content((4.4, 0.7), ce("Zn^2+"))
    content((large - 0.1, h - 0.1), anchor: "north-east", text(8pt)[eau aérée])
    content((large - 0.1, -0.9), anchor: "south-east", text(8pt)[zinc])
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère un morceau de zinc en présence d'eau aérée. Le processus électrochimique qui a lieu est schématisé ci-contre. Les deux couples rédox intervenant dans la réaction d'oxydoréduction sont #cpl("O2", "HO^-") et #cpl("Zn^2+", "Zn").

        #question(réponse: [Le zinc #ce("Zn")])[Quelle espèce se corrode ?][Le zinc #ce("Zn"), qui s'oxyde sous l'action du dioxygène.]

        #question(réponse: [Le dioxygène #ce("O2")])[Quelle espèce se réduit ?][Le dioxygène #ce("O2"), qui se réduit en #ce("HO^-").]
    ],
    processus,
)

#question(réponse: [#ce("2 Zn + O2 + 2 H2O = 2 Zn^2+ + 4 HO^-")])[
    Écrire la réaction d'oxydoréduction se produisant. On choisira comme nombres stœchiométriques les plus petits entiers possibles.
][
    On combine #ce("O2 + 2 H2O + 4 e^- = 4 HO^-") et deux fois #ce("Zn = Zn^2+ + 2 e^-") : #ce("2 Zn + O2 + 2 H2O = 2 Zn^2+ + 4 HO^-").
]

#question(réponse: [ⓐ])[
    Au cours de la réaction d'oxydoréduction, comment varie le pH ?
    #choix[Le pH augmente.][Le pH reste constant.][Le pH diminue.]
][
    Réponse ⓐ, car la réaction produit des ions #ce("HO^-").
]

// Cahier : « cet oxyde de zinc » dans l'énoncé et les propositions, alors que
// Zn(OH)₂ est un hydroxyde.
#question(réponse: [ⓐ])[
    En présence de #ce("HO^-"), les ions #ce("Zn^2+") précipitent sous forme de #ce("Zn(OH)2"). Cet hydroxyde de zinc forme à la surface du zinc une couche imperméable. Quelle phrase est juste ?
    #choix(colonnes: 1)[Le zinc se passive progressivement.][Le zinc s'oxyde toujours même s'il est entièrement recouvert d'hydroxyde de zinc.][La couche d'hydroxyde va se dissoudre progressivement car le milieu devient acide.][Le zinc cesse de s'oxyder mais le dioxygène se réduit toujours.]
][
    Réponse ⓐ. La couche solide isole le métal de l'eau et du dioxygène : l'oxydation s'arrête. La réduction du dioxygène s'arrête aussi, puisqu'elle consomme les électrons libérés par le zinc. Enfin, le milieu devient basique, et non acide.
]
