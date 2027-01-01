#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.8",
    titre: "Calcul de pression",
    durée: 3,
)

Un fluide de masse volumique $rho$ possède une pression dépendant de l'altitude $z$. L'axe $(O z)$ est un axe ascendant et #box($p(z = 0) = p_0$). L'équation vérifiée par $p(z)$ est $dv(p, z) + rho g = 0$, avec $g = #quan[10 m/s^2]$.

- *Le fluide est de l'eau, situé dans la région $z < 0$.*

#grid(
    columns: (1fr, 1.2fr),
    column-gutter: 1em,
    question(réponse: [$rho_0 = #quan[1e3 kg/m^3]$])[Quelle est la masse volumique $rho_0$ de l'eau en #unit("kg/m^3") ?][
        $rho_0 = (#quan[1 kg])/(#quan[1 L]) = (#quan[1 kg])/(#quan[1e-3 m^3]) = #quan[1e3 kg/m^3]$
    ],
    question(réponse: [$p(z) = p_0 - rho_0 g z$])[Déterminer l'expression de la pression $p(z)$ dans l'eau pour #box($z in [-H, 0]$).][
        $rho_0$ est constante. On intègre entre $z$ et $0$ : $p_0 - p(z) = rho_0 g z$, donc $p(z) = p_0 - rho_0 g z$.
    ],
)

- *Le fluide est un gaz parfait de masse molaire $M$ occupant tout l'espace. La température est uniforme et sera notée $T_0$.*

#grid(
    columns: (1fr, 1.2fr),
    column-gutter: 1em,
    question(réponse: [$rho(z) = (p(z) M)/(R T_0)$])[À l'aide de la loi des gaz parfaits, écrire $rho(z)$ en fonction de $T_0$, $p(z)$, $R$ et $M$.][
        $p V = n R T_0 = m/M R T_0$, donc $rho(z) = m/V = (p(z) M)/(R T_0)$.
    ],
    question(réponse: [$p(z) = p_0 exp(-(M g z)/(R T_0))$])[Déterminer $p(z)$ en tout point de l'espace.][
        L'équation devient $dv(p, z) + (M g)/(R T_0) p = 0$. Avec $p(z = 0) = p_0$, on trouve
        $ p(z) = p_0 exp(-(M g z)/(R T_0)) $
    ],
)

- *Le fluide est un gaz parfait de masse molaire $M$ occupant tout l'espace. La température est non uniforme et dépend de $z$ : $T(z) = T_0 - alpha z$.*

#question(réponse: [$p(z) = p_0 ((T_0 - alpha z)/T_0)^(M g slash alpha R)$])[
    Déterminer $p(z)$ en tout point de l'espace.
][
    Cette fois, $rho(z) = (p(z) M)/(R T(z))$. On sépare les variables : $dd(p)/p = -(M g)/(R(T_0 - alpha z)) dd(z)$. On intègre entre $0$ et $z$ :
    $ ln(p(z)/p_0) = (M g)/(alpha R) ln((T_0 - alpha z)/T_0) quad "donc" quad p(z) = p_0 ((T_0 - alpha z)/T_0)^(M g slash alpha R) $
    Ce modèle n'a de sens que tant que la température est positive.
]
