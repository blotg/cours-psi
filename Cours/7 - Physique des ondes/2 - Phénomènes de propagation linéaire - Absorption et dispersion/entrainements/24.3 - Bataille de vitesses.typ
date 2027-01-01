#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.3",
    titre: "Bataille de vitesses",
    durée: 2,
    lettres: false,
)

#let R = 8.314
#let vitesse(γ, T, M) = qty(calc.round(calc.sqrt(γ * R * T / M)), "m/s")

La vitesse du son dans les gaz parfaits s'exprime $c_s = sqrt((gamma R T)/M)$ avec $gamma$ le coefficient adiabatique ($5/3$ pour un gaz monoatomique, $7/5$ pour un gaz diatomique), $M$ la masse molaire, $T$ la température et $R = #quan[8.314 J/mol/K]$ la constante des gaz parfaits. On s'intéresse aux gaz parfaits suivants :
#choix(colonnes: 2)[Dihydrogène ($M_ce("H2") = #quan[2.0 g/mol]$) à $T = #quan[250 K]$][Argon ($M_ce("Ar") = #quan[0.040 kg/mol]$) à $T = #quan[350 K]$][Dioxygène ($M_ce("O") = #quan[16 g/mol]$) à $T = #quan[293 K]$][Diazote ($M_ce("N") = #quan[14 g/mol]$) à $T = #quan[0 °C]$]

#question(réponse: [ⓒ])[
    Dans quelle situation la vitesse est-elle la plus faible ?
][
    Réponse ⓒ. On fait l'application numérique dans chaque cas, avec $M$ en #unit("kg/mol") et $T$ en kelvins, sans oublier que les molécules de dioxygène et de diazote ont deux atomes :
    #grid(
        columns: (1fr, 1fr),
        row-gutter: 0.8em,
        [ⓐ $c_s = sqrt((7/5 times #num(R) times 250)/#num("2.0e-3")) = #vitesse(7 / 5, 250, 2e-3)$],
        [ⓑ $c_s = sqrt((5/3 times #num(R) times 350)/#num("4.0e-2")) = #vitesse(5 / 3, 350, 4e-2)$],
        [ⓒ $c_s = sqrt((7/5 times #num(R) times 293)/(2 times #num("16e-3"))) = #vitesse(7 / 5, 293, 32e-3)$],
        [ⓓ $c_s = sqrt((7/5 times #num(R) times 273)/(2 times #num("14e-3"))) = #vitesse(7 / 5, 273, 28e-3)$],
    )
]
