#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "15.13",
    titre: "Fréquence d'échantillonnage",
    durée: 1,
    sans-calculatrice: true,
)

// Le signal : sept harmoniques d'un fondamental à 1 Hz (amplitude, phase), relevées sur la
// figure du cahier, et un bruit de ±1 (générateur congruentiel, donc reproductible).
#let harmoniques = ((1, 0), (1.2, 2.5), (1.5, 0), (2, -1.2), (1.5, -0.85), (1.2, -2.9), (1, 1.7))
#let signal(t) = {
    let s = 0
    for (n, (a, φ)) in harmoniques.enumerate(start: 1) { s += a * calc.sin(2 * calc.pi * n * t + φ) }
    s
}
// N échantillons sur la durée tmax.
#let acquisition(N, tmax, graine) = {
    let (x, valeurs) = (graine, ())
    for k in range(N) {
        x = calc.rem(x * 16807, 2147483647)
        valeurs.push(signal(k * tmax / N) + 2 * x / 2147483647 - 1)
    }
    valeurs
}
// L'amplitude de chaque raie k/tmax, jusqu'à fe/2 : transformée de Fourier discrète, par
// la récurrence de Goertzel. Le repliement n'est donc pas dessiné, il est calculé.
#let spectre(valeurs) = {
    let N = valeurs.len()
    range(calc.quo(N, 2) + 1).map(k => {
        let c = 2 * calc.cos(2 * calc.pi * k / N)
        let (u, v) = (0.0, 0.0)
        for x in valeurs { (u, v) = (x + c * u - v, u) }
        2 / N * calc.sqrt(calc.max(0, u * u + v * v - c * u * v))
    })
}

