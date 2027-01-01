#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "15.16",
    titre: "Figure de battements, modulation d'amplitude",
    durée: 2,
)

// L'oscillogramme, calculé avec Up = 10 V, m = 0,6, fp = 200 kHz et fm = 10 kHz (t en ms).
#let (Up, m, fp, fm) = (10, 0.6, 200, 10)
#let enveloppe(t) = Up * (1 + m * calc.cos(2 * calc.pi * fm * t))
#let u(t) = enveloppe(t) * calc.cos(2 * calc.pi * fp * t)
#let tirets = (paint: blue, thickness: 0.8pt, dash: "dashed")
#let points = (paint: blue, thickness: 1pt, dash: "dotted")
#let orangé = 0.6pt + rgb("#c86400")
#let oscillogramme = canvas(length: 1cm, {
    import cetz.draw: *
    let (large, haut, tmax, umax) = (15.5, 3.6, 0.3, 17)
    let P(t, v) = (t / tmax * large, (v + umax) / (2 * umax) * haut)
    for i in range(0, 16) { line(P(0.02 * i, -umax), P(0.02 * i, umax), stroke: 0.4pt + luma(78%)) }
    for v in range(-16, 17, step: 4) {
        line(P(0, v), P(tmax, v), stroke: 0.4pt + luma(78%))
        content(P(0, v), anchor: "east", padding: 0.1, text(8pt)[#num(v)])
    }
    for (i, t) in ("0", "0.04", "0.08", "0.12", "0.16", "0.20", "0.24", "0.28").enumerate() {
        content(P(0.04 * i, -umax), anchor: "north", padding: 0.1, text(8pt)[#num(t)])
    }
    let courbe(f, n, style) = line(..range(n + 1).map(i => { let t = tmax * i / n; P(t, f(t)) }), stroke: style)
    courbe(u, 1800, orangé)
    courbe(enveloppe, 150, tirets)
    courbe(t => -enveloppe(t), 150, points)
    rect((0, 0), (large, haut), stroke: 0.6pt)
    content((large / 2, -0.42), anchor: "north", text(9pt)[$t$ (#unit("ms"))])
    content((-0.7, haut / 2), anchor: "south", angle: 90deg, text(9pt)[amplitude (#unit("V"))])
    // La légende, à droite.
    for (i, (style, nom)) in ((orangé, $u$), (tirets, $u_+$), (points, $u_-$)).enumerate() {
        let y = haut - 0.9 - 0.6 * i
        line((large + 0.3, y), (large + 0.9, y), stroke: style)
        content((large + 1.0, y), anchor: "west", text(9pt, nom))
    }
})

Une station de radio émet un signal modulé en amplitude :
$ u(t) = U_"p" cos(2 pi f_"p" t) times (1 + m cos(2 pi f_"m" t)) $
avec $f_"m"$ la fréquence du signal sonore transporté par la porteuse, de fréquence $f_"p"$ et d'amplitude $U_"p"$, avec un taux de modulation $0 < m < 1$.

Numériquement, $f_"p"$ est très grande devant $f_"m"$ ; ainsi, $u(t)$ peut être vu comme un signal oscillant « rapidement » à la période $T_"p"$ entre les enveloppes
$ u_+ (t) = +U_"p" [1 + m cos(2 pi f_"m" t)] quad "et" quad u_- (t) = -U_"p" [1 + m cos(2 pi f_"m" t)] $
des fonctions oscillant « lentement » à la période $T_"m"$.

#align(center, oscillogramme)

À l'aide d'une lecture graphique de l'oscillogramme, déterminer la valeur des grandeurs suivantes :

#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr,) * 4,
    column-gutter: 1em,
    question(réponse: [$T_"m" = #quan[0.10 ms]$])[$T_"m"$][
        Deux maximums successifs de l'enveloppe $u_+$ sont à $t = 0$ et #box($t = #quan[0.10 ms]$) :
        $ T_"m" = #quan[0.10 ms] $
    ],
    question(réponse: [$T_"p" = #quan[5.0 us]$])[$T_"p"$][
        On compte 20 oscillations de $u$ pendant $T_"m"$ :
        $ T_"p" = #quan[0.10 ms]/20 = #quan[5.0 us] $
    ],
    question(réponse: [$U_"p" = #quan[10 V]$])[$U_"p"$][
        $u_+$ oscille entre #quan[4 V] et #quan[16 V] :
        $ U_"p" (1 + m) & = #quan[16 V] \ U_"p" (1 - m) & = #quan[4 V] $
        La demi-somme donne
        $ U_"p" = #quan[10 V] $
    ],
    question(réponse: [$m = #num("0.6")$])[$m$][
        La demi-différence donne
        $ m U_"p" = #quan[6 V] $
        donc
        $ m = 6/10 = #num("0.6") $
    ],
)

En déduire les fréquences caractéristiques du signal $u(t)$ modulé en amplitude :

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$f_"p" = #quan[200 kHz]$])[$f_"p"$][
        $ f_"p" = 1/T_"p" = 1/#quan[5.0e-6 s] = #quan[200 kHz] $
    ],
    question(réponse: [$f_"m" = #quan[10 kHz]$])[$f_"m"$][
        $ f_"m" = 1/T_"m" = 1/#quan[0.10e-3 s] = #quan[10 kHz] $
    ],
)
