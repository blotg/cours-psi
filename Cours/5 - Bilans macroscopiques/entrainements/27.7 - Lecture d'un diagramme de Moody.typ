#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "27.7",
    titre: "Lecture d'un diagramme de Moody",
    durée: 2,
)

// Le coefficient de perte de charge d'un écoulement turbulent, par la formule
// de Colebrook : 1/√ξ = -2 log(ε/(3,7 D) + 2,51/(Re √ξ)), résolue par itération.
#let colebrook(re, rugosité) = {
    let x = 6.0 // 1/√ξ
    for _ in range(25) { x = -2 * calc.log(rugosité / 3.7 + 2.51 * x / re) }
    1 / (x * x)
}

// Le diagramme, en échelles logarithmiques.
#let moody = canvas(length: 1cm, {
    import cetz.draw: *
    let (large, haut) = (10.2, 7.4)
    let (re0, re1, ξ0, ξ1) = (5e2, 1e8, 0.008, 0.1)
    let X(re) = calc.log(re / re0) / calc.log(re1 / re0) * large
    let Y(ξ) = calc.log(ξ / ξ0) / calc.log(ξ1 / ξ0) * haut
    let grille = 0.3pt + luma(65%)
    let petit(corps) = text(7.5pt, corps)
    rect((X(2.1e3), 0), (X(4e3), haut), fill: rgb("#d9d9ff"), stroke: none)
    for k in range(2, 8) {
        for m in range(1, 10) {
            let re = m * calc.pow(10.0, k)
            if re > re0 { line((X(re), 0), (X(re), haut), stroke: if m == 1 { 0.6pt + luma(50%) } else { grille }) }
        }
    }
    for k in range(3, 9) {
        content((X(calc.pow(10.0, k)), -0.22), petit($10^#k$))
    }
    for ξ in (0.008, 0.009, 0.01, 0.012, 0.014, 0.016, 0.018, 0.02, 0.025, 0.03, 0.035, 0.04, 0.045, 0.05, 0.06, 0.07, 0.08, 0.09, 0.1) {
        line((-0.07, Y(ξ)), (large, Y(ξ)), stroke: grille)
        content((-0.12, Y(ξ)), anchor: "east", petit(num(ξ)))
    }
    // Régime laminaire : ξ = 64/Re.
    line((X(640), Y(0.1)), (X(2.1e3), Y(64 / 2.1e3)), stroke: 1pt + blue)
    // Régime turbulent : une courbe par rugosité relative, puis le tuyau lisse.
    let n = 40
    let courbe(rugosité, fin) = line(
        ..range(0, n + 1).map(i => {
            let re = 2.1e3 * calc.pow(fin / 2.1e3, i / n)
            (X(re), Y(colebrook(re, rugosité)))
        }),
        stroke: 1pt + blue,
    )
    for (rugosité, nom) in (
        (0.05, "0.05"), (0.04, "0.04"), (0.03, "0.03"), (0.02, "0.02"), (0.015, "0.015"), (0.01, "0.01"),
        (0.008, "0.008"), (0.006, "0.006"), (0.004, "0.004"), (0.002, "0.002"), (0.001, "0.001"),
        (5e-4, "5e-4"), (2e-4, "2e-4"), (1e-4, "1e-4"), (5e-5, "5e-5"), (2e-5, "2e-5"), (1e-5, "1e-5"),
    ) {
        courbe(rugosité, re1)
        let y = Y(colebrook(re1, rugosité))
        line((large, y), (large + 0.07, y), stroke: 0.6pt)
        content((large + 0.12, y), anchor: "west", petit(num(nom)))
    }
    courbe(0, 1.07e7)
    rect((0, 0), (large, haut), stroke: 0.7pt)
    // Les légendes.
    let flèche = (mark: (end: "straight", scale: 0.6), stroke: 0.7pt)
    let étiquette(position, corps) = content(position, box(fill: white, inset: 2pt, text(9pt, corps)))
    line((X(1.1e4), Y(0.0125)), (X(3.4e3), Y(0.0134)), ..flèche)
    étiquette((X(2.2e4), Y(0.0118)))[Zone transitoire]
    line((X(8e5), Y(0.0094)), (X(1.75e6), Y(0.0103)), ..flèche)
    étiquette((X(4e5), Y(0.009)))[Tuyau lisse]
    content((large / 2, -0.62), text(9pt)[Nombre de Reynolds $"Re"$])
    content((-1.05, haut / 2), angle: 90deg, text(9pt)[Coefficient de perte de charge $xi$])
    content((large + 1.25, haut / 2), angle: 90deg, text(9pt)[Rugosité relative $epsilon slash D$])
})

On donne ci-dessous le diagramme de Moody d'un fluide en écoulement de pleine section dans une conduite cylindrique de longueur $ell$ et de diamètre $D$.

// Cahier : l'axe porte « Re = ρVD/μ », où μ est la viscosité dynamique ; dans
// ce chapitre, μ est la masse volumique.
#align(center, moody)

#question(réponse: [$xi = #num("0.05")$])[
    On donne $"Re" = #num("2e4")$ le nombre de Reynolds de l'écoulement, $D = #quan[20 cm]$ le diamètre de la canalisation et $epsilon = #quan[4 mm]$ la rugosité absolue de la conduite. En déduire, par lecture graphique, le coefficient de perte de charge $xi$ dans la canalisation.
][
    La rugosité relative vaut $epsilon/D = 4/200 = #num("0.02")$. On suit la courbe correspondante jusqu'à $"Re" = #num("2e4")$ et on lit $xi = #num("0.05")$ sur l'axe des ordonnées.
]

#question(réponse: [$Delta P = #qty(0.5 * 1e3 * 0.25 * 0.05 * 10 / 0.2, "Pa", chiffres: 2)$])[
    On donne $rho = #quan[1e3 kg/m^3]$ la masse volumique du fluide. Calculer la perte de charge $Delta P = 1/2 rho U^2 xi ell/D$ dans la canalisation pour une vitesse débitante $U = #quan[0.5 m/s]$ et une longueur $ell = #quan[10 m]$.
][
    $ Delta P = 1/2 rho U^2 xi ell/D = 1/2 times #num("1e3") times #num("0.5")^2 times #num("0.05") times 10/#num("0.20") = #qty(0.5 * 1e3 * 0.25 * 0.05 * 10 / 0.2, "Pa", chiffres: 2) $
]

#question(réponse: [$epsilon/D = #num("2e-4")$])[
    Pour un autre écoulement, de nombre de Reynolds $"Re" = #num("8e5")$ et de coefficient de perte de charge $xi = #num("0.015")$, déterminer la rugosité relative $epsilon slash D$ par lecture graphique.
][
    Le point de coordonnées $(#num("8e5"), #num("0.015"))$ est sur la courbe $epsilon/D = #num("2e-4")$.
]

#question(réponse: [$epsilon = #quan[60 um]$])[
    En déduire la rugosité absolue $epsilon$ de la conduite si son diamètre est $D = #quan[30 cm]$.
][
    $epsilon = #num("2e-4") times #quan[0.30 m] = #quan[6e-5 m] = #quan[60 um]$
]
