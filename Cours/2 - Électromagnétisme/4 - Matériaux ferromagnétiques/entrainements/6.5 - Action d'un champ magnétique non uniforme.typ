// Cahier : le champ B(x) ex règne dans tout l'espace, ce que div B = 0 interdit s'il
// n'est pas uniforme : l'expression ne vaut que sur l'axe (Ox). Et la question c) est
// écrite ln(x), où x est une longueur.
#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "6.5",
    titre: "Action d'un champ magnétique non uniforme",
    durée: 1,
)

Nous plaçons un aimant de moment magnétique $va(cal(M)) = cal(M) ex$ ($cal(M) > 0$) en un point M de l'axe $(O x)$. Sur cet axe, le champ magnétique extérieur, permanent, vaut $va(B)_"ext" = B(x) ex$, avec $B(x) > 0$. L'aimant est alors le siège de l'action mécanique définie par
- la force : $va(F) = (va(cal(M)) dot grad) va(B)_"ext"$ ;
- le moment : $va(Gamma) = va(cal(M)) and va(B)_"ext"$.

#block(sticky: true)[Écrire l'expression de la force pour :]
#set par(justify: false)
#block(breakable: false, grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$va(F) = cal(M) a ex$])[$B(x) = a x$][
        L'opérateur $va(cal(M)) dot grad$ s'écrit $cal(M) pdv(, x)$, donc $va(F) = cal(M) dv(B, x) ex = cal(M) a ex$.
    ],
    question(réponse: [$va(F) = 2 cal(M) b x ex$])[$B(x) = b x^2$][
        $dv(B, x) = 2 b x$, donc $va(F) = 2 cal(M) b x ex$.
    ],
    question(réponse: [$va(F) = c/x cal(M) ex$])[$B(x) = c ln(x/x_0)$][
        $dv(B, x) = c/x$, donc $va(F) = c/x cal(M) ex$.
    ],
))

#question(réponse: [ⓐ])[
    Pour un champ magnétique non uniforme, la force tend-elle à déplacer l'aimant de moment magnétique $va(cal(M)) = cal(M) ex$ vers les zones :
    #choix[de fort champ magnétique ?][de faible champ magnétique ?]
][
    Réponse ⓐ. Si $B(x)$ est une fonction croissante, la force est orientée selon $+ex$ ; si $B(x)$ est décroissante, elle est orientée selon $-ex$. Dans les deux cas, l'aimant se déplace vers les zones de fort champ magnétique.
]
