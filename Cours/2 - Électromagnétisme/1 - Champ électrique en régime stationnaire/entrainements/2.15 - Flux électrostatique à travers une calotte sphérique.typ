#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.15",
    titre: "Flux électrostatique à travers une calotte sphérique",
    durée: 4,
)

#let (e, ε0) = (1.60e-19, 8.85e-12)

// La sphère coupée par le plan (Oyz) ; l'axe (Ox) vient vers le lecteur.
#let calotte = canvas(length: 0.8cm, {
    import cetz.draw: *
    let R = 1.75
    let α = 22deg
    let axe = (mark: (end: ">", fill: black, scale: 0.6), stroke: (dash: "dashed", thickness: 0.5pt))
    let flèche(couleur) = (mark: (end: ">", fill: couleur, scale: 0.5), stroke: 0.6pt + couleur)
    let points = (dash: "dotted", thickness: 1pt)
    let polaire(r, θ) = (r * calc.cos(θ), r * calc.sin(θ))
    circle((0, 0), radius: R, fill: rgb("#d5f3f3"), stroke: 0.6pt + luma(50%))
    // Le demi-cône et la calotte.
    let bord = range(0, 21).map(i => polaire(R, -90deg - α + 2 * α * i / 20))
    line((0, 0), ..bord, close: true, fill: rgb("#8fc08f"), stroke: none)
    line(..bord, stroke: 2pt + red)
    line((0, 0), polaire(R + 0.55, -90deg - α), stroke: (dash: "dashed", thickness: 0.5pt))
    line(..range(0, 11).map(i => polaire(R + 0.4, -90deg - α * i / 10)), ..flèche(red))
    content(polaire(R + 0.45, -90deg - α / 2), anchor: "north", padding: 0.06, text(red, $alpha$))
    bezier((1.35, -1.85), polaire(R + 0.06, -72deg), (1.05, -2.15), (0.75, -2.05), ..flèche(red))
    content((1.35, -1.85), anchor: "west", padding: 0.05, text(red)[calotte])
    // Les axes.
    line((0, -R - 0.55), (0, R + 0.5), ..axe)
    content((0, R + 0.5), anchor: "east", padding: 0.1, $z$)
    line((0, 0), (R + 0.5, 0), ..axe)
    content((R + 0.5, 0), anchor: "west", padding: 0.08, $y$)
    line((0, 0), (-1.55, -1.4), ..axe)
    content((-1.55, -1.4), anchor: "north-east", padding: 0.05, $x$)
    // Le point M et ses coordonnées sphériques.
    let (M, H) = ((1.1, 1.05), (1.1, -0.34))
    line((0, 0), M, stroke: points)
    line(M, H, (0, 0), stroke: points)
    circle(M, radius: 0.06, fill: black)
    content(M, anchor: "south-west", padding: 0.08)[M]
    content((0.72, 0.62), anchor: "north-west", padding: 0.04, $r$)
    line(..range(0, 11).map(i => polaire(0.8, 90deg - 46deg * i / 10)), ..flèche(black))
    content(polaire(0.85, 68deg), anchor: "south-west", padding: 0.01, $theta$)
    let ellipse(t) = (0.55 * calc.cos(t), 0.42 * calc.sin(t))
    line(..range(0, 21).map(i => ellipse(-131deg + 110deg * i / 20)), ..flèche(black))
    content(ellipse(-45deg), anchor: "north-west", padding: 0.03, $phi$)
    circle((0, 0), radius: 0.06, fill: black)
    content((0, 0), anchor: "south-east", padding: 0.08)[O]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Une charge ponctuelle $q$, placée au centre O d'un repère sphérique, crée le champ électrique
        $ va(E) = 1/(4 pi epsilon_0) q/r^2 er $
        avec $(r, theta, phi)$ les coordonnées sphériques du point M.

        La calotte sphérique représentée ci-contre (en deux dimensions) est la portion de sphère de rayon $R$ qui intersecte le demi-cône d'axe de révolution $(O z)$ et de demi-angle $alpha > 0$.

        #question(réponse: [ⓓ])[
            Comment s'exprime un élément de surface $dd(S)$ de la calotte sphérique ?
            #choix(
                colonnes: 2,
            )[$dd(S) = R^2 cos(phi) dd(phi) dd(theta)$][$dd(S) = R sin(phi) dd(phi) dd(theta)$][$dd(S) = R cos(theta) dd(theta) dd(phi)$][$dd(S) = R^2 sin(theta) dd(theta) dd(phi)$]
        ][
            Réponse ⓓ. C'est le produit des déplacements élémentaires $r dd(theta)$ suivant $etheta$ et $r sin(theta) dd(phi)$ suivant $ephi$, avec $r = R$ sur la calotte.
        ]
    ],
    calotte,
)

#question(réponse: [ⓒ])[
    Comment s'exprime le flux $phi.alt$ du champ électrique $va(E)$ à travers la calotte sphérique ?
    #choix(
        colonnes: 2,
    )[$phi.alt = integral_(phi=pi-alpha)^(pi+alpha) integral_(theta=0)^(2 pi) va(E) dot R^2 cos(phi) dd(phi) dd(theta) er$][$phi.alt = integral_(phi=-alpha)^alpha integral_(theta=0)^pi va(E) dot R^2 cos(phi) dd(phi) dd(theta) er$][$phi.alt = integral_(theta=pi-alpha)^pi integral_(phi=0)^(2 pi) va(E) dot R^2 sin(theta) dd(theta) dd(phi) er$][$phi.alt = integral_(theta=-alpha)^alpha integral_(phi=0)^(2 pi) va(E) dot R^2 sin(theta) dd(theta) dd(phi) er$]
][
    Réponse ⓒ. La colatitude $theta$ est définie sur $[0, pi]$ et la longitude $phi$ sur $[0, 2 pi]$. Pour parcourir toute la calotte, un point $"M"(R, theta, phi)$ fait un tour complet autour de l'axe $(O z)$, donc $phi in [0, 2 pi]$ ; il décrit ainsi des cercles, dont le rayon va de $R sin alpha$ (pour $theta = pi - alpha$) à 0 (pour $theta = pi$, sur l'axe), donc $theta in [pi - alpha, pi]$.
]

#question(réponse: [$K = q/(2 epsilon_0)$])[
    Calculer la double intégrale. Écrire le résultat obtenu sous la forme $phi.alt = K (1 - cos alpha)$, avec $K$ une constante à exprimer en fonction de $q$ et $epsilon_0$.
][
    // Cahier : la charge q manque dans le facteur devant les intégrales.
    Sur la calotte, $r = R$ :
    $
        phi.alt = q/(4 pi epsilon_0 R^2) times R^2 integral_(pi-alpha)^pi sin(theta) dd(theta) times integral_0^(2 pi) dd(phi) = q/(2 epsilon_0) (-cos(pi) + cos(pi - alpha)) = q/(2 epsilon_0) (1 - cos alpha)
    $
    donc $K = q/(2 epsilon_0)$.
]

#question(réponse: [$phi.alt = #qty(e / ε0, "V m", chiffres: 2)$])[
    Réaliser l'application numérique de $phi.alt$ dans le cas où $alpha = pi$ et $q = e$.
][
    $phi.alt = e/epsilon_0 = #qty(e / ε0, "V m", chiffres: 2)$. La calotte est alors la sphère entière : on retrouve le théorème de Gauss.
]
