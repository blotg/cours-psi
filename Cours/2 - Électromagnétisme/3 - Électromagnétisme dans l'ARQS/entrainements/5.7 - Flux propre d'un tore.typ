#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "5.7",
    titre: "Flux propre d'un tore",
    durée: 2,
)

// Le tore en perspective : un cercle horizontal devient une ellipse aplatie de k.
// Deux spires sont dessinées, dans le plan vertical d'angle φ : le courant monte
// du côté de l'axe et descend à l'extérieur, d'où une normale +eθ.
#let tore = canvas(length: 0.82cm, {
    import cetz.draw: *
    let (d, e, h, k) = (2.05, 3.06, 0.98, 0.278)
    let φ = -19.7deg
    let P(r, z, s: 1) = (s * r * calc.cos(φ), s * r * k * calc.sin(φ) + z)
    let gris = luma(78%)
    circle((0, 0), radius: (e, e * k), fill: gris, stroke: none)
    rect((-e, 0), (e, h), fill: gris, stroke: none)
    circle((0, h), radius: (e, e * k), fill: gris, stroke: none)
    // Ce que l'on voit à travers le trou : l'intersection des deux ellipses.
    let bord(x) = d * k * calc.sqrt(1 - calc.pow(x / d, 2))
    let m = d * calc.sqrt(1 - calc.pow(h / (2 * d * k), 2))
    let xs = range(0, 31).map(i => -m + 2 * m * i / 30)
    line(..xs.map(x => (x, bord(x))), ..xs.rev().map(x => (x, h - bord(x))), close: true, fill: white, stroke: none)
    for (r, z) in ((d, 0), (e, 0), (d, h), (e, h)) { circle((0, z), radius: (r, r * k), stroke: 0.4pt) }
    // Le plan des spires, l'axe et le centre.
    let tirets = (dash: "dashed", thickness: 0.5pt)
    line(P(3.75, 0, s: -1), P(e, 0), stroke: tirets)
    line(P(3.75, h, s: -1), P(e, h, s: -1), stroke: tirets)
    let axe = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    line((0, 0), (0, 2.5), ..axe)
    content((0, 2.5), anchor: "south", padding: 0.08, $z$)
    circle((0, 0), radius: 0.06, fill: black)
    content((0.05, -0.05), anchor: "north-west", padding: 0.08)[O]
    for s in (1, -1) {
        line(P(d, 0, s: s), P(e, 0, s: s), P(e, h, s: s), P(d, h, s: s), close: true, stroke: 1.3pt)
        for (départ, arrivée) in ((P(d, 0, s: s), P(d, h, s: s)), (P(e, h, s: s), P(e, 0, s: s))) {
            line((départ, 40%, arrivée), (départ, 65%, arrivée), stroke: none, mark: (end: ">", fill: black, scale: 0.9))
        }
    }
    content((P(e, 0), 50%, P(e, h)), anchor: "east", padding: 0.12, $I$)
    // Les cotes.
    let cote = (mark: (symbol: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    line(P(3.6, 0, s: -1), P(3.6, h, s: -1), ..cote)
    content((P(3.6, 0, s: -1), 50%, P(3.6, h, s: -1)), anchor: "east", padding: 0.12, $a$)
    line(P(d, h), P(d, 2.05), stroke: tirets)
    line((0, 2.05), P(d, 2.05), ..cote)
    content(((0, 2.05), 50%, P(d, 2.05)), anchor: "south", padding: 0.1, $d$)
    // La base locale, à droite de la spire.
    let O = P(3.6, 0)
    let v = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.8pt)
    line(O, (rel: (0, 0.6)), ..v)
    content((rel: (0, 0.6), to: O), anchor: "south", padding: 0.05, $ez$)
    line(O, (rel: (0.4, 0.3), to: O), ..v)
    content((rel: (0.4, 0.3), to: O), anchor: "west", padding: 0.05, $etheta$)
    line(O, (rel: (0.55, -0.055), to: O), ..v)
    content((rel: (0.55, -0.055), to: O), anchor: "north-west", padding: 0.02, $er$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        // Cahier : « pour 0 < z < a ou d < r < d + a ».
        Soit un tore d'axe $(O z)$, constitué de $N$ spires carrées de côté $a$. Le champ magnétique créé par ce dispositif est tel que
        $ va(B)("M") = (mu_0 N I)/(2 pi r) etheta $
        pour $0 < z < a$ et $d < r < d + a$, et nul sinon.

        On désire, dans un premier temps, calculer le flux de ce champ à travers une seule des spires. Le vecteur normal à la spire est le vecteur $etheta$.
    ],
    tore,
)

#question(réponse: [ⓐ])[
    Quelle sera la surface élémentaire $dd(S)$ à utiliser pour le calcul du flux $Phi = integral.double_S va(B) dot dd(S) etheta$ ?
    #choix[$dd(S) = dd(r) dd(z)$][$dd(S) = r dd(theta) dd(r)$][$dd(S) = r dd(theta) dd(z)$][$dd(S) = dd(theta) dd(z)$]
][
    Réponse ⓐ. La spire est dans un plan vertical contenant l'axe : $theta$ y est constant, seuls $r$ et $z$ varient.
]

#question(réponse: [ⓐ])[
    Quelle sera l'expression du flux à travers une spire ?
    #choix[$Phi = integral_(r=d)^(a+d) integral_(z=0)^a (mu_0 N I)/(2 pi r) dd(r) dd(z)$][$Phi = integral_(r=0)^a integral_(z=0)^a (mu_0 N I)/(2 pi r) dd(r) dd(z)$][$Phi = integral_(theta=0)^(2 pi) integral_(z=0)^a (mu_0 N I)/(2 pi r) r dd(theta) dd(z)$][$Phi = integral_(r=d)^(a+d) integral_(z=0)^a (mu_0 N I)/(2 pi r) r dd(theta) dd(z)$]
][
    Réponse ⓐ. Sur la spire, $r$ varie de $d$ à $d + a$ et $z$ de 0 à $a$.
]

#question(réponse: [$Phi = (mu_0 N I a)/(2 pi) ln((d + a)/d)$])[
    En réalisant le calcul intégral, calculer $Phi$.
][
    $ Phi = (mu_0 N I)/(2 pi) integral_d^(d+a) dd(r)/r times integral_0^a dd(z) = (mu_0 N I a)/(2 pi) ln((d + a)/d) $
]

// Cahier : « coefficient d'auto-induction », inductance propre dans le cours.
#question(réponse: [$L = (mu_0 N^2 a)/(2 pi) ln((d + a)/d)$])[
    En déduire l'expression de l'inductance propre $L$ définie par $Phi_"tore" = L I$, où $Phi_"tore"$ désigne le flux du champ créé par le tore à travers ses $N$ spires (aussi appelé _flux propre_).
][
    Les $N$ spires sont traversées par le même flux : $Phi_"tore" = N Phi = (mu_0 N^2 I a)/(2 pi) ln((d + a)/d)$, donc $L = (mu_0 N^2 a)/(2 pi) ln((d + a)/d)$.
]
