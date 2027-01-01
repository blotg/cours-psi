#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.3",
    titre: "Bataille de vitesses",
    durée: 1,
    sans-calculatrice: true,
)

// Cahier : χ = 1×10⁻⁵ Pa⁻¹ pour l'air et 1×10⁻¹⁰ Pa⁻¹ pour l'eau, soit des
// vitesses de 277 m/s et de 3162 m/s. Pour l'air, χ = 1/(γP) = 7×10⁻⁶ Pa⁻¹. Le
// cahier note aussi ρ_a la masse volumique de l'air et celle de l'acier.
#let (ρ-air, χ-air) = (1.3, 7e-6)
#let (ρ-eau, χ-eau) = (1e3, 4.5e-10)
#let (E-acier, ρ-acier) = (200e9, 7.8e3)
#let v-air = 1 / calc.sqrt(ρ-air * χ-air)
#let v-eau = 1 / calc.sqrt(ρ-eau * χ-eau)
#let v-acier = calc.sqrt(E-acier / ρ-acier)

- Dans un fluide, les ondes acoustiques se propagent à la vitesse $v_f = 1/sqrt(rho_0 chi)$, où $rho_0$ est la masse volumique du fluide au repos et $chi$ sa compressibilité isentropique.
- Dans un solide, les ondes acoustiques se propagent à la vitesse $v_s = sqrt(E/rho)$, où $rho$ est la masse volumique et $E$ le module de Young.

#question(réponse: [Dans l'eau])[
    Pour l'air, aux conditions usuelles de température et de pression, $rho_"air" = #quan[1.3 kg/m^3]$ et $chi_"air" = #quan[7e-6 Pa^-1]$. Dans le cas de l'eau, on a $rho_"eau" = #quan[1e3 kg/m^3]$ et $chi_"eau" = #quan[4.5e-10 Pa^-1]$. Dans quel fluide la vitesse de propagation des ondes acoustiques est-elle la plus élevée ?
][
    Dans l'eau. Le rapport des deux vitesses au carré est
    $ (v_"eau"/v_"air")^2 = (rho_"air" chi_"air")/(rho_"eau" chi_"eau") = #num("9.1e-6")/#num("4.5e-7") approx #calc.round(ρ-air * χ-air / (ρ-eau * χ-eau)) > 1 $
    Les vitesses sont $v_"air" approx #qty(v-air, "m/s", chiffres: 2)$ et $v_"eau" approx #qty(v-eau, "m/s", chiffres: 2)$.
]

#question(réponse: [Par 4])[
    En assimilant l'air à un gaz parfait, on peut montrer que la vitesse de propagation s'exprime $v_f = A sqrt(T)$ où $A$ est une constante et $T$ la température (en kelvins). Par combien faut-il multiplier la température pour que cette vitesse soit multipliée par deux ?
][
    Par 4, car $sqrt(4) = 2$.
]

#question(réponse: [Dans l'acier])[
    Pour l'acier, on a $E_"acier" = #quan[200 GPa]$ et $rho_"acier" = #quan[7.8e3 kg/m^3]$. Les ondes acoustiques vont-elles plus rapidement dans l'eau ou dans l'acier ?
][
    Dans l'acier. Le rapport des deux vitesses au carré est
    $ (v_"acier"/v_"eau")^2 = (E_"acier" rho_"eau" chi_"eau")/rho_"acier" = #num("9.0e4")/#num("7.8e3") approx #calc.round(E-acier * ρ-eau * χ-eau / ρ-acier) > 1 $
    La vitesse dans l'acier est $v_"acier" approx #qty(v-acier, "m/s", chiffres: 2)$.
]
