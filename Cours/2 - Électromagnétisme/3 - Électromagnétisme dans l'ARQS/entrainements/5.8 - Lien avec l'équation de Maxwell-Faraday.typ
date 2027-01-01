#import "@local/prepa:0.1.1": *

// Cahier : pas de titre. Celui-ci est le titre de la partie de la fiche.
#show: entrainement.with(
    numéro: "5.8",
    titre: "Lien avec l'équation de Maxwell-Faraday",
    durée: 1,
)

Soit $va(E)$ un champ électrique d'expression $E(r) etheta$ et soit $va(B)$ un champ magnétique d'expression $B_0 cos(omega t) ez$. Ils sont reliés par l'équation de Maxwell-Faraday $rot va(E) = -pdv(va(B), t)$. On rappelle l'expression du rotationnel en coordonnées cylindriques :
$ rot va(A) = (1/r pdv(A_z, theta) - pdv(A_theta, z)) er + (pdv(A_r, z) - pdv(A_z, r)) etheta + 1/r (pdv((r A_theta), r) - pdv(A_r, theta)) ez $

#question(réponse: [ⓒ])[
    Quelle est l'équation vérifiée par $E(r)$ ?
    #choix[$1/r dv((r E(r)), r) = -B_0 sin(omega t)$][$-dv((E(r)), r) = B_0 omega sin(omega t)$][$1/r dv((r E(r)), r) = B_0 omega sin(omega t)$][$1/r dv(E(r), theta) = B_0 omega cos(omega t)$]
][
    Réponse ⓒ. Seule la composante $E_theta = E(r)$ est non nulle et elle ne dépend pas de $z$, donc $rot va(E) = 1/r dv((r E(r)), r) ez$. De plus, $-pdv(va(B), t) = B_0 omega sin(omega t) ez$.
]

// Cahier : « E = ∫ B0 r' ω sin(ωt) dr' » ; cette intégrale est r E, et non E.
#question(réponse: [$E(r) = (B_0 omega r)/2 sin(omega t)$])[
    En déduire $E(r)$. _On prendra $E(r=0) = 0$._
][
    On a $dv((r E(r)), r) = B_0 omega sin(omega t) r$. On intègre entre 0 et $r$ :
    $ r E(r) = B_0 omega sin(omega t) integral_0^r r' dd(r') = B_0 omega sin(omega t) r^2/2 $
    Donc $E(r) = (B_0 omega r)/2 sin(omega t)$.
]
