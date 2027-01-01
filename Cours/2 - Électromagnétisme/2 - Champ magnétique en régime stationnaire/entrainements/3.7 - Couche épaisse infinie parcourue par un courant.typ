#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.7",
    titre: "Couche épaisse infinie parcourue par un courant",
    durée: 2,
)

// Une vue de la couche : `horizontal` et `normal` sont les noms de l'axe
// horizontal et de l'axe perpendiculaire à la figure.
#let vue(légende, horizontal, normal, vecteur-normal, reste) = canvas(length: 0.75cm, {
    import cetz.draw: *
    let (L, d) = (3, 0.8)
    rect((-L, -d), (L, d), fill: luma(86%), stroke: none)
    for z in (-d, d) { line((-L, z), (L, z), stroke: 1pt) }
    line((-L - 0.2, 0), (L + 0.5, 0), ..trait-fléché())
    content((L + 0.5, 0), anchor: "west", padding: 0.1, horizontal)
    line((0, -d - 0.2), (0, 1.25), ..trait-fléché())
    content((0, 1.25), anchor: "south", padding: 0.08, $z$)
    content((0.1, d + 0.05), anchor: "south-west", $d$)
    content((0.1, -d - 0.05), anchor: "north-west", $-d$)
    vecteur-normal((0, 0), rayon: 0.15, couleur: black, fond: white)
    content((-0.12, -0.12), anchor: "north-east", normal)
    content((0.12, 0.1), anchor: "south-west")[O]
    // Le point M, hors de la couche.
    for a in (45deg, 135deg) { line((rel: (a, 0.12), to: (2.05, 1.2)), (rel: (a, -0.12), to: (2.05, 1.2)), stroke: 0.6pt) }
    content((2.05, 1.2), anchor: "south-west", padding: 0.08)[M]
    content((-L, 1.25), anchor: "west", légende)
    reste
})

#let de-côté = vue([_Vue de côté_], $x$, $y$, entrant, {
    import cetz.draw: *
    line((1.2, -0.4), (2.2, -0.4), ..trait-fléché(épaisseur: 1pt, échelle: 0.7))
    content((1.7, -0.4), anchor: "south", padding: 0.05, $va(j)$)
})

// Le contour de Σ tourne de ey vers ez : sa normale est +ex, vers l'avant.
#let de-face = vue([_Vue de face_], $y$, $x$, sortant, {
    import cetz.draw: *
    let (l, d) = (2.1, 0.8)
    rect((-l, -d), (l, d), stroke: (paint: red, dash: "dashed", thickness: 1.4pt))
    pointe((0.3, -d), (0.8, -d), couleur: red)
    pointe((l, 0.1), (l, 0.6), couleur: red)
    pointe((-0.3, d), (-0.8, d), couleur: red)
    pointe((-l, -0.1), (-l, -0.6), couleur: red)
    for (x, nom, ancre) in ((-l, $-ell$, "north-east"), (l, $ell$, "north-west")) {
        line((x, -0.1), (x, 0.1), stroke: 0.8pt)
        content((x, 0), anchor: ancre, padding: 0.1, nom)
    }
    content((-l, d), anchor: "north-west", padding: 0.12, text(red, $Sigma$))
    sortant((1.2, -0.42), rayon: 0.14, couleur: black)
    content((1.35, -0.42), anchor: "west", padding: 0.05, $va(j)$)
})

#block(breakable: false)[
Soit une couche infinie suivant les axes $(O x)$ et $(O y)$, située entre les plans d'équations $z = d$ et $z = -d$, parcourue par un courant de densité volumique uniforme $va(j) = j_0 ex$.

#align(center, grid(
    columns: 2,
    column-gutter: 2em,
    de-côté, de-face,
))
]

#question(réponse: [$I = 4 j_0 ell d$])[
    Exprimer l'intensité $I$ du courant qui traverse la surface $Sigma$ orientée suivant $ex$.
][
    $ I = integral.double_Sigma va(j) dot va(dd(S)) = integral.double_Sigma j_0 ex dot dd(y) dd(z) ex = j_0 times 2 ell times 2 d = 4 j_0 ell d $
]

#question(réponse: [ⓐ et ⓒ])[
    Quelles sont les invariances de cette distribution de courant ?
    #choix(colonnes: 2)[invariance par translation parallèlement à l'axe $(O x)$][invariance par rotation autour de l'axe $(O z)$][invariance par translation parallèlement à l'axe $(O y)$][aucune invariance]
][
    Réponses ⓐ et ⓒ. La couche est infinie suivant $(O x)$ et $(O y)$, et $va(j)$ y est uniforme. Elle n'est pas invariante par rotation autour de $(O z)$, car $va(j)$ est porté par $ex$ : la rotation change sa direction.
]

#question(réponse: [ⓑ])[
    Le champ magnétostatique au point M est suivant le vecteur $ey$. Sachant que les composantes du champ magnétostatique possèdent les mêmes invariances que la distribution, déterminer l'expression correcte.
    #choix[$va(B)("M") = B_y (y) ey$][$va(B)("M") = B_y (z) ey$][$va(B)("M") = B_y (y, z) ey$]
][
    Réponse ⓑ. La distribution est invariante par translation suivant $(O x)$ et $(O y)$, donc $B_y$ ne dépend que de $z$.
]
