#import "@local/prepa:0.1.1": *

#show: init-document.with(titre: "Couple sur une spire rectangulaire")

#titre-document[Couple et puissance de Laplace sur une spire]

#text(fill: luma(35%))[_Sur l'exemple d'une spire rectangulaire parcourue par un courant et placée dans un champ uniforme orthogonal à son axe de rotation, montrer que les forces de Laplace forment un couple dont le moment s'écrit $va(Gamma) = va(m) and va(B)$, et que la puissance des actions de Laplace s'écrit $P = Gamma omega$._]

// Paramètres communs aux deux figures
#let th = 35deg
#let u = (-calc.sin(th), calc.cos(th)) // u = ez ∧ n, dans le plan (Oxy)
#let n = (calc.cos(th), calc.sin(th))
#let flèche = (end: ">>", fill: black)

#let perspective = canvas({
    import cetz.draw: *
    // projection oblique : x vers la droite, z vers le haut, y vers l'arrière gauche
    let p((x, y, z)) = (x - 0.6 * y, z + 0.5 * y)
    let (w, h) = (1.4, 1.3) // demi-côtés b/2 et a/2
    let pt(alpha, beta) = p((alpha * w * u.at(0), alpha * w * u.at(1), beta * h))
    // axes
    line(p((-2.4, 0, 0)), p((2.8, 0, 0)), mark: flèche, name: "x")
    content("x.end", $x$, anchor: "north-east", padding: 3pt)
    line(p((0, 0, -2.4)), p((0, 0, 2.7)), mark: flèche, stroke: (dash: "dash-dotted"), name: "z")
    content("z.end", $z$, anchor: "south-west", padding: 3pt)
    content((0, 0), $O$, anchor: "north-west", padding: 3pt)
    // spire et courant
    line(pt(1, -1), pt(1, 1), pt(-1, 1), pt(-1, -1), close: true, stroke: 0.9pt)
    line(pt(1, -0.5), pt(1, 0.1), mark: flèche, stroke: 0.9pt)
    content(pt(1, -0.2), $I$, anchor: "east", padding: 4pt)
    content(pt(1, 0.55), text(fill: gray)[1], anchor: "east", padding: 4pt)
    content(pt(0.5, 1.12), text(fill: gray)[2], anchor: "south")
    content(pt(-1, -0.6), text(fill: gray)[3], anchor: "west", padding: 4pt)
    content(pt(-0.5, -1.12), text(fill: gray)[4], anchor: "north")
    // normale
    line((0, 0), p((1.9 * n.at(0), 1.9 * n.at(1), 0)), mark: flèche, stroke: 0.9pt, name: "n")
    content("n.end", $va(n)$, anchor: "north-west", padding: 2pt)
    // forces de Laplace
    let force(départ, d, nom, ancre) = {
        line(départ, (rel: d, to: départ), mark: flèche, stroke: 1.4pt, name: "f")
        content("f.end", nom, anchor: ancre, padding: 2pt)
    }
    force(pt(1, 0), (-0.84, 0.7), $va(F_1)$, "south-east")
    force(pt(-1, 0), (0.84, -0.7), $va(F_3)$, "north-west")
    force(pt(0, 1), (0, 0.75), $va(F_2)$, "west")
    force(pt(0, -1), (0, -0.75), $va(F_4)$, "east")
    // champ
    for z in (1.9, 2.3) {
        line(p((1, 0, z)), p((2.4, 0, z)), mark: flèche, stroke: gray)
    }
    content(p((2.4, 0, 2.1)), text(fill: gray)[$va(B)$], anchor: "west", padding: 3pt)
})

#let dessus = canvas({
    import cetz.draw: *
    let R = 1.5 // b/2
    // courant vers le lecteur (⊙) ou s'en éloignant (⊗)
    let sortant(c) = {
        circle(c, radius: 0.15, fill: white)
        circle(c, radius: 0.04, fill: black)
    }
    let entrant(c) = {
        circle(c, radius: 0.15, fill: white)
        let d = 0.15 / calc.sqrt(2)
        line((rel: (-d, -d), to: c), (rel: (2 * d, 2 * d)))
        line((rel: (-d, d), to: c), (rel: (2 * d, -2 * d)))
    }
    line((-2.4, 0), (2.6, 0), mark: flèche, name: "x")
    content("x.end", $x$, anchor: "north-east", padding: 3pt)
    line((0, -2.2), (0, 2.4), mark: flèche, name: "y")
    content("y.end", $y$, anchor: "north-west", padding: 3pt)
    content((0, 0), $O$, anchor: "north-east", padding: 3pt)
    let c1 = (R * u.at(0), R * u.at(1))
    let c3 = (-R * u.at(0), -R * u.at(1))
    line(c1, c3, stroke: 0.9pt)
    line((0, 0), (1.8 * n.at(0), 1.8 * n.at(1)), mark: flèche, stroke: 0.9pt, name: "n")
    content("n.end", $va(n)$, anchor: "south-west", padding: 2pt)
    line((0, 0), (0.8 * u.at(0), 0.8 * u.at(1)), mark: flèche, stroke: 0.9pt, name: "u")
    content("u.end", $va(u)$, anchor: "east", padding: 4pt)
    arc((1.1, 0), radius: 1.1, start: 0deg, stop: th, mark: flèche)
    content((th / 2, 1.35), $theta$)
    line(c1, (rel: (0, 1.1), to: c1), mark: flèche, stroke: 1.4pt, name: "f1")
    content("f1.end", $va(F_1)$, anchor: "east", padding: 3pt)
    line(c3, (rel: (0, -1.1), to: c3), mark: flèche, stroke: 1.4pt, name: "f3")
    content("f3.end", $va(F_3)$, anchor: "west", padding: 3pt)
    sortant(c1)
    entrant(c3)
    content(c1, text(fill: gray)[1], anchor: "south-west", padding: 5pt)
    content(c3, text(fill: gray)[3], anchor: "north-east", padding: 5pt)
    for y in (-1.6, -2.0) {
        line((-2.3, y), (-0.9, y), mark: flèche, stroke: gray)
    }
    content((-2.3, -1.8), text(fill: gray)[$va(B)$], anchor: "east", padding: 3pt)
})

