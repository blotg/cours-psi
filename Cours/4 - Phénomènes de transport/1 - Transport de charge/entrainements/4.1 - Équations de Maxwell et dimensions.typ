#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "4.1",
    titre: "Équations de Maxwell et dimensions",
    durée: 1,
)

On munit l'espace d'un repère cartésien $(x, y, z)$ et on note $t$ la dépendance temporelle. On s'intéresse aux équations de Maxwell auxquelles obéissent les champs électrique $va(E)$ et magnétique $va(B)$ dans un milieu caractérisé par une densité volumique de charge $rho$ et une densité volumique de courant $va(j)$.

#question(réponse: [ⓓ])[
    Parmi les quatre équations suivantes, laquelle n'est pas une équation de Maxwell ?
    #choix[$div va(E) = rho/epsilon_0$][$rot va(E) = -pdv(va(B), t)$][$rot va(B) = mu_0 va(j) + epsilon_0 mu_0 pdv(va(E), t)$][$pdv(rho, t) + div va(j) = 0$]
][
    Réponse ⓓ. Les trois premières sont les équations de Maxwell-Gauss, de Maxwell-Faraday et de Maxwell-Ampère. La dernière est l'équation locale de conservation de la charge : ce n'est pas une équation de Maxwell, mais une conséquence de deux d'entre elles.
]

#let dim = math.op("dim")
On s'intéresse aux relations entre les dimensions qui découlent des équations de Maxwell. On considère les dimensions suivantes : L pour une longueur, T pour un temps, M pour une masse et I pour une intensité du courant électrique. On rappelle l'expression de la force de Lorentz : $va(F) = q va(E) + q va(v) and va(B)$.

#question(réponse: [$dim(q) = upright("I" dot "T")$])[
    Donner la dimension d'une charge électrique $q$.
][
    L'intensité du courant électrique est $i(t) = dv(q, t)$, donc $dim(q) = upright("I" dot "T")$.
]

#question(réponse: [$dim(B) = upright("M"/("I" dot "T"^2))$])[
    Donner la dimension d'un champ magnétique à l'aide de l'expression de la force de Lorentz.
][
    $ dim(B) = dim(F)/(dim(q) dim(v)) = upright(("M" dot "L" dot "T"^(-2))/("I" dot "T" dot "L" dot "T"^(-1))) = upright("M"/("I" dot "T"^2)) $
]

#question(réponse: [$dim(E) = upright(("M" dot "L")/("I" dot "T"^3))$])[
    Donner la dimension d'un champ électrique à l'aide de l'expression de la force de Lorentz.
][
    $ dim(E) = dim(F)/dim(q) = upright(("M" dot "L" dot "T"^(-2))/("I" dot "T")) = upright(("M" dot "L")/("I" dot "T"^3)) $
]

#question(réponse: [$dim(E) = upright(("M" dot "L")/("I" dot "T"^3))$])[
    Retrouver la dimension d'un champ électrique, à l'aide de l'équation de Maxwell-Faraday.
][
    Un rotationnel est une dérivée par rapport à l'espace, donc $dim(E)/upright("L") = dim(B)/upright("T")$. Ainsi,
    $ dim(E) = (dim(B) dot upright("L"))/upright("T") = upright(("M" dot "I"^(-1) dot "T"^(-2) dot "L")/"T") = upright(("M" dot "L")/("I" dot "T"^3)) $
]
