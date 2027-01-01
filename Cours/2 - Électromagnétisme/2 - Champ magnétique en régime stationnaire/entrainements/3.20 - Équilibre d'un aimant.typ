#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.20",
    titre: "Équilibre d'un aimant",
    durée: 1,
)

#let schéma = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (gauche, droite, G, O) = (0, 4.2, 2.1, 1.2)
    let (bas, haut) = (0, 0.46)
    line((O - 0.3, -2.1), (O, 0.23), (O + 0.3, -2.1), close: true, fill: white, stroke: 0.6pt)
    rect((gauche, bas), (droite, haut), fill: white, stroke: 1.1pt)
    rect((G, bas), (droite, haut), fill: red, stroke: 1.1pt)
    circle((G, 0.23), radius: 0.1, fill: black)
    content((G, bas), anchor: "north", padding: 0.1)[G]
    sortant((O, 0.23), rayon: 0.17, couleur: black, fond: white)
    content((O - 0.12, bas), anchor: "north-east", padding: 0.1)[O]
    content((O, haut), anchor: "south", padding: 0.08, $z$)
    line((0.2, 1.1), (4, 1.1), ..trait-fléché(couleur: red, épaisseur: 1.3pt, échelle: 0.8))
    content((G, 1.1), anchor: "south", padding: 0.08, text(red, $va(m)$))
    line((-0.7, 0.4), (-0.7, 1.5), ..trait-fléché(épaisseur: 1pt, échelle: 0.7))
    content((-0.7, 0.95), anchor: "east", padding: 0.12, $va(B)_"ext"$)
    line((-0.7, 0), (-0.7, -1), ..trait-fléché(épaisseur: 1pt, échelle: 0.7))
    content((-0.7, -0.5), anchor: "east", padding: 0.12, $va(g)$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un aimant très fin, de moment magnétique $va(m)$, est posé sur une pointe en un point O différent de son centre de gravité G. L'ensemble est plongé dans un champ magnétostatique $va(B)_"ext"$ vertical uniforme. L'aimant subit le couple magnétique de moment $va(Gamma) = va(m) and va(B)_"ext"$. À l'équilibre, il est à l'horizontale.

        #question(réponse: [$Gamma_z = +m B_"ext"$])[
            Exprimer la projection du moment $va(Gamma)$ suivant l'axe $(O z)$.
        ][
            À l'équilibre, $va(m)$ et $va(B)_"ext"$ sont orthogonaux. L'axe $(O z)$ est dirigé vers l'avant et on tourne de $va(m)$ vers $va(B)_"ext"$ dans le sens direct autour de lui, donc $Gamma_z = +m B_"ext"$.
        ]

        #question(réponse: [$d = (m B_"ext")/(M g)$])[
            Le moment du poids par rapport à l'axe $(O z)$ s'écrit $-d M g$, avec $M$ la masse de l'aimant et $d = "OG"$. En supposant qu'il n'y a pas d'autre moment, exprimer la distance $d$ à l'équilibre.
        ][
            À l'équilibre, la somme des moments est nulle : $m B_"ext" - d M g = 0$, donc $d = (m B_"ext")/(M g)$.
        ]
    ],
    schéma,
)