#figure(
    grid(
        columns: 2,
        column-gutter: 1cm,
        align: bottom,
        perspective, dessus,
    ),
    caption: [Spire en perspective (à gauche) et vue de dessus (à droite)],
)

== Mise en place

La spire rectangulaire, de centre $O$, peut tourner autour de l'axe $(O z)$. Ses côtés 1 et 3, de longueur $a$, sont parallèles à l'axe ; ses côtés 2 et 4, de longueur $b$, lui sont orthogonaux. Elle est parcourue par un courant d'intensité $I$ et plongée dans un champ magnétique uniforme $va(B) = B ex$, orthogonal à l'axe de rotation.

Le vecteur $va(n)$ normal à la spire est orienté par le sens du courant (règle de la main droite). Sa position est repérée par l'angle $theta$ entre $ex$ et $va(n)$ :
$ va(n) = cos theta ex + sin theta ey $
On note $va(u) = ez and va(n) = -sin theta ex + cos theta ey$ ; la base $(va(u), ez, va(n))$ est orthonormée directe. Le moment magnétique de la spire est
$ va(m) = I va(S) = I a b va(n) $

== Forces de Laplace sur chaque côté

La force élémentaire subie par un élément $va(dd(l))$ du circuit, orienté dans le sens du courant, est $va(dd(F)) = I va(dd(l)) and va(B)$. Le champ étant uniforme, la force sur un côté rectiligne $va(L)$, orienté dans le sens du courant, est simplement $va(F) = I va(L) and va(B)$. Le courant parcourt successivement les côtés 1 (selon $+ez$), 2 (selon $-va(u)$), 3 (selon $-ez$) et 4 (selon $+va(u)$). Avec $ez and ex = ey$ et $va(u) and ex = -cos theta ez$ :
$
    va(F_1) & = I a ez and B ex = I a B ey                      && quad quad va(F_3) && = -I a B ey \
    va(F_2) & = -I b va(u) and B ex = I b B cos theta ez && quad quad va(F_4) && = -I b B cos theta ez
$

La résultante des forces de Laplace est nulle : $va(F_1) + va(F_2) + va(F_3) + va(F_4) = va(0)$. Les forces de Laplace forment donc un *couple*#footnote[Leur moment ne dépend pas du point par rapport auquel on le calcule, puisque $va(cal(M)_A) = va(cal(M)_O) + va(A O) and sum va(F_i) = va(cal(M)_O)$.].

== Moment du couple

On calcule le moment en $O$.

- Les forces $va(F_2)$, $va(F_4)$ sont portées par $ez$ : leurs moments sont nuls.
- 
    $ va(cal(M)_1) = b/2 va(u) and I a B ey = -1/2 I a b B sin theta ez quad "et" quad va(cal(M)_3) = (-b/2 va(u)) and (-I a B ey) = va(cal(M)_1) $

Le moment du couple de Laplace est donc
$ va(Gamma) = -I a b B sin theta ez $
Or $va(m) and va(B) = I a b (cos theta ex + sin theta ey) and B ex = -I a b B sin theta ez$, car $ey and ex = -ez$. On a bien
#block(width: 100%, align(center, rect(inset: 8pt)[$va(Gamma) = va(m) and va(B)$]))

Le moment par rapport à l'axe, $Gamma = va(Gamma) dot ez = -m B sin theta$, est négatif pour $theta in ]0, pi[$ : le couple tend à aligner le moment magnétique $va(m)$ sur le champ $va(B)$. La position $theta = 0$ est une position d'équilibre stable, $theta = pi$ une position d'équilibre instable.

== Puissance des actions de Laplace

La spire tourne autour de l'axe fixe $(O z)$ à la vitesse angulaire $omega = dv(theta, t)$. Un point $M$ de la spire a pour vitesse $va(v)(M) = omega ez and va(O M)$.

- Sur les côtés 2 et 4, la vitesse est orthogonale à $ez$ alors que la force est portée par $ez$ : leur puissance est nulle.
- Tous les points du côté 1 ont la même vitesse $va(v_1) = omega ez and b/2 va(u) = -(b omega)/2 va(n)$, puisque $ez and va(u) = -va(n)$. Avec $ey dot va(n) = sin theta$ :
    $ P_1 = va(F_1) dot va(v_1) = -1/2 I a b B omega sin theta $
    De même, $va(v_3) = (b omega)/2 va(n)$ et $P_3 = (-I a B ey) dot (b omega)/2 va(n) = P_1$.

La puissance totale des actions de Laplace est donc $P = -I a b B sin theta omega$, c'est-à-dire
#block(width: 100%, align(center, rect(inset: 8pt)[$P = Gamma omega$]))
