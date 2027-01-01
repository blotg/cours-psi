#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.18",
    titre: "Puissance d'une onde sphérique progressive",
    durée: 2,
)

// Cahier : « loin de la source » n'y est pas. Ces champs ne vérifient les
// équations de Maxwell qu'au premier ordre en 1/(kr) ; de plus, une onde
// électromagnétique d'amplitude identique dans toutes les directions est une
// idéalisation (un dipôle rayonne en sin θ).
On considère, loin de la source, le champ électromagnétique sphérique suivant :
$ va(E)(r, t) = a/r cos(omega t - k r) etheta quad "et" quad va(B)(r, t) = a/(c r) cos(omega t - k r) ephi $

#grid(
    columns: (0.85fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$va(Pi) = (epsilon_0 c a^2)/r^2 cos^2(omega t - k r) er$])[Calculer le vecteur de Poynting.][
        Comme $mu_0 epsilon_0 c^2 = 1$,
        $ va(Pi) = (va(E) and va(B))/mu_0 & = a^2/(mu_0 c r^2) cos^2(omega t - k r) etheta and ephi \ & = (epsilon_0 c a^2)/r^2 cos^2(omega t - k r) er $
    ],
    question(réponse: [$w_"em" = (epsilon_0 a^2)/r^2 cos^2(omega t - k r)$])[Calculer la densité volumique d'énergie électromagnétique.][
        $ w_"em" & = (epsilon_0 E^2)/2 + B^2/(2 mu_0) \ & = ((epsilon_0 a^2)/(2 r^2) + a^2/(2 mu_0 c^2 r^2)) cos^2(omega t - k r) \ & = (epsilon_0 a^2)/r^2 cos^2(omega t - k r) $
    ],
)

#question(réponse: [$P = 4 pi epsilon_0 c a^2 cos^2(omega t - k r)$])[
    Calculer la puissance rayonnée $P = integral.double va(Pi) dot va(dd(S))$ à travers une sphère de centre O et de rayon $r$.
][
    Sur la sphère, $va(dd(S)) = r^2 sin(theta) dd(theta) dd(phi) er$ et $Pi$ ne dépend ni de $theta$ ni de $phi$, donc
    $ P = (epsilon_0 c a^2)/r^2 cos^2(omega t - k r) times r^2 integral_0^pi sin(theta) dd(theta) integral_0^(2 pi) dd(phi) = Pi times 4 pi r^2 = 4 pi epsilon_0 c a^2 cos^2(omega t - k r) $
    Sa valeur moyenne ne dépend pas de $r$ : l'énergie se conserve, elle s'étale sur des sphères de plus en plus grandes.
]
