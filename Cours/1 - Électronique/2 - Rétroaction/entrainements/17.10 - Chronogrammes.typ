// Cahier : U = 2,0 V pour le chronogramme (1), et f = 10 MHz pour le (3). Mais à
// 2,0 V, l'écrêtage est si faible que le spectre du signal (1) est presque celui d'un
// triangle : f et g ne se distinguaient pas. Et à 10 MHz, l'amplitude de s tomberait à
// 0,25 V. Avec 5,0 V et 300 kHz, les trois chronogrammes sont à la même échelle, et
// chaque spectre est bien celui de son signal.
#import "@local/prepa:0.1.1": *
#import "schémas.typ": _pointe, chronogramme, montage, point, tension

#show: entrainement.with(
    numéro: "17.10",
    titre: "Chronogrammes",
    durée: 2,
    sans-calculatrice: true,
)

#let schéma = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -1.7
    resistor("R2", (-1.4, 1.4), (1.4, 1.4), label: $R_2$)
    wire((-1.4, 1.4), (-1.4, 0.45))
    wire((1.4, 1.4), (1.4, 0))
    resistor("R1", (-3.8, 0.45), (-1.4, 0.45), label: $R_1$)
    wire((-1.4, 0.45), (-0.9, 0.45))
    wire((-0.9, -0.45), (-1.4, -0.45), (-1.4, bas))
    frame("masse", (-1.4, bas))
    wire((0.9, 0), (2.1, 0))
    tension((-3.8, 0.45), bas, $e$)
    tension((2.1, 0), bas, $s$, côté: "est")
    point((-1.4, 0.45))
    point((1.4, 0))
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère le montage amplificateur inverseur ci-contre pour lequel les résistances valent $R_1 = #quan[1.0 kΩ]$ et $R_2 = #quan[10 kΩ]$. La loi entrée-sortie du montage est donnée par :
        $ s/e = -R_2/R_1 $
        Ce montage est alimenté par une tension $e$ sinusoïdale d'amplitude $U$ et de fréquence $f$. On considère les chronogrammes suivants :
    ],
    schéma,
)

#let chrono(f, nom) = chronogramme(plein: f, x: 1.7cm, y: 0.7cm, haut: 1.3, ordonnée: $s(t)$, nom: nom)
// Les trois signaux, en unités de V_sat = 15 V, t en périodes. Le (3) suit la vitesse
// de balayage, 10 V/µs, pendant toute la demi-période.
#let écrêté(t) = calc.clamp(50 / 15 * calc.sin(2 * calc.pi * t), -1, 1)
#let sinus(t) = 10 / 15 * calc.sin(2 * calc.pi * t)
#let triangle(t) = 10 / (4 * 0.3) / 15 * calc.asin(calc.clamp(calc.sin(2 * calc.pi * t), -1, 1)) / 90deg
#grid(
    columns: (auto,) * 3,
    column-gutter: 1fr,
    chrono(écrêté, [(1)]),
    chrono(sinus, [(2)]),
    chrono(triangle, [(3)]),
)

#question(réponse: [Le signal (2)])[
    Lequel de ces signaux ne présente pas de saturation ?
][
    Le signal (2) est le seul qui a l'allure d'une sinusoïde. Le signal (1) est écrêté : la tension de sortie sature. Le signal (3) a une pente constante sur chaque demi-période : la vitesse de balayage sature.
]

#let pente(U, f) = 2 * calc.pi * f * 10 * U
Associer les chronogrammes précédents aux paramètres d'alimentation donnés ci-après.
// Cahier, questions b et d : la pente est estimée par une variation de 10 V en
// une demi-période (20 V/ms et 200 V/µs), alors que s y varie de 20 V.
#[
    #set par(justify: false)
    #grid(
        columns: (1fr,) * 3,
        column-gutter: 1em,
        question(réponse: [Chronogramme (2)])[$U = #quan[1.0 V]$ et $f = #quan[1.0 kHz]$][
            Chronogramme (2). Le gain vaut 10, donc $s$ a pour amplitude $S = #quan[10 V] < V_"sat"$. Sa pente maximale vaut $2 pi f S = #qty(pente(1, 1e3) * 1e-6, "V/us", chiffres: 1)$, inférieure à la vitesse de balayage. Il n'y a aucune saturation.
        ],
        question(réponse: [Chronogramme (1)])[$U = #quan[5.0 V]$ et $f = #quan[1.0 kHz]$][
            Chronogramme (1). La tension de sortie devrait atteindre #quan[50 V] : elle sature à $V_"sat" = #quan[15 V]$.
        ],
        question(réponse: [Chronogramme (3)])[$U = #quan[1.0 V]$ et $f = #quan[300 kHz]$][
            Chronogramme (3). $s$ devrait avoir une amplitude $S = #quan[10 V]$, donc une pente maximale $2 pi f S = #quan[19 V/us]$, supérieure à la vitesse de balayage : l'ALI sature en vitesse de balayage.
        ],
    )
]

On rappelle que plus un signal présente de discontinuités de tensions, plus son spectre est riche en hautes fréquences. Associer les spectres suivants aux chronogrammes donnés précédemment.

// Un spectre : l'amplitude des harmoniques 1, 3, 5 et 7. `harmonique` la calcule pour un
// signal impair (coefficient de Fourier en sinus, par une somme de Riemann).
#let harmonique(f, n) = range(400).map(k => {
    let t = (k + 0.5) / 400
    f(t) * calc.sin(2 * calc.pi * n * t)
}).sum()
#let raies(f) = (1, 3, 5, 7).map(n => calc.abs(harmonique(f, n) / harmonique(f, 1)))
#let spectre(..raies) = box(baseline: 50%, canvas(length: 0.8cm, {
    import cetz.draw: *
    line((0, 0), (4.1, 0), mark: _pointe, stroke: 0.5pt)
    line((0, 0), (0, 2), mark: _pointe, stroke: 0.5pt)
    content((4.1, 0), anchor: "west", padding: 0.1, text(9pt, $f$))
    for (i, h) in raies.pos().enumerate() {
        line((0.5 + i, 0), (0.5 + i, 1.7 * h), stroke: 1.2pt + red)
    }
}))
#set par(justify: false)
#grid(
    columns: (1fr,) * 3,
    column-gutter: 1em,
    question(réponse: [Chronogramme (2)])[#spectre(..raies(sinus))][
        Chronogramme (2). Ce spectre ne comporte qu'une composante, il correspond donc à un signal sinusoïdal.
    ],
    question(réponse: [Chronogramme (1)])[#spectre(..raies(écrêté))][
        Chronogramme (1). Ce spectre et le suivant comportent tous deux des harmoniques. Celui-ci est plus riche en hautes fréquences : il correspond au signal qui présente les ruptures de pente les plus marquées.
    ],
    question(réponse: [Chronogramme (3)])[#spectre(..raies(triangle))][
        Chronogramme (3), par élimination. L'allure de ce signal est plus proche de celle d'une sinusoïde.
    ],
)
