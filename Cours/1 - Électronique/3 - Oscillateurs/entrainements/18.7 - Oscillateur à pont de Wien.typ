// Cahier, question a) : « Pour observer des oscillations avec ce circuit, comment
// l'ALI doit-il fonctionner ? », où ⓐ se défend aussi ; et la réponse ⓒ y est
// justifiée par une rétroaction sur les deux bornes, qui n'impose rien de tel.
#import "@local/prepa:0.1.1": *
#import "schémas.typ": oscillateur-de-Wien

#show: entrainement.with(
    numéro: "18.7",
    titre: "Oscillateur à pont de Wien",
    durée: 3,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        #question(réponse: [ⓒ])[
            Pour que des oscillations démarrent, puis que leur amplitude se stabilise, comment l'ALI doit-il fonctionner ?
            #choix(colonnes: 1)[en régime linéaire][en régime saturé][alternativement en régime linéaire et saturé]
        ][
            Réponse ⓒ. Pour que les oscillations démarrent, leur amplitude doit croître quand l'ALI est en régime linéaire. L'ALI finit par saturer à chaque crête : c'est ce qui limite l'amplitude. Dans la suite, on étudie le régime linéaire.
        ]

        // Cahier : « l'intensité est nulle à l'entrée non inverseuse », alors que le
        // pont diviseur R1, R2 est relié à l'entrée inverseuse.
        #question(réponse: [$u_1 = u_"s"/A$])[
            Le pont diviseur de tension du cadre de gauche permet d'écrire une relation entre $u_1$ et $u_"s"$. Écrire cette relation en posant $A = (R_1 + R_2)/R_1$.
        ][
            L'intensité est nulle à l'entrée inverseuse, donc $R_1$ et $R_2$ sont parcourues par le même courant. Le pont diviseur de tension donne $u_1 = R_1/(R_1 + R_2) u_"s" = u_"s"/A$.
        ]
    ],
    oscillateur-de-Wien,
)

#question(réponse: [ⓐ])[
    Quelle est l'impédance équivalente $underline(Z_1)$ du système ${R - C}$ série situé entre S et A ?
    #choix[$R + underline(Z_C)$][$(R underline(Z_C))/(R + underline(Z_C))$][$1/R + 1/underline(Z_C)$][$1/(R + underline(Z_C))$]
][
    Réponse ⓐ. En série, les impédances s'ajoutent : $underline(Z_1) = R + underline(Z_C)$.
]

// Cahier : « du système {R − C} série parallèle ».
#question(réponse: [ⓑ])[
    Quelle est l'impédance équivalente $underline(Z_2)$ du système ${R - C}$ parallèle situé entre AE et la masse ?
    #choix[$R + underline(Z_C)$][$(R underline(Z_C))/(R + underline(Z_C))$][$1/R + 1/underline(Z_C)$][$1/(R + underline(Z_C))$]
][
    Réponse ⓑ. $1/underline(Z_2) = 1/R + 1/underline(Z_C) = (R + underline(Z_C))/(R underline(Z_C))$, donc $underline(Z_2) = (R underline(Z_C))/(R + underline(Z_C))$.
]

#question(réponse: [$underline(u_"s")/underline(u_"e") = ((R + underline(Z_C))^2 + R underline(Z_C))/(R underline(Z_C))$])[
    En utilisant des impédances équivalentes $underline(Z_1)$ et $underline(Z_2)$, déterminer le rapport $underline(u_"s")/underline(u_"e")$ en fonction de $underline(Z_C)$ et $R$.
][
    L'intensité est nulle à l'entrée non-inverseuse, donc le cadre de droite est un pont diviseur de tension :
    $ underline(u_"s")/underline(u_"e") = (underline(Z_1) + underline(Z_2))/underline(Z_2) = 1 + (R + underline(Z_C))/underline(Z_2) = 1 + (R + underline(Z_C))^2/(R underline(Z_C)) = ((R + underline(Z_C))^2 + R underline(Z_C))/(R underline(Z_C)) $
]

#question(réponse: [ⓓ])[
    Parmi les équations suivantes, déterminer celle qui est vérifiée par $u_"s"$.
    #choix(colonnes: 2)[$[(j omega)^2 - 1/(R^2 C^2) + (j omega)/(R C) (3 - A)] underline(u_"s") = 0$][$[(j omega)^2 + 1/(R^2 C^2) - (j omega)/(R C) (3 - A)] underline(u_"s") = 0$][$[(j omega)^2 - 1/(R^2 C^2) - (j omega)/(R C) (3 - A)] underline(u_"s") = 0$][$[(j omega)^2 + 1/(R^2 C^2) + (j omega)/(R C) (3 - A)] underline(u_"s") = 0$]
][
    Réponse ⓓ. On développe le rapport précédent avec $underline(Z_C) = 1/(j C omega)$ :
    $ underline(u_"s")/underline(u_"e") = 3 + R/underline(Z_C) + underline(Z_C)/R = 3 + j omega R C + 1/(j omega R C) $
    En régime linéaire, l'entrée différentielle est nulle, donc $underline(u_"e") = underline(u_1) = underline(u_"s")/A$. On remplace $underline(u_"e")$ :
    $ (3 - A + j omega R C + 1/(j omega R C)) underline(u_"s") = 0 $
    Il reste à multiplier par $(j omega)/(R C)$.
]

#question(réponse: [$dv(u_"s", t, 2) + (3 - A)/(R C) dv(u_"s", t) + 1/(R^2 C^2) u_"s" = 0$])[
    Transposer l'équation complexe précédente et en déduire une équation différentielle portant sur $u_"s" (t)$.
][
    Multiplier par $j omega$ revient à dériver par rapport au temps : $dv(u_"s", t, 2) + (3 - A)/(R C) dv(u_"s", t) + 1/(R^2 C^2) u_"s" = 0$.
]
