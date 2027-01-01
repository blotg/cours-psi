#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.17",
    titre: "Puissance d'une onde plane progressive",
    durée: 2,
)

On considère le champ électromagnétique plan progressif harmonique suivant :
$ va(E)(y, t) = E_0 cos(omega t - k y) ez quad "et" quad va(B)(y, t) = E_0/c cos(omega t - k y) ex $

#grid(
    columns: (0.85fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$va(Pi) = epsilon_0 c E_0^2 cos^2(omega t - k y) ey$])[Calculer le vecteur de Poynting.][
        Comme $mu_0 epsilon_0 c^2 = 1$,
        $ va(Pi) = (va(E) and va(B))/mu_0 & = E_0^2/(mu_0 c) cos^2(omega t - k y) ez and ex \ & = epsilon_0 c E_0^2 cos^2(omega t - k y) ey $
    ],
    question(réponse: [$w_"em" = epsilon_0 E_0^2 cos^2(omega t - k y)$])[Calculer la densité volumique d'énergie électromagnétique.][
        $ w_"em" & = (epsilon_0 E^2)/2 + B^2/(2 mu_0) \ & = ((epsilon_0 E_0^2)/2 + E_0^2/(2 mu_0 c^2)) cos^2(omega t - k y) \ & = epsilon_0 E_0^2 cos^2(omega t - k y) $
    ],
)
