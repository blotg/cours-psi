#import "@local/prepa:0.1.1": *
#import "schémas.typ": haute

#show: entrainement.with(
    numéro: "31.1",
    titre: "Durée de fonctionnement et capacité électrique d'une pile",
    durée: 2,
)

#let montage = canvas(length: 0.8cm, {
    import cetz.draw: *
    let trait = 0.7pt
    // La pile à gauche, borne + (grand trait) en haut ; la résistance à droite.
    line((0, 1.1), (0, 2), (2, 2), (2, 1.45), stroke: trait)
    line((0, 0.95), (0, 0), (2, 0), (2, 0.55), stroke: trait)
    line((-0.4, 1.1), (0.4, 1.1), stroke: trait)
    line((-0.2, 0.95), (0.2, 0.95), stroke: 1.4pt)
    rect((1.83, 0.55), (2.17, 1.45), stroke: trait)
    content((1.75, 1), anchor: "east", $R$)
    line((0, 1.4), (0, 1.8), stroke: none, mark: (end: "stealth", fill: black, scale: 0.8))
    content((-0.2, 1.6), anchor: "east", $i$)
    line((2.45, 0.4), (2.45, 1.6), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.7))
    content((2.55, 1), anchor: "west", $u$)
})

// 2·10³ s par carreau en abscisse, 0,1 V en ordonnée.
#let décharge = canvas(length: 1cm, {
    import cetz.draw: *
    let P(t, u) = (t * 0.125, u * 5.5)
    for t in range(2, 76, step: 2) {
        let gras = calc.rem(t, 10) == 0
        line(P(t, 0), P(t, 0.45), stroke: if gras { 0.8pt + luma(65%) } else { 0.4pt + luma(82%) })
        if gras and t < 70 { content((rel: (0, -0.12), to: P(t, 0)), anchor: "north", text(9pt)[#t]) }
    }
    for k in range(1, 5) {
        line(P(0, k / 10), P(75, k / 10), stroke: 0.8pt + luma(65%))
        if k < 4 { content((rel: (-0.12, 0), to: P(0, k / 10)), anchor: "east", text(9pt, num("0." + str(k) + "0"))) }
    }
    let axe = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line(P(0, 0), P(77, 0), ..axe)
    line(P(0, 0), P(0, 0.5), ..axe)
    content((rel: (0.05, 0), to: P(77, 0)), anchor: "west", text(9pt)[$t$ ($10^3$ #unit("s"))])
    content((rel: (0, 0.05), to: P(0, 0.5)), anchor: "south", text(9pt)[$u$ (V)])
    content((rel: (-0.12, -0.12), to: P(0, 0)), anchor: "north-east", text(9pt)[0])
    line((rel: (0, -0.38), to: P(70, 0)), P(70, 0.4), stroke: (paint: red, thickness: 1pt, dash: "dashed"))
    line(P(0, 0.4), P(70, 0.4), P(74, 0), stroke: 1.3pt + red)
    content((rel: (-0.12, 0), to: P(0, 0.4)), anchor: "east", text(9pt, red)[$U = #quan[0.40 V]$])
    content((rel: (0, -0.42), to: P(70, 0)), anchor: "north", text(9pt, red)[$Delta t = #quan[70e3 s]$])
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Lors de la décharge d'une pile à travers un conducteur ohmique de résistance $R = #quan[15 Ω]$, la tension $u$ aux bornes de la pile (et de la résistance) est mesurée _via_ un voltmètre.

        La tension maximale relevée pendant la décharge, l'intensité maximale du courant circulant à travers la résistance et la durée de fonctionnement (autonomie) de cette pile sont respectivement notées $U$, $I$ et $Delta t$.
    ],
    montage,
)
#align(center, décharge)

#question(réponse: [ⓑ et ⓓ])[
    Quelles sont les propositions correctes ?
    #choix[$I = R U$][#haute($display(I = U/R)$)][$I = #quan[6.5 mA]$][$I = #quan[27 mA]$]
][
    Réponses ⓑ et ⓓ. La loi d'Ohm donne $I = U/R = #num("0.40")/15 = #quan[27 mA]$.
]

#question(réponse: [ⓐ])[
    Par définition, la capacité électrique d'une pile est la charge électrique maximale $Q$ échangée entre les électrodes de la pile lors de sa décharge. D'une certaine façon, c'est une mesure de la quantité d'électricité que la pile peut stocker ou fournir. Comment s'exprime alors la capacité électrique d'une pile ?
    #choix[#haute($display((U Delta t)/R)$)][#haute($display((U^2 Delta t)/R)$)][#haute($display((U R)/(Delta t))$)][#haute($display((R Delta t)/U)$)]
][
    Réponse ⓐ. L'intensité est constante pendant la durée $Delta t$, donc $Q = I Delta t = (U Delta t)/R$.
]

#question(réponse: [$Q = #quan[0.52 A h]$])[
    Calculer en ampères-heures la capacité électrique de cette pile.
][
    $Q = (#num("0.40") times #num("70e3"))/15 = #qty(0.4 * 70e3 / 15, "C", chiffres: 2)$. Or $#quan[1 A h] = #quan[3600 C]$, donc $Q = #quan[0.52 A h]$.
]
