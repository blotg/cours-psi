#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.2",
    titre: "Combat de grandeurs (I)",
    durée: 1,
    sans-calculatrice: true,
)

// Cahier : E₀ = 100 V/m, soit 13 µW pour le laser, cent fois moins qu'un vrai
// pointeur, et une ampoule « de puissance lumineuse égale à 100 W » : 100 W est
// la puissance électrique, dont environ 5 % seulement est de la lumière.
On considère un pointeur laser émettant une onde représentée par son champ électromagnétique
$ va(E)("M", t) = E_0 cos(omega t - k x) ez quad "et" quad va(B)("M", t) = -E_0/c cos(omega t - k x) ey $
avec $E_0 = #quan[1.0 kV/m]$, et une ampoule classique à filament de puissance lumineuse égale à #quan[5 W] (pour #quan[100 W] de puissance électrique). Le faisceau laser est un cylindre de section $S = #quan[1.0 mm^2]$.

#let (E0, S, c, μ0) = (1e3, 1e-6, 3e8, 4e-7 * calc.pi)
#let P = E0 * E0 * S / (2 * μ0 * c)

// Cahier : « la puissance moyenne surfacique » ; ⟨P⟩ est bien une puissance.
#question(réponse: [$mean(P) = (E_0^2 S)/(2 mu_0 c)$])[
    Expliciter la puissance moyenne $mean(P) = mean(integral.double va(Pi) dot va(dd(S)))$, avec $va(Pi) = (va(E) and va(B))/mu_0$. _On rappelle que $mean(cos^2(alpha)) = 1 slash 2$ si $alpha$ dépend du temps._
][
    Le vecteur de Poynting vaut
    $ va(Pi) = -E_0^2/(mu_0 c) cos^2(omega t - k x) ez and ey = E_0^2/(mu_0 c) cos^2(omega t - k x) ex $
    Il est uniforme sur la section du faisceau, donc $P = Pi S$. En moyenne, $mean(P) = (E_0^2 S)/(2 mu_0 c)$.
]

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$mean(P) approx #qty(P, "W", chiffres: 1)$])[Calculer numériquement la puissance moyenne du laser.][
        // Cahier : « 1×10² V²·m⁻¹ × 1×10⁻⁶ mm² […] = 10⁻⁴/750 = 1×10⁻⁵ W » : E₀ n'est
        // pas élevé au carré, et 10⁻⁴/750 ne vaut pas 10⁻⁵.
        $ mean(P) = ((#quan[1.0e3 V/m])^2 times #quan[1.0e-6 m^2])/(2 times 4 pi times 10^(-7) #unit("H/m") times #quan[3.00e8 m/s]) approx #qty(P, "W", chiffres: 1) $
    ],
    question(réponse: [L'ampoule classique])[Qui de l'ampoule classique ou du laser est le plus puissant en moyenne ?][
        Contrairement à ce que l'on pourrait penser, c'est l'ampoule classique à filament. Mais la puissance du laser est concentrée sur une très petite surface : environ #qty(calc.round(P / S / 1e3), "kW/m^2").
    ],
)
