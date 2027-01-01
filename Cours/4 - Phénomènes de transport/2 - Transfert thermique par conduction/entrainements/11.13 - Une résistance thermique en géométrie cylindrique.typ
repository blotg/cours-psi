#import "@local/prepa:0.1.1": *
#import "schémas.typ": _hachures

#show: entrainement.with(
    numéro: "11.13",
    titre: "Une résistance thermique en géométrie cylindrique",
    durée: 3,
    sans-calculatrice: true,
)

#let coupe = canvas(length: 0.8cm, {
    import cetz.draw: *
    // Les rayons sont à l'échelle : 1 cm, 5 cm et 7 cm.
    let u = 0.27
    let (l, r1, r2, r3) = (4, u, 5 * u, 7 * u)
    for s in (1, -1) {
        rect((0, s * r1), (l, s * r2), fill: luma(96%), stroke: 0.6pt)
        _hachures((0, r1), (l, r2), pas: 0.22, sens: s)
        rect((0, s * r2), (l, s * r3), fill: luma(98%), stroke: 0.6pt + luma(55%))
        for (j, y) in (0.25, 0.5, 0.75).enumerate() {
            for i in range(13) {
                let x = 0.15 + 0.3 * i + if calc.odd(j) { 0.15 } else { 0 }
                if x < l { circle((x, s * (r2 + y * (r3 - r2))), radius: 0.015, fill: luma(50%), stroke: none) }
            }
        }
        line((-0.4, s * r1), (l + 0.4, s * r1), stroke: 0.9pt)
        content((l / 2, s * (r3 + 0.25)), text(9pt, $T = #quan[20 °C]$))
    }
    line((-0.4, 0), (l + 0.4, 0), stroke: (dash: "dashed", thickness: 0.6pt))
    content((l / 2, 0), box(fill: white, inset: (x: 3pt, y: 1pt), text(9pt, $T = #quan[100 °C]$)))
    let nom(y, lettre) = content((l - 0.45, y), box(fill: white, radius: 50%, lettre))
    nom((r1 + r2) / 2, [ⓐ])
    nom((r2 + r3) / 2, [ⓑ])
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un mince tuyau métallique d'une longueur $L$ et de rayon #quan[1 cm] transporte de la vapeur à #quan[100 °C]. Celui-ci est couvert par deux couches d'isolants :
        - une couche ⓐ intérieure d'une épaisseur de #quan[4 cm] et de conductivité thermique #quan[0.1 W/m/K] ;
        - une couche ⓑ extérieure d'une épaisseur de #quan[2 cm] et de conductivité thermique #quan[0.3 W/m/K].
        La température extérieure est de #quan[20 °C]. La résistance thermique dans le cas d'un flux radial est de la forme $R_"th" = 1/(2 pi lambda L) ln(r_2 slash r_1)$.
    ],
    coupe,
)

// Une température repérée par rapport à la masse, comme une tension.
#let température(nom, x, valeur) = {
    import cetz.draw: *
    zap.frame(nom, (x, -1.15))
    line((x, -1.1), (x, -0.12), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((x, -0.65), anchor: "west", padding: 0.12, valeur)
}
#let montage-a = circuit(length: 0.8cm, {
    import zap: *
    import cetz.draw: content
    resistor("Ra", (0, 0), (2, 0), label: (content: $R_"a"$, distance: 4pt), scale: 0.7)
    resistor("Rb", (2, 0), (4, 0), label: (content: $R_"b"$, distance: 4pt), scale: 0.7)
    for (x, nom) in ((0, [I]), (2, [M]), (4, [E])) { content((x, 0.3), nom) }
    température("G1", 0, quan[100 °C])
    température("G2", 4, quan[20 °C])
})
#let montage-b = circuit(length: 0.8cm, {
    import zap: *
    import cetz.draw: content
    wire((0, 0), (1.7, 0))
    wire((1.7, -0.45), (1.7, 0.45))
    resistor("Rb", (1.7, 0.45), (3.4, 0.45), label: (content: $R_"b"$, distance: 4pt), scale: 0.7)
    resistor("Ra", (1.7, -0.45), (3.4, -0.45), label: (content: $R_"a"$, anchor: "south", distance: 4pt), scale: 0.7)
    wire((3.4, -0.45), (3.4, 0.45))
    wire((3.4, 0), (4.4, 0))
    for (x, nom) in ((0, [I]), (4.4, [E])) { content((x, 0.3), nom) }
    température("G1", 0, quan[100 °C])
    température("G2", 4.4, quan[20 °C])
})

#question(réponse: [ⓐ])[
    Parmi les deux montages électriques ci-dessous, lequel correspond au système étudié ?
    #align(center, grid(
        columns: 2,
        column-gutter: 5em,
        row-gutter: 0.4em,
        align: center + bottom,
        montage-a, montage-b,
        [Montage ⓐ], [Montage ⓑ],
    ))
][
    Réponse ⓐ. Le même flux thermique radial traverse les deux couches l'une après l'autre : elles sont en série.
]

#let ratio = 3 / (1.21 - 1)
// Cahier : « 30,2 °C » figure deux fois, en b et en c.
#question(réponse: [ⓐ])[
    Quelle est la température à l'interface entre les deux isolants ? On prendra $ln(7)/ln(5) approx #num("1.21")$.
    #choix[#quan[25.2 °C]][#quan[30.2 °C]][#quan[35.2 °C]][#quan[40.2 °C]]
][
    Réponse ⓐ. Les rayons des interfaces sont #quan[1 cm], #quan[5 cm] et #quan[7 cm], donc
    $ R_"a" = 1/(2 pi lambda_"a" L) ln(5/1) quad "et" quad R_"b" = 1/(2 pi lambda_"b" L) ln(7/5) = 1/(2 pi lambda_"b" L) (ln(7) - ln(5)) $
    Leur rapport vaut
    $ R_"a"/R_"b" = lambda_"b"/lambda_"a" times ln(5)/(ln(7) - ln(5)) = 3 times 1/(ln(7)/ln(5) - 1) = 3/#num("0.21") approx #num(calc.round(ratio)) $
    Les résistances sont en série : on applique la formule du pont diviseur de tension, l'écart total valant $#quan[100 °C] - #quan[20 °C] = #quan[80 °C]$.
    $ theta_"M" = #quan[20 °C] + R_"b"/(R_"a" + R_"b") times #quan[80 °C] = #quan[20 °C] + #quan[80 °C]/(1 + R_"a"/R_"b") = #qty(calc.round(20 + 80 / (1 + ratio), digits: 1), "°C") $
]
