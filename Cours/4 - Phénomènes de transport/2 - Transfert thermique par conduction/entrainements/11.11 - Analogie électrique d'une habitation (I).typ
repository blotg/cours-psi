#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "11.11",
    titre: "Analogie électrique d'une habitation (I)",
    durée: 1,
    lettres: false,
)

L'objectif de cet entrainement est d'approfondir l'analogie entre les phénomènes de conduction thermique et les phénomènes électriques en étudiant une habitation dans sa globalité. On constate que :
- le flux thermique $phi$ est l'analogue de l'intensité du courant électrique (flux de charge électrique) ;
- la température $theta$ est l'équivalent du potentiel électrique ;
- un matériau ayant une capacité thermique $C_"th"$ peut être modélisé par un condensateur électrique ;
- tout comme la résistance électrique traduit une relation de proportionnalité entre la différence de potentiel et le courant électrique, la résistance thermique traduit la relation de proportionnalité entre la différence de température et le flux thermique : $Delta theta = R_"th" phi$.

Une habitation est isolée de l'extérieur où règne une température $theta_"e" (t)$ par une enveloppe isolante de résistance thermique $R_"th"$. À l'intérieur de l'habitation, un système de chauffage apporte un flux thermique $phi_"i"$ permettant d'atteindre une température intérieure $theta_"i" (t)$. L'intérieur de la maison possède une capacité thermique $C_"th"$.

// Une flèche de tension, ou de courant quand elle est posée sur un fil.
#let flèche(x, y1, y2, nom, côté: "west") = {
    import cetz.draw: *
    line((x, y1), (x, y2), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((x, (y1 + y2) / 2), anchor: côté, padding: 0.12, nom)
}
#let maille = circuit.with(length: 0.8cm)

// La source de flux à gauche ne figure que dans les circuits a et c.
#let source-de-flux = {
    import zap: *
    isource("I", (0, 0), (0, 2.5), scale: 0.8)
    flèche(0, 1.8, 2.15, $phi_"i"$, côté: "east")
}
#let extérieur = {
    import zap: *
    vsource("E", (4, 0), (4, 2.5), scale: 0.8)
    flèche(4.6, 0.95, 1.55, $theta_"e"$)
}

#let circuit-a = maille({
    import zap: *
    import cetz.draw: content
    source-de-flux
    extérieur
    wire((0, 2.5), (1.4, 2.5))
    wire((1.4, 2), (1.4, 3))
    resistor("R", (1.4, 3), (3.5, 3), label: (content: $R_"th"$, distance: 4pt), scale: 0.7)
    capacitor("C", (1.4, 2), (3.5, 2), label: (content: $C_"th"$, anchor: "south", distance: 4pt), scale: 0.7)
    wire((3.5, 2), (3.5, 3))
    wire((3.5, 2.5), (4, 2.5))
    wire((0, 0), (4, 0))
    frame("G", (1.75, 0))
    content((1.4, 2.5), anchor: "south-east", padding: 0.1)[N]
    flèche(1.05, 0.25, 2.2, $theta_"i"$)
})

// Les circuits b et c ne diffèrent que par la source de gauche.
#let circuit-bc(gauche) = maille({
    import zap: *
    import cetz.draw: content
    gauche
    extérieur
    wire((0, 2.5), (1.8, 2.5))
    capacitor("C", (1.8, 0), (1.8, 2.5), label: (content: $C_"th"$, anchor: "south", distance: 4pt), scale: 0.7)
    resistor("R", (1.8, 2.5), (4, 2.5), label: (content: $R_"th"$, distance: 4pt), scale: 0.7)
    wire((0, 0), (4, 0))
    frame("G", (1.8, 0))
    content((1.8, 2.5), anchor: "south", padding: 0.12)[N]
})
#let circuit-b = circuit-bc({
    import zap: *
    vsource("V", (0, 0), (0, 2.5), scale: 0.8)
    flèche(-0.6, 0.95, 1.55, $theta_"i"$, côté: "east")
})
#let circuit-c = circuit-bc({
    source-de-flux
    flèche(1.2, 0.5, 2, $theta_"i"$, côté: "east")
})

#question(réponse: [ⓒ])[
    Parmi les circuits ci-dessous, lequel correspond à la situation étudiée ?
    #align(center, grid(
        columns: 3,
        column-gutter: 2.5em,
        row-gutter: 0.4em,
        align: center + bottom,
        circuit-a, circuit-b, circuit-c,
        [Circuit ⓐ], [Circuit ⓑ], [Circuit ⓒ],
    ))
][
    Réponse ⓒ. Le chauffage impose un flux thermique : c'est une source de courant, ce qui exclut le circuit ⓑ. L'extérieur impose sa température : c'est une source de tension. L'énergie stockée à l'intérieur ne dépend que de $theta_"i"$ : le condensateur se branche entre le nœud N, au potentiel $theta_"i"$, et la masse. Dans le circuit ⓐ, il serait à tort soumis à $theta_"i" - theta_"e"$.
]
