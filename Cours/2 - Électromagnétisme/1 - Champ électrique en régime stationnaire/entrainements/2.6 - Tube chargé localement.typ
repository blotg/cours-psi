#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.6",
    titre: "Tube chargé localement",
    durée: 2,
)

#let tube = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b, h) = (0.18, 0.75, 2.6)
    let fond = rgb("#b3b3ff")
    rect((0, -b), (h, b), fill: fond, stroke: none)
    arc((0, b), start: 90deg, stop: 270deg, radius: (a, b), fill: fond, stroke: 0.6pt)
    circle((h, 0), radius: (a, b), fill: white, stroke: 0.6pt)
    line((0, b), (h, b), stroke: 0.6pt)
    line((0, -b), (h, -b), stroke: 0.6pt)
    line((-0.5, 0), (h + 1, 0), stroke: (dash: "dashed", thickness: 0.5pt))
    line((h + 0.95, 0), (h + 1.05, 0), stroke: 0.5pt, mark: (end: ">", fill: black, scale: 0.6))
    content((h + 1.05, 0), anchor: "west", padding: 0.08, $z$)
    let cote = (mark: (symbol: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    line((h + 0.4, 0), (h + 0.4, b), ..cote)
    content((h + 0.4, 0.5), anchor: "west", padding: 0.1, $R$)
    line((0, -b - 0.25), (h, -b - 0.25), ..cote)
    content((h / 2, -b - 0.25), anchor: "north", padding: 0.1, $H$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un tube conducteur d'axe $(O z)$ possède une densité surfacique de charge $sigma(theta) = sigma_0 cos(theta)$, avec $sigma_0$ une constante et $theta$ l'angle des coordonnées cylindriques $(r, theta, z)$.

        #question(réponse: [ⓑ])[
            Comment s'exprime l'aire d'un élément de surface $dd(S)$ du tube ?
            #choix[$dd(r) dd(z)$][$R dd(theta) dd(z)$][$R sin(theta) dd(theta) dd(z)$][$R dd(r) dd(theta)$]
        ][
            Réponse ⓑ. C'est le produit du déplacement élémentaire $R dd(theta)$ le long d'un cercle d'axe $(O z)$ par le déplacement élémentaire $dd(z)$ le long de l'axe.
        ]
    ],
    tube,
)

#question(réponse: [ⓒ])[
    Comment s'exprime la charge totale $Q$ portée par le tube ?
    #choix(
        colonnes: 2,
    )[$Q = integral_(r=0)^R integral_(z=0)^H sigma(theta) dd(r) dd(z)$][$Q = integral_(theta=0)^(2 pi) integral_(z=0)^H sigma(theta) R sin(theta) dd(theta) dd(z)$][$Q = integral_(theta=0)^(2 pi) integral_(z=0)^H sigma(theta) R dd(theta) dd(z)$][$Q = integral_(r=0)^R integral_(theta=0)^(2 pi) sigma(theta) R dd(r) dd(theta)$]
][
    Réponse ⓒ. On intègre $sigma dd(S)$ sur tout le tube : $theta$ varie de 0 à $2 pi$ et $z$ de 0 à $H$.
]

#question(réponse: [$Q = 0$])[
    À l'aide du calcul d'une intégrale, déterminer la charge totale $Q$.
][
    $ Q = sigma_0 R H integral_0^(2 pi) cos(theta) dd(theta) = sigma_0 R H [sin(theta)]_0^(2 pi) = 0 $
    Le tube n'est globalement pas chargé : la moitié où $cos(theta) > 0$ et la moitié où $cos(theta) < 0$ portent des charges opposées.
]
