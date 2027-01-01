#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.10",
    titre: "Variation de masse",
    durée: 2,
)

// La canalisation et le volume compris entre x et x + dx.
#let conduite = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (x1, x2, large, b) = (1.5, 4.5, 5.5, 1)
    for y in (-b, b) { line((0, y), (large, y), stroke: 1.4pt) }
    line((0.5, 0), (large + 0.1, 0), stroke: (dash: "dashed", thickness: 0.6pt))
    line((large + 0.1, 0), (large + 0.4, 0), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((large + 0.65, 0), $x$)
    for (x, repère, surface) in ((x1, $x$, $va(dd(S))_x$), (x2, $x + dd(x)$, $va(dd(S))_(x + dd(x))$)) {
        line((x, -b), (x, b), stroke: (dash: "dotted", thickness: 1pt))
        content((x, -b - 0.35), repère)
        line((x, -0.6), (x + 0.6, -0.6), mark: (end: "stealth", fill: blue, scale: 0.7), stroke: 1.4pt + blue)
        content((x + 0.7, -0.58), anchor: "west", text(blue, surface))
    }
})

// Cahier : « ρ sa masse volumique supposée uniforme et stationnaire » et des
// débits « supposés indépendants du temps ». Le fluide serait alors
// incompressible, ∂v/∂x serait nul et δm aussi : on se place dans l'approximation
// acoustique, où ρ est la masse volumique au repos.
#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Une onde acoustique se propage dans un fluide contenu dans une canalisation de section $S$. On s'intéresse à un volume infinitésimal du fluide compris entre les abscisses $x$ et $x + dd(x)$. On note $va(v)(x, t) = v(x, t) ex$ la vitesse du fluide, uniforme sur une section de la conduite, et $rho$ sa masse volumique au repos. Dans l'approximation acoustique, les débits massiques en $x$ et $x + dd(x)$, supposés constants pendant la durée $dd(t)$, s'expriment au premier ordre :
        $ D_(m,x) = rho v(x, t) S quad "et" quad D_(m,x+dd(x)) = rho v(x + dd(x), t) S $
    ],
    conduite,
)

#question(réponse: [$delta m_x = rho S v(x, t) dd(t)$])[
    Exprimer la masse de fluide traversant $S_x$ entre $t$ et $t + dd(t)$.
][
    $delta m_x = D_(m,x) dd(t) = rho S v(x, t) dd(t)$
]

#question(réponse: [$delta m_(x + dd(x)) = rho S v(x + dd(x), t) dd(t)$])[
    Exprimer la masse de fluide traversant $S_(x + dd(x))$ entre $t$ et $t + dd(t)$.
][
    $delta m_(x + dd(x)) = D_(m,x+dd(x)) dd(t) = rho S v(x + dd(x), t) dd(t)$
]

#question(réponse: [$delta m = -rho S (v(x + dd(x), t) - v(x, t)) dd(t)$])[
    En déduire l'expression de la masse $delta m$ de fluide entrant dans le volume entre $t$ et $t + dd(t)$.
][
    Le fluide entre en $x$ et sort en $x + dd(x)$ : $delta m = delta m_x - delta m_(x + dd(x)) = -rho S (v(x + dd(x), t) - v(x, t)) dd(t)$.
]

#question(réponse: [$delta m = -rho S pdv(v, x) dd(x) dd(t)$])[
    Il est possible d'écrire, pour une fonction $f$, au premier ordre en $dd(x)$ : $f(x + dd(x), y) - f(x, y) approx pdv(f, x) dd(x)$. Exprimer $delta m$ en faisant en particulier apparaitre $pdv(v, x)$.
][
    $delta m = -rho S pdv(v, x) dd(x) dd(t)$. C'est la variation, pendant $dd(t)$, de la masse contenue dans le volume $S dd(x)$ : on retrouve la conservation de la masse linéarisée $pdv(rho_1, t) = -rho pdv(v, x)$, où $rho_1$ est la sur-masse volumique.
]
