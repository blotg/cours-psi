#import "@local/prepa:0.1.1": *

#show: entrainements.with(infos: yaml("infos.yml"))

// Un signal périodique et l'aire sous la courbe sur une période.
#let aire = canvas(length: 0.7cm, {
    import cetz.draw: *
    let T = 2.2
    let s(t) = 1 + 0.27 * calc.sin(t / T * 360deg)
    let points(fin) = range(0, 45).map(k => (k / 44 * fin, s(k / 44 * fin)))
    line((0, 0), ..points(T), (T, 0), close: true, fill: rgb("#b0b0ff"), stroke: none)
    line(..points(2 * T), stroke: 0.7pt)
    line((0, 0), (2 * T + 0.3, 0), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line((0, 0), (0, 1.8), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line((T, -0.12), (T, 0.12), stroke: 0.6pt)
    content((T, -0.15), anchor: "north", padding: 0.05, $T$)
    content((T / 2, 0.5), $cal(A)$)
    content((-0.1, 1.7), anchor: "east", padding: 0.05, $s(t)$)
    content((2 * T + 0.3, -0.1), anchor: "north", padding: 0.05, $t$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        La valeur moyenne d'un signal de période $T$ est $mean(s(t)) = 1/T integral_0^T s(x) dd(x) = 1/T integral_(t_0)^(t_0 + T) s(x) dd(x) = cal(A)/T$, où $cal(A)$ est l'aire sous la courbe sur une période, telle que représentée ci-contre.

        En régime périodique, la valeur moyenne de l'intensité du courant parcourant un condensateur et la valeur moyenne de la tension aux bornes d'une bobine sont nulles.
    ],
    aire,
)

#include "entrainements/22.1 - Calcul d'aires.typ"
#include "entrainements/22.2 - Valeurs moyennes graphiquement.typ"
#include "entrainements/22.3 - À vous de dessiner.typ"
#include "entrainements/22.4 - Valeurs moyennes par le calcul.typ"
#include "entrainements/22.5 - Sinus redressé.typ"
#include "entrainements/22.6 - Hacheur à stockage inductif.typ"
#include "entrainements/22.7 - Onduleur avec charge R-L.typ"
#include "entrainements/22.8 - États possibles des montages classiques.typ"
#include "entrainements/22.9 - Nature de l'interrupteur et chronogramme.typ"
#include "entrainements/22.10 - États possibles pour un onduleur.typ"
#include "entrainements/22.11 - Nature des interrupteurs pour un redresseur.typ"
#include "entrainements/22.12 - Signes dans différentes conventions.typ"
#include "entrainements/22.13 - Onduleur avec charge R-L (I).typ"
#include "entrainements/22.14 - Courant dans un hacheur à stockage inductif.typ"
#include "entrainements/22.15 - Onduleur avec charge R-L (II).typ"