// Un graphique encadré : `points` relie des couples (x, y) ; `gx` et `gy` sont les graduations.
#let graphe(points, taille: (4.6, 2.7), x: (0, 1), y: (0, 1), gx: (), gy: (), axes: ([], [])) = canvas(length: 1cm, {
    import cetz.draw: *
    let (large, haut) = taille
    let X(u) = (u - x.at(0)) / (x.at(1) - x.at(0)) * large
    let Y(u) = (u - y.at(0)) / (y.at(1) - y.at(0)) * haut
    rect((0, 0), (large, haut), stroke: 0.5pt)
    for u in gx {
        line((X(u), 0), (X(u), -0.09), stroke: 0.5pt)
        content((X(u), -0.13), anchor: "north", text(8pt)[#num(u)])
    }
    for u in gy {
        line((0, Y(u)), (-0.09, Y(u)), stroke: 0.5pt)
        content((-0.13, Y(u)), anchor: "east", text(8pt)[#num(u)])
    }
    content((large / 2, -0.5), anchor: "north", text(8.5pt, axes.at(0)))
    content((-0.62, haut / 2), anchor: "south", angle: 90deg, text(8.5pt, axes.at(1)))
    line(..points.map(((u, v)) => (X(u), Y(v))), stroke: (paint: blue, thickness: 0.6pt, join: "round"))
})

#let N = 500
#let durées = (30, 40, 52)
#let spectre-de(tmax, graine) = graphe(
    spectre(acquisition(N, tmax, graine)).enumerate().map(((k, a)) => (k / tmax, a)),
    x: (-0.2, N / tmax / 2 + 0.2),
    y: (-0.05, 2.2),
    gx: range(0, int(N / tmax / 2) + 1),
    gy: (0, 0.5, 1, 1.5, 2),
    axes: ([fréquence $f$ (#unit("Hz"))], [amplitude]),
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        // Cahier : la durée est notée t_max dans le texte et T_max sous les spectres.
        L'acquisition du signal $s(t)$ ci-contre est effectuée en l'échantillonnant en $N$ points équidistants répartis sur un intervalle $[0, t_"max"]$.

        #question(réponse: [$f = #quan[1.0 Hz]$])[
            Quelle est la fréquence $f$ du signal ?
        ][
            Le motif se répète au bout de #quan[1.0 s] (par exemple, d'un minimum profond au suivant), donc $f = #quan[1.0 Hz]$.
        ]

        On effectue cette acquisition sur trois durées $t_"max"$ différentes. Les spectres ainsi obtenus, similaires mais pas parfaitement identiques, sont représentés ci-dessous.
    ],
    graphe(
        acquisition(400, 1.5, 7).enumerate().map(((k, s)) => (k * 1.5 / 400, s)),
        taille: (6, 3),
        x: (0, 1.5),
        y: (-8, 8),
        gx: (0, 0.25, 0.5, 0.75, 1, 1.25, 1.5),
        gy: (-6, -4, -2, 0, 2, 4, 6),
        axes: ([temps $t$ (#unit("s"))], [$s(t)$]),
    ),
)

#set grid.cell(breakable: false)
#grid(
    columns: (auto,) * 3,
    column-gutter: 1fr,
    row-gutter: 0.6em,
    align: center,
    ..durées.zip((11, 22, 33)).map(d => spectre-de(..d)),
    [ⓐ $N = 500$, $t_"max" = #quan[30.0 s]$], [ⓑ $N = 500$, $t_"max" = #quan[40.0 s]$], [ⓒ $N = 500$, $t_"max" = #quan[52.0 s]$],
)

Quelle est la fréquence d'échantillonnage $f_"e" = N/t_"max"$ dans les conditions expérimentales du spectre :

#grid(
    columns: (1.5fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$f_"e" = #quan[16.7 Hz]$])[ⓐ ?][
        La période d'échantillonnage $T_"e"$ est la durée entre deux points d'acquisition successifs, donc
        $ f_"e" = 1/T_"e" = N/t_"max" = 500/#quan[30.0 s] = #quan[16.7 Hz] $
    ],
    question(réponse: [$f_"e" = #quan[12.5 Hz]$])[ⓑ ?][
        $ f_"e" = 500/#quan[40.0 s] = #quan[12.5 Hz] $
    ],
    // Cahier : 9,61 Hz.
    question(réponse: [$f_"e" = #quan[9.62 Hz]$])[ⓒ ?][
        $ f_"e" = 500/#quan[52.0 s] = #quan[9.62 Hz] $
    ],
)

D'après l'analyse de Fourier, un signal périodique se décompose en une somme de signaux sinusoïdaux dont les fréquences sont des multiples de la fréquence du fondamental, fréquence du signal.

#question(réponse: [ⓐ])[
    Lequel des spectres (ⓐ, ⓑ ou ⓒ) vérifie cette propriété ?
][
    Réponse ⓐ. Tous ses pics sont à des multiples de $f = #quan[1.0 Hz]$, de #quan[1.0 Hz] à #quan[7.0 Hz]. Les autres font apparaitre des pics « fantômes », car $f_"e"/2$ y est inférieure à la fréquence de certaines harmoniques. Une harmonique de fréquence $n f > f_"e"/2$ apparait à $f_"e" - n f$ : celle à #quan[7.0 Hz] est vue à #qty(N / 40 - 7, "Hz", chiffres: 2) dans ⓑ et à #qty(N / 52 - 7, "Hz", chiffres: 2) dans ⓒ.
]

#question(réponse: auto)[
    Comment s'appelle l'effet responsable des différences entre ces spectres ?
][
    Le repliement de spectre.
]

// Cahier : fe ⩾ …, et n est « l'harmonique qu'on souhaite observer ». Or ce sont les
// harmoniques les plus élevées du signal qui se replient, qu'on souhaite les observer ou
// non, et à fe = 2nf exactement une sinusoïde échantillonnée sur ses zéros est perdue.
#question(réponse: [ⓓ])[
    Quelle condition doit être remplie pour ne pas observer ce phénomène ?
    #choix(colonnes: 2)[$f_"e" > f$][$f_"e" > 2 f$][$f_"e" > n f$, où $n$ est le rang maximal des harmoniques][$f_"e" > 2 n f$, où $n$ est le rang maximal des harmoniques]
][
    Réponse ⓓ. C'est le critère de Shannon-Nyquist : la fréquence d'échantillonnage doit être supérieure au double de la plus haute fréquence contenue dans le signal. Ici, il faut $f_"e" > 2 times 7 times #quan[1.0 Hz] = #quan[14 Hz]$, ce que seule l'acquisition ⓐ vérifie.
]
