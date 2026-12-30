#import "@local/prepa:0.1.1": *

#show: exercice.with(
    titre: "Einstein relation and the equilibrium of an isothermal atmosphere",
)

The atmosphere is described as an isothermal ideal gas. In the Earth's gravitational field, pressure varies as
$ P(z)=P_0 exp (-(m g z)/(k_B T) ) $
where $m$ is the mass of a gas molecule, the $(O z)$ axis points vertically upwards, $z=0$ at sea level and $k_B = R\/Na$ is the Boltzmann constant.

#question(
    coups-de-pouce: (
        "Be careful not to confuse the amount of substance and the particle density, both of which are commonly written $n$.",
    ),
)[
    Using the ideal gas law, determine the particle density $n(z)$.
][
    The ideal gas law gives $P V=n_"mol" R T$ where $n_"mol"$ is the amount of substance. By dividing by the volume, we get
    $ P = n_"mol"/V R T = n/Na R T = n k_B T $

    Thus $ n(z) = P(z)/(k_B T) = P_0/(k_B T) exp (-(m g z)/(k_B T) ) $
]

#question(
    coups-de-pouce: (),
)[
    Using Fick's law, express the particle current density vector $va(j)_"diff"$ due to the diffusion of particles.
][
    $
        va(j)_"diff" = - D grad n = D (P_0 m g)/(k_B T)^2 exp (-(m g z)/(k_B T) ) va(e_z)
    $
]

#question(
    coups-de-pouce: (
        "The model is close to the Drude model. Apply Newton's second law in the steady state.",
        "Relate the speed to the particle current density vector.",
    ),
)[
    The particles that make up air are in motion at the microscopic scale. The collisions between particles are modeled with a drag force $va(f)=- m/tau va(v)$ that applies to an average particle. List the forces acting on an average particle and deduce the terminal velocity $va(v)$. Deduce the particle current density vector $va(j)_"mig"$ due to gravity.
][
    The forces that act on an average particle are
    - the weight $m va(g)$
    - the drag force $va(f)=- m/tau va(v)$
    In the steady state, these forces balance each other:
    $ m va(g) - m/tau va(v) = va(0) $
    Thus, the terminal velocity is
    $ va(v) = tau va(g) $

    The particle current density vector due to gravity is
    $ va(j)_"mig" = n va(v) = n tau va(g) = -(P_0 tau g) /(k_B T) exp (-(m g z)/(k_B T) ) va(e_z) $
]

#question(
    coups-de-pouce: (
        "Write a particle balance for an infinitesimal slice of atmosphere. Four particle fluxes cross it: the one due to diffusion and the one due to gravity, each at $z$ and at $z+dd(z)$.",
    ),
)[
    By writing a particle balance for a thin slice of atmosphere in the steady state, find a relation between $D$, $tau$, $k_B$, $T$ and $m$. This relation is known as the Einstein relation.
][
    We study a slice of atmosphere between $z$ and $z + dd(z)$ and of area $S$. The surface vectors are oriented towards the inside of the slice, so that incoming particles are counted positively. In the steady state, the number of particles in the slice does not change, so the net number of particles that enter it during $dd(t)$ is zero:
    $
        0 = delta^2 N = integral.double_S_z va(j)_"diff" (z) dot va(dd(S_z)) dd(t) + integral.double_S_(z+dd(z)) va(j)_"diff" (z+dd(z)) dot va(dd(S_(z+dd(z)))) dd(t) \ + integral.double_S_z va(j)_"mig" (z) dot va(dd(S_z)) dd(t) + integral.double_S_(z+dd(z)) va(j)_"mig" (z+dd(z)) dot va(dd(S_(z+dd(z)))) dd(t)\
        = S j_"diff" (z ) dd(t) - S j_"diff" (z + dd(z)) dd(t) + S j_"mig" (z ) dd(t) - S j_"mig" (z + dd(z)) dd(t)\
        = - S dd(t) (pdv(j_"diff", z) + pdv(j_"mig", z)) dd(z)
    $
    Thus
    $ pdv(j_"diff", z) + pdv(j_"mig", z) = 0 $
    Using the expressions of $va(j)_"diff"$ and $va(j)_"mig"$, we get
    $
        D (P_0 m g)/(k_B T)^2 (-m g)/(k_B T) exp (-(m g z)/(k_B T) ) - (P_0 tau g)/(k_B T) (-m g)/(k_B T) exp (-(m g z)/(k_B T) ) = 0
    $
    which simplifies to
    $
        (D m) / (k_B T) -tau = 0
    $
    The Einstein relation is therefore
    $ D = (k_B T tau)/m $
]
