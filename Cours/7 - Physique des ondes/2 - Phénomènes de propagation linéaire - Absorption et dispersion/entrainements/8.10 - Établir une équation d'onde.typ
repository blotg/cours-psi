#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "8.10",
    titre: "Établir une équation d'onde",
    durée: 2,
)

On considère un milieu ohmique localement neutre, tel que $rho = 0$ et $va(j) = gamma va(E)$. On pourra utiliser la relation \
$rot(rot va(E)) = grad(div va(E)) - va(Delta) va(E)$.

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$div va(E) = 0$])[Exprimer l'équation de Maxwell-Gauss modifiée.][
        $div va(E) = rho/epsilon_0 = 0$
    ],
    question(réponse: [$rot va(B) = mu_0 gamma va(E) + 1/c^2 pdv(va(E), t)$])[Exprimer l'équation de Maxwell-Ampère modifiée.][
        $rot va(B) = mu_0 va(j) + epsilon_0 mu_0 pdv(va(E), t) = mu_0 gamma va(E) + 1/c^2 pdv(va(E), t)$
    ],
)

#question(réponse: [$va(Delta) va(E) - 1/c^2 pdv(va(E), t, 2) = mu_0 gamma pdv(va(E), t)$])[
    Déterminer l'équation différentielle à laquelle $va(E)$ obéit.
][
    Comme $div va(E) = 0$, on a $rot(rot va(E)) = -va(Delta) va(E)$. De plus, avec les équations de Maxwell-Faraday et de Maxwell-Ampère :
    $ rot(rot va(E)) = rot(-pdv(va(B), t)) = -pdv(, t) (rot va(B)) = -pdv(, t) (mu_0 gamma va(E) + 1/c^2 pdv(va(E), t)) $
    Donc $va(Delta) va(E) - 1/c^2 pdv(va(E), t, 2) = mu_0 gamma pdv(va(E), t)$.
]
