#import "@local/prepa:0.1.1": *
#import "schémas.typ": oscillateur-de-Wien

#show: entrainement.with(
    numéro: "16.4",
    titre: "Oscillateur de Wien",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        L'amplificateur linéaire intégré ci-contre est idéal et fonctionne en régime linéaire.

        // Cahier : « l'intensité est nulle à l'entrée non inverseuse », alors que le
        // pont diviseur R1, R2 est relié à l'entrée inverseuse.
        #question(réponse: [$u_1 = R_1/(R_1 + R_2) u_"s"$])[
            Le pont diviseur de tension du cadre de gauche permet d'écrire une relation entre $u_1$ et $u_"s"$. Écrire cette relation.
        ][
            L'intensité est nulle à l'entrée inverseuse, donc $R_1$ et $R_2$ sont parcourues par le même courant. C'est un pont diviseur de tension : $u_1 = R_1/(R_1 + R_2) u_"s"$.
        ]

        #question(réponse: [$i_1 = i_2 + i_3$])[
            Écrire la loi des nœuds en A.
        ][
            L'intensité est nulle à l'entrée non-inverseuse, donc $i_1 = i_2 + i_3$.
        ]

        #question(réponse: [$i_2 = u_"e"/R$])[
            Exprimer $i_2$ en fonction de $u_"e"$ et $R$.
        ][
            D'après la loi d'Ohm, $i_2 = u_"e"/R$.
        ]

        #question(réponse: auto)[
            Exprimer l'intensité $i_3$ en fonction de $u_"e"$ et $C$.
        ][
            $i_3 = C dv(u_"e", t)$
        ]

        #question(réponse: [$u_"s" = R i_1 + u_C + u_"e"$])[
            Écrire la loi des mailles vérifiée par la partie de droite du montage délimitée par des tirets.
        ][
            On note $u_C$ la tension aux bornes du condensateur parcouru par $i_1$ : $u_"s" = R i_1 + u_C + u_"e"$.
        ]
    ],
    oscillateur-de-Wien,
)

#question(réponse: [$dv(u_"s", t) = R dv(i_1, t) + i_1/C + dv(u_"e", t)$])[
    Dériver cette relation et donner la relation liant $dv(u_"e", t)$, $dv(u_"s", t)$, $i_1$, $dv(i_1, t)$, $R$ et $C$.
][
    Comme $i_1 = C dv(u_C, t)$, on obtient $dv(u_"s", t) = R dv(i_1, t) + i_1/C + dv(u_"e", t)$.
]

#question(réponse: [$dv(u_"s", t) = R C dv(u_"e", t, 2) + 3 dv(u_"e", t) + 1/(R C) u_"e"$])[
    En déduire une équation différentielle liant $R$, $C$, $dv(u_"s", t)$, $dv(u_"e", t, 2)$, $dv(u_"e", t)$ et $u_"e"$.
][
    On remplace $i_1$ par $i_2 + i_3 = u_"e"/R + C dv(u_"e", t)$ :
    $
        dv(u_"s", t) & = dv(u_"e", t) + R C dv(u_"e", t, 2) + 1/(R C) u_"e" + dv(u_"e", t) + dv(u_"e", t) \
                     & = R C dv(u_"e", t, 2) + 3 dv(u_"e", t) + 1/(R C) u_"e"
    $
]
