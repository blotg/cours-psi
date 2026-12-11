#import "@local/prepa:0.1.1": *

#show: exercice.with(
    titre: "Size of marine mammals",
)

Marine mammals are warm-blooded animals whose temperature remains constant. To maintain this temperature, exothermic reactions take place in their cells and produce a power per unit volume $a$. The total power produced by the mammal is $P$.

For simplicity, mammals are modelled as spheres of radius $R$, immersed in still water of thermal conductivity $lambda$ and whose temperature is $T_infinity$ far away from the animal. The body temperature $T_0$ is uniform up to the skin: $T(R) = T_0$.

The problem is spherically symmetric: all quantities depend only on $r$ (and $t$).

#question(
    coups-de-pouce: (
        "Write an energy balance on a thin spherical shell of radius $r$ and thickness $dd(r)$.",
    ),
)[
    Derive the thermal diffusion equation in water (in spherical coordinates).
][
    By applying the first law of thermodynamics to a spherical shell of radius $r$ and thickness $dd(r)$:
    $
        dd(U, 2) + dd(E_c, 2) = delta^2 Q + delta^2 W
    $
    with $dd(E_c, 2) = 0$ and $delta^2 W = 0$.
    $
              mu dd(V)(u(t+dd(t)) - u(t)) & = j_Q (r) 4 pi r^2 dd(t) - j_Q (r+dd(r)) 4 pi (r+dd(r))^2 dd(t) \
        mu 4 pi r^2 dd(r) pdv(u, t) dd(t) & = - pdv(j_Q r^2, r) 4 pi dd(r) dd(t)
    $
    We then use Fourier's law $j_Q = - lambda pdv(T, r)$ and $dd(u) = c dd(T)$ to obtain:
    $
        mu c pdv(T, t) = lambda 1/r^2 pdv(pdv(T,r) r^2, r)\
        pdv(T,t) - D_"th" 1/r^2 pdv(pdv(T,r) r^2, r) = 0 
    $
    with $D_"th" = lambda/(mu c)$ the thermal diffusivity of water.
]

#question(
    coups-de-pouce: (
        "Solve the previous equation in steady state.",
    ),
)[
    Determine the temperature $T(r)$ around the animal in steady state.
][
    In steady state, the equation becomes:
    $
        1/r^2 pdv(pdv(T,r) r^2, r) &= 0\
        pdv(pdv(T,r) r^2, r) &= 0
    $
    Integrating gives:
    $
        pdv(T,r) r^2 = A\
        pdv(T,r) = A/r^2\
        T(r) = -A/r + B
    $
    with $A$ and $B$ constants to be determined using the boundary conditions:
    - $T(r -> infinity) = T_infinity$ implies $B = T_infinity$,
    - $T(r=R) = T_0$ implies $A = -(T_0 - T_infinity) R$.

    Finally, the temperature profile is:
    $
        T(r) = (T_0 - T_infinity) R/r + T_infinity
    $
]

#question(
    coups-de-pouce: (
        "The power lost by the animal is the heat flux leaving it at $r = R$.",
    ),
)[
    Determine the thermal power lost by the mammal by integrating $va(j_Q)$.
][
    The heat flux density at the surface of the animal is given by Fourier's law:
    $
        j_Q (R) = - lambda pdv(T,r) (r=R) = lambda (T_0 - T_infinity) R / R^2 = lambda (T_0 - T_infinity) / R
    $
    The total power lost by the animal is then:
    $
        P = j_Q (R) 4 pi R^2 = 4 pi lambda R (T_0 - T_infinity)
    $
]

#question(
    coups-de-pouce: (
        "Express the power per unit volume produced by the animal and show that it increases as the animal gets smaller.",
    ),
)[
    Explain why there are no small marine mammals. With $lambda = #quan[0.6 W/m/K]$ for water, $T_0 = #quan[37 °C]$, $T_infinity = #quan[10 °C]$ and a power per unit volume that cannot exceed about $a_"max" = #qty(1e3, "W/m^3", chiffres: 1, omit-unity-mantissa: true)$ (the order of magnitude of human metabolism), estimate the radius of the smallest marine mammal.
][
    The power per unit volume produced by the animal is given by:
    $
        a = P / (4/3 pi R^3) = 3 lambda (T_0 - T_infinity) / R^2
    $
    This power increases when the radius of the animal decreases. Small animals thus need to produce more power to maintain their temperature, which is not sustainable for them. This explains why there are no small marine mammals.

    #let lam = 0.6
    #let dT = 27
    #let amax = 1e3
    With the numerical values, $a = #qty(3 * lam * dT / calc.pow(0.05, 2), "W/m^3", chiffres: 2)$ for $R = #quan[5 cm]$ but only $a = #qty(3 * lam * dT, "W/m^3", chiffres: 2)$ for $R = #quan[1 m]$. The condition $a < a_"max"$ gives
    $
        R > sqrt((3 lambda (T_0 - T_infinity)) / a_"max") = #qty(calc.sqrt(3 * lam * dT / amax), "m", chiffres: 2)
    $
    The smallest marine mammal, the sea otter, weighs about #quan[30 kg]: with the density of water, this is a sphere of radius #qty(calc.pow(3 * 30e-3 / (4 * calc.pi), 1 / 3), "m", chiffres: 2). It also has the densest fur of all mammals, which this model ignores.
]
