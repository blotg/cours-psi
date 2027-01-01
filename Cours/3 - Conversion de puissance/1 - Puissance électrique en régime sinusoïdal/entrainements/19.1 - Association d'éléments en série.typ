#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "19.1",
    titre: "Association d'éléments en série",
    durée: 1,
)

On considère différentes associations de dipôles en série alimentées avec une pulsation $omega = #quan[1.0e4 rad/s]$.

#let (R, Lω, X) = (10, 20, 10)
#set par(justify: false)
#grid(
    columns: (4.95cm, 1fr, 7.05cm),
    column-gutter: 1.2em,
    [
        Pour une résistance $R$ de #quan[10 Ω] :
        #question(réponse: [$abs(underline(Z)) = #quan[10 Ω]$])[Calculer le module de l'impédance.][
            $underline(Z) = R$, donc $abs(underline(Z)) = #quan[10 Ω]$.
        ]
        #question(réponse: [$cos(phi) = 1$])[Calculer le facteur de puissance.][
            Le dipôle est purement résistif : $phi = 0$, donc $cos(phi) = 1$.
        ]
    ],
    [
        Pour une résistance $R$ de #quan[10 Ω] en série avec une bobine $L$ d'inductance #quan[2.0 mH] :
        #question(réponse: [$abs(underline(Z)) = #qty(calc.round(calc.norm(R, Lω)), "Ω")$])[Calculer le module de l'impédance.][
            $underline(Z) = R + j L omega = (10 + 20 j) thick unit("Ω")$, donc $abs(underline(Z)) = sqrt(10^2 + 20^2) thick unit("Ω") = #qty(calc.round(calc.norm(R, Lω)), "Ω")$.
        ]
        #question(réponse: [$cos(phi) = #num(calc.round(R / calc.norm(R, Lω), digits: 2))$])[Calculer le facteur de puissance.][
            $cos(phi) = Re(underline(Z))/abs(underline(Z)) = #num(calc.round(R / calc.norm(R, Lω), digits: 2))$
        ]
    ],
    [
        Pour une résistance $R$ de #quan[10 Ω] en série avec une bobine $L$ d'inductance #quan[2.0 mH] suivie d'un condensateur $C$ de capacité #quan[10 uF] :
        #question(réponse: [$abs(underline(Z)) = #qty(calc.round(calc.norm(R, Lω - X)), "Ω")$])[Calculer le module de l'impédance.][
            $underline(Z) = R + j L omega + 1/(j C omega) = (10 + 10 j) thick unit("Ω")$, donc $abs(underline(Z)) = sqrt(10^2 + 10^2) thick unit("Ω") = #qty(calc.round(calc.norm(R, Lω - X)), "Ω")$.
        ]
        #question(réponse: [$cos(phi) = #num(calc.round(R / calc.norm(R, Lω - X), digits: 2))$])[Calculer le facteur de puissance.][
            $cos(phi) = Re(underline(Z))/abs(underline(Z)) = #num(calc.round(R / calc.norm(R, Lω - X), digits: 2))$
        ]
    ],
)
