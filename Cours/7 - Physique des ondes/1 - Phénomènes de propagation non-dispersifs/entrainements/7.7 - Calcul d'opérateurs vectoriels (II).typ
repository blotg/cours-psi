#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.7",
    titre: "Calcul d'opérateurs vectoriels (II)",
    durée: 2,
)

On considère le champ $va(A)("M", t)$ dont les composantes sont données par $A_x = 0$, $A_y = A_0 cos((pi y)/a) cos(omega t - k z)$ et $A_z = alpha A_0 sin((pi y)/a) cos(omega t - k z)$. Calculer :

#question(réponse: [$div va(A) = A_0 sin((pi y)/a) (-pi/a cos(omega t - k z) + k alpha sin(omega t - k z))$])[$div va(A)$][
    $
        div va(A) = pdv(A_y, y) + pdv(A_z, z) & = -pi/a A_0 sin((pi y)/a) cos(omega t - k z) + k alpha A_0 sin((pi y)/a) sin(omega t - k z) \
        & = A_0 sin((pi y)/a) (-pi/a cos(omega t - k z) + k alpha sin(omega t - k z))
    $
]

#question(réponse: [$rot va(A) = A_0 cos((pi y)/a) (pi/a alpha cos(omega t - k z) - k sin(omega t - k z)) ex$])[$rot va(A)$][
    // Cahier : le corrigé écrit « + k sin(ωt − kz) » ; la table des réponses a le bon signe.
    $A_x = 0$, et $A_y$ et $A_z$ ne dépendent pas de $x$ : seule la composante suivant $ex$ est non nulle.
    $
        rot va(A) = (pdv(A_z, y) - pdv(A_y, z)) ex & = (pi/a alpha A_0 cos((pi y)/a) cos(omega t - k z) - k A_0 cos((pi y)/a) sin(omega t - k z)) ex \
        & = A_0 cos((pi y)/a) (pi/a alpha cos(omega t - k z) - k sin(omega t - k z)) ex
    $
]

#question(réponse: [$va(Delta) va(A) = -((pi/a)^2 + k^2) va(A)$])[$va(Delta) va(A)$][
    $va(Delta) va(A) = Delta A_y ey + Delta A_z ez$, car $A_x = 0$. Or $pdv(A_y, y, 2) = -(pi/a)^2 A_y$ et $pdv(A_y, z, 2) = -k^2 A_y$, et de même pour $A_z$. Donc
    $ va(Delta) va(A) = -((pi/a)^2 + k^2) va(A) = -((pi/a)^2 + k^2) A_0 cos(omega t - k z) (cos((pi y)/a) ey + alpha sin((pi y)/a) ez) $
]
