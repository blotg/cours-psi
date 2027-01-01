#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.15",
    titre: "Onde plane en notation complexe",
    durée: 2,
)

#let Ec = $underline(va(E))$
#let Ex = $underline(E)_x$

On considère le champ électrique complexe polarisé rectilignement $Ec = underline(E)_0 exp(j(omega t - k_x x - k_y y - k_z z)) ex$, où $va(k) = k_x ex + k_y ey + k_z ez$. Calculer :

#set par(justify: false)
#grid(
    columns: (4.62fr, 3.98fr, 4.62fr, 4.75fr),
    column-gutter: 0.8em,
    question(réponse: auto)[la dérivée temporelle de $Ec$][
        $pdv(Ec, t) = j omega Ec$
    ],
    question(réponse: [$div Ec = -j k_x Ex$])[la divergence de $Ec$][
        La seule composante non nulle est $Ex$ :
        $ div Ec = pdv(Ex, x) = -j k_x Ex $
    ],
    question(réponse: [$rot Ec = -j k_z Ex ey + j k_y Ex ez$])[le rotationnel de $Ec$][
        $ rot Ec & = pdv(Ex, z) ey - pdv(Ex, y) ez \ & = -j k_z Ex ey + j k_y Ex ez $
    ],
    question(réponse: [$va(Delta) Ec = -k^2 Ec$])[le laplacien vectoriel de $Ec$][
        $ va(Delta) Ec & = Delta Ex ex \ & = -(k_x^2 + k_y^2 + k_z^2) Ec \ & = -k^2 Ec $
    ],
)

Attribuer alors à chaque opération de dérivation ci-dessous l'expression qui lui est associée.
#choix[$-j va(k) dot Ec$][$-k^2 Ec$][$-j va(k) and Ec$][$j omega Ec$]

#grid(
    columns: (4.62fr, 3.98fr, 4.62fr, 4.75fr),
    column-gutter: 0.8em,
    question(réponse: [ⓓ])[$pdv(Ec, t)$][Réponse ⓓ.],
    question(réponse: [ⓐ])[$div Ec$][Réponse ⓐ, car $va(k) dot Ec = k_x Ex$.],
    question(réponse: [ⓒ])[$rot Ec$][Réponse ⓒ, car $va(k) and Ec = Ex (k_z ey - k_y ez)$.],
    question(réponse: [ⓑ])[$va(Delta) Ec$][Réponse ⓑ.],
)
