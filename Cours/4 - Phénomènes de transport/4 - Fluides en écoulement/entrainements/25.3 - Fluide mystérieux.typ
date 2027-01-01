#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "25.3",
    titre: "Fluide mystérieux",
    durée: 1,
    lettres: false,
)

// Masse volumique (kg/m³) déduite d'un débit massique en kg/s.
#let S = calc.pi * calc.pow(3e-3, 2)
#let ρ(Dm) = Dm / (S * 2)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un fluide inconnu s'écoule dans une canalisation de section circulaire de diamètre #box($d = #quan[6 mm]$). On mesure un débit massique $D_m = #quan[75+-5 g/s]$ et la vitesse de l'écoulement est estimée à $v = #quan[2 m/s]$. On rappelle que l'expression du débit massique $D_m$ dépend de la vitesse $v$ du fluide, de la masse volumique $rho$ du fluide et de la surface $S$ de la section de la canalisation : on a $D_m = rho S v$.

        Les masses volumiques des fluides possibles sont données à température ambiante dans le tableau ci-contre.
    ],
    table(
        columns: 2,
        align: center + horizon,
        stroke: 0.5pt + luma(50%),
        inset: 0.45em,
        table.header[*Fluide*][*Masse volumique*\ (#unit("g/cm^3"))],
        [miel], num("1.4"),
        [eau], num("1.0"),
        [glycérine], num("1.3"),
        [huile], num("0.9"),
    ),
)

#question(réponse: [ⓒ])[
    Quel est le fluide en circulation dans la canalisation ?
    #choix[la glycérine][l'huile ou l'eau][le miel ou la glycérine][aucun des fluides du tableau]
][
    // Cahier : les fractions intermédiaires portent 6·10⁻² kg/s pour les deux
    // débits extrêmes, au lieu de 7·10⁻² et 8·10⁻² kg/s ; résultats inchangés.
    Réponse ⓒ. La section vaut $S = pi d^2/4$, donc $rho = D_m/(S v)$. On encadre $rho$ avec les deux valeurs extrêmes du débit massique :
    $
        rho_"min" & = #quan[70e-3 kg/s]/(pi times (#quan[3e-3 m])^2 times #quan[2 m/s]) = #qty(ρ(70e-3), "kg/m^3", chiffres: 2) \
        rho_"max" & = #quan[80e-3 kg/s]/(pi times (#quan[3e-3 m])^2 times #quan[2 m/s]) = #qty(ρ(80e-3), "kg/m^3", chiffres: 2)
    $
    La masse volumique est comprise entre #quan[1.2 g/cm^3] et #quan[1.4 g/cm^3] : le miel et la glycérine conviennent.
]
