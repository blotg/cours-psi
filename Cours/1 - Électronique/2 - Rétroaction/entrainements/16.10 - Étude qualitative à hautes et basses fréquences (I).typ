#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "16.10",
    titre: "Étude qualitative à hautes et basses fréquences (I)",
    durée: 2,
)

On considère le même montage que dans l'entrainement *16.7*, où l'ALI est considéré idéal et fonctionne en régime linéaire.

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5em,
    question(réponse: [ⓑ])[
        En modélisant le condensateur par un interrupteur ouvert ou fermé, à quel dipôle le montage est-il équivalent à basses fréquences ?
        #choix[$R_1$][$R_2$][$C_1$]
    ][
        Réponse ⓑ. À basses fréquences, le condensateur est équivalent à un interrupteur ouvert, donc $i_C = i_1 = 0$ et, d'après la loi d'Ohm, $V_"C" = 0$. L'ALI est idéal et en régime linéaire, donc $V_"B" = V_"C" = 0$. $R_2$ est alors parcourue par $i_"e"$ et soumise à la tension $v_"e"$ : le montage est équivalent à $R_2$.
    ],
    question(réponse: [ⓐ])[
        En modélisant le condensateur par un interrupteur ouvert ou fermé, à quel dipôle le montage est-il équivalent à hautes fréquences ?
        #choix[$R_1$][$R_2$][$C_1$]
    ][
        // Cahier : « Le condensateur est équivalent à un fil à basses fréquences. »
        Réponse ⓐ. À hautes fréquences, le condensateur est équivalent à un fil, donc $V_"C" = v_"e"$. L'ALI est idéal et en régime linéaire, donc $V_"B" = v_"e"$ : $R_2$ est soumise à une tension nulle et aucun courant ne la parcourt. Tout le courant $i_"e"$ passe dans $R_1$, soumise à la tension $v_"e"$ : le montage est équivalent à $R_1$.
    ],
)
