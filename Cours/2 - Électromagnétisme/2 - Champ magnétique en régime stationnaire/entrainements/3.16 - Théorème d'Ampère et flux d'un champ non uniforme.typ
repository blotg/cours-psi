#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.16",
    titre: "Théorème d'Ampère et flux d'un champ non uniforme",
    durée: 2,
)

// Le tore en perspective : un cercle horizontal devient une ellipse aplatie de k.
// Une spire est dessinée dans le plan (Oxz), du côté x > 0 : le courant monte du
// côté de l'axe et descend à l'extérieur, d'où une normale +eθ, vers l'arrière.
#let tore = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (d, e, k) = (1.35, 2.75, 0.3)
    let h = (e - d) / 2 // demi-hauteur
    let gris = luma(82%)
    circle((0, -h), radius: (e, e * k), fill: gris, stroke: none)
    rect((-e, -h), (e, h), fill: gris, stroke: none)
    circle((0, h), radius: (e, e * k), fill: luma(90%), stroke: 0.6pt)
    circle((0, h), radius: (d, d * k), fill: gris, stroke: 0.6pt)
    arc((-e, -h), start: 180deg, stop: 360deg, radius: (e, e * k), stroke: 0.6pt)
    for s in (-1, 1) { line((s * e, -h), (s * e, h), stroke: 0.6pt) }
    // Les arêtes cachées et les axes.
    let tirets = (dash: "dashed", thickness: 0.5pt)
    circle((0, -h), radius: (d, d * k), stroke: tirets)
    arc((e, -h), start: 0deg, stop: 180deg, radius: (e, e * k), stroke: tirets)
    line((0, -h), (0, h), stroke: tirets)
    line((0, h), (0, 2.3), ..trait-fléché())
    content((0, 2.3), anchor: "south", padding: 0.08, $z$)
    line((0, 0), (e + 0.7, 0), ..trait-fléché())
    content((e + 0.7, 0), anchor: "west", padding: 0.08, $x$)
    circle((0, 0), radius: 0.05, fill: black)
    content((0, 0), anchor: "east", padding: 0.12, box(fill: luma(90%), inset: 1pt)[O])
    // La spire et son courant.
    let sommets = ((d, -h), (d, h), (e, h), (e, -h))
    line(..sommets, close: true, stroke: 1.4pt + red)
    for (i, (p, q)) in ((0, (sommets.at(0), sommets.at(1))), (2, (sommets.at(2), sommets.at(3)))) {
        pointe((p, 14%, q), (p, 32%, q), couleur: red)
    }
    content((d, -0.42), anchor: "west", padding: 0.12, text(red, $I$))
    // Les cotes.
    let cote = trait-fléché(double: true, échelle: 0.5, épaisseur: 0.5pt)
    let R = (d + e) / 2
    line((d, h), (d, 1.75), stroke: tirets)
    line((e, h), (e, 1.75), stroke: tirets)
    line((d, 1.75), (e, 1.75), ..cote)
    content((R, 1.75), anchor: "south", padding: 0.1, $a$)
    line((-R, 0), (-R, 1.75), stroke: tirets)
    line((-R, 1.75), (0, 1.75), ..cote)
    content((-R / 2, 1.75), anchor: "south", padding: 0.1, $R$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un fil conducteur est bobiné en $N$ spires jointives sur un tore circulaire de rayon moyen $R$ à section carrée de côté $a$. La normale de chaque spire est orientée suivant le vecteur $etheta$ de la base cylindrique. L'intensité du courant parcourant la bobine est notée $I$.

        #par(justify: false)[Le champ magnétostatique créé par cette bobine à l'intérieur du tore s'écrit : #box($va(B) = B(r) etheta$).]

        #question(réponse: [ⓑ])[
            Soit un cercle de centre O, de rayon $R - a/2 < r < R + a/2$ et orienté suivant le vecteur $etheta$. Quelle est l'intensité du courant enlacé par ce cercle ?
            #choix[$I$][$N I$][$a/R I$][$a/R N I$]
        ][
            Réponse ⓑ. Les $N$ spires traversent chacune une fois le disque délimité par le cercle, du côté intérieur. Le courant y va dans le sens de $ez$, qui est la normale au disque : $I_"enl" = +N I$.
        ]
    ],
    tore,
)

#question(réponse: [$B(r) = (mu_0 N I)/(2 pi r)$])[
    Le théorème d'Ampère s'écrit $integral.cont va(B) dot va(dd(ell)) = mu_0 I_"enl"$, avec $I_"enl"$ l'intensité du courant enlacé par le contour fermé choisi. En déduire l'expression de la composante $B(r)$ du champ.
][
    Sur le cercle, $r$ et $B(r)$ sont constants :
    $ integral.cont va(B) dot va(dd(ell)) = integral_0^(2 pi) B(r) etheta dot r dd(theta) etheta = 2 pi r B(r) $
    D'après le théorème d'Ampère, $2 pi r B(r) = mu_0 N I$, donc $B(r) = (mu_0 N I)/(2 pi r)$.
]

#question(réponse: [$phi(va(B)) = (mu_0 N I a)/(2 pi) ln((R + a slash 2)/(R - a slash 2))$])[
    Exprimer le flux $phi(va(B)) = integral.double va(B) dot dd(S) etheta$ à travers la surface d'une spire.
][
    $ phi(va(B)) = integral_(R - a slash 2)^(R + a slash 2) (mu_0 N I)/(2 pi r) dd(r) times integral_(-a slash 2)^(a slash 2) dd(z) = (mu_0 N I a)/(2 pi) ln((R + a slash 2)/(R - a slash 2)) $
]
