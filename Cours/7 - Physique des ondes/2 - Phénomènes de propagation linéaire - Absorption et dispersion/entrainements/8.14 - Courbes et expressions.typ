#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "8.14",
    titre: "Courbes et expressions",
    durée: 1,
)

// Une petite courbe : f est définie sur [0, 1], entre -1 et 1.
#let courbe(numéro, variable, f) = canvas(length: 1cm, {
    import cetz.draw: *
    let (large, haut) = (3, 0.75)
    let axe = (mark: (end: "stealth", fill: black, scale: 0.5), stroke: 0.5pt)
    line((0, -haut), (0, haut + 0.25), ..axe)
    line((0, 0), (large + 0.2, 0), ..axe)
    content((-0.2, haut + 0.1), text(9pt)[$E$])
    content((large + 0.35, 0), text(9pt)[$#variable$])
    content((large / 2, haut + 0.3), text(9pt)[Courbe #numéro])
    let n = 300
    line(..range(n + 1).map(i => (large * i / n, haut * f(i / n))), stroke: 0.8pt)
})
// Six périodes deux tiers sur la largeur du dessin, comme dans le cahier.
#let oscillation(u) = calc.cos(2 * calc.pi * 6.67 * u)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Dans chaque cas, indiquer la ou les courbes qui correspondent à chaque expression de $va(E)$ fournie.

        // Cahier : « La norme de E est une fonction sinusoïdale » ; il s'agit de E_z.
        #question(réponse: [Courbes 1 et 4])[
            $va(E)(x, t) = E_0 cos(omega t - k x) ez$
        ][
            Courbes 1 et 4. $E$ est une fonction sinusoïdale de $x$ et de $t$.
        ]

        #question(réponse: [Courbes 1 et 2])[
            $va(E)(x, t) = E_0 cos(omega t) exp(-k x) ez$ avec $k > 0$
        ][
            Courbes 1 et 2. $E$ est une fonction sinusoïdale de $t$ et décroit exponentiellement avec $x$.
        ]

        #question(réponse: [Courbes 1 et 3])[
            $va(E)(x, t) = E_0 cos(omega t - k' x) exp(-k'' x) ez$ avec $k'' > 0$
        ][
            Courbes 1 et 3. $E$ est une fonction sinusoïdale de $t$. Elle décroit exponentiellement avec $x$, mais en présentant des oscillations.
        ]
    ],
    grid(
        columns: 2,
        column-gutter: 0.6em,
        row-gutter: 0.8em,
        courbe(1, $t$, oscillation),
        courbe(2, $x$, u => calc.exp(-7 * u)),
        courbe(3, $x$, u => calc.exp(-9 * u) * oscillation(u)),
        courbe(4, $x$, oscillation),
    ),
)
