#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.7",
    titre: "Masse volumique d'un gaz parfait",
    durée: 2,
)

Considérons $n$ moles d'air assimilé à un gaz parfait, à la pression $p$ et à la température $T_0$. On donne la masse molaire de l'air : $M_"air" = #quan[29 g/mol]$.

#question(réponse: [$rho = (M_"air" delta n)/dd(V)$])[
    On considère un système élémentaire composé de $delta n$ moles d'air. Exprimer sa masse volumique $rho$ en fonction de $delta n$, $M_"air"$ et de son volume $dd(V)$.
][
    $rho = (delta m)/dd(V) = (M_"air" delta n)/dd(V)$
]

#question(réponse: [$rho = (M_"air" p)/(R T_0)$])[
    En utilisant la loi des gaz parfaits, exprimer $rho$ la masse volumique du gaz en fonction des grandeurs $M_"air"$, $p$, $R$ et $T_0$.
][
    $p dd(V) = delta n R T_0$, donc $(delta n)/dd(V) = p/(R T_0)$ et $rho = (M_"air" p)/(R T_0)$.
]

#question(réponse: [$rho = #qty(29e-3 * 1e5 / (8.314 * 288), "kg/m^3", chiffres: 2)$])[
    Évaluer la masse volumique $rho$ de l'air, au niveau de l'océan à $T_0 = #quan[15 °C]$. _Le résultat sera exprimé en #unit("kg/m^3")._
][
    Au niveau de l'océan, la pression est d'environ $#quan[1 bar] = #quan[1e5 Pa]$ :
    $ rho = (#quan[29e-3 kg/mol] times #quan[1e5 Pa])/(#quan[8.314 J/K/mol] times #quan[288 K]) = #qty(29e-3 * 1e5 / (8.314 * 288), "kg/m^3", chiffres: 2) $
]
