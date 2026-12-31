// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// Une tension : flèche bleue, la pointe au potentiel le plus haut.
#let tension(départ, arrivée, nom, côté: "west") = {
    import cetz.draw: *
    line(départ, arrivée, stroke: 0.6pt + blue, mark: (end: ">", fill: blue, scale: 0.8))
    content((départ, 50%, arrivée), anchor: côté, padding: 0.12, text(blue, nom))
}

// L'oscillateur de Wien : l'amplificateur non-inverseur dans le cadre de
// gauche, le filtre de Wien dans celui de droite. L'entrée + de l'ALI (en haut)
// est reliée à E, l'entrée − au pont diviseur R1, R2.
#let oscillateur-de-Wien = circuit(length: 0.73cm, {
    import zap: *
    import cetz.draw: circle, content, line, rect
    let masse = -4.6
    let (S, A, B, E) = ((1.7, 0), (7.4, 0), (9.2, 0), (10.4, 0))
    let N = (-1.7, -2.2)
    opamp("ALI", (0, 0), invert: true)
    // Le pont diviseur, relié à l'entrée −.
    resistor("R1", N, (N.at(0), masse), label: $R_1$)
    resistor("R2", N, (S.at(0), N.at(1)), label: (content: $R_2$, anchor: "south"))
    wire(N, (N.at(0), -0.45), "ALI.minus")
    wire("ALI.out", S)
    wire(S, (S.at(0), N.at(1)))
    frame("G1", (N.at(0), masse))
    // Le filtre de Wien : R et C en série, puis R et C en parallèle.
    wire(S, (3.1, 0))
    resistor("Rs", (3.1, 0), (5.1, 0), label: $R$)
    capacitor("Cs", (5.4, 0), A, label: $C$)
    wire((5.1, 0), (5.4, 0))
    line((5.15, 0), (5.6, 0), stroke: none, mark: (end: ">", fill: black, scale: 0.9))
    content((5.4, 0.35), $i_1$)
    wire(A, E)
    resistor("Rp", (A.at(0), -0.6), (A.at(0), masse), label: $R$)
    capacitor("Cp", (B.at(0), -0.6), (B.at(0), masse), label: $C$)
    for (P, nom) in ((A, $i_2$), (B, $i_3$)) {
        wire(P, (P.at(0), -0.7))
        line((P.at(0), -0.5), (P.at(0), -0.95), stroke: none, mark: (end: ">", fill: black, scale: 0.9))
        content((P.at(0) + 0.35, -0.8), nom)
    }
    frame("G2", (A.at(0), masse))
    frame("G3", (B.at(0), masse))
    // La boucle, de E à l'entrée +.
    wire(E, (E.at(0), 1.45), (N.at(0), 1.45), (N.at(0), 0.45), "ALI.plus")
    for (i, P) in (S, A, B, E, N).enumerate() { node("n" + str(i), P) }
    content(S, anchor: "south", padding: 0.15)[S]
    content(A, anchor: "south", padding: 0.15)[A]
    content(E, anchor: "west", padding: 0.12)[E]
    // Les tensions.
    tension((-2.25, -4.3), (-2.25, -2.5), $u_1$, côté: "east")
    tension((-1.1, -1.55), (1.2, -1.55), $u_2$, côté: "south")
    tension((2.1, masse - 0.28), (2.1, -0.15), $u_"s"$)
    tension((E.at(0), masse - 0.28), (E.at(0), -0.12), $u_"e"$)
    frame("Ms", (2.1, masse), stroke: blue)
    frame("Me", (E.at(0), masse), stroke: blue)
    let cadre = (stroke: (dash: "dashed", thickness: 0.5pt))
    rect((-3.15, -5.35), (2.8, 1.75), ..cadre)
    rect((2.95, -5.35), (11.05, 1.75), ..cadre)
})
