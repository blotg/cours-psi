#import "@local/prepa:0.1.1": *
#import "schémas.typ": aimant

#show: entrainement.with(
    numéro: "6.3",
    titre: "Équilibre d'un moment magnétique",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Nous plaçons un aimant de moment magnétique $va(cal(M)) = cal(M) va(u)$ ($cal(M) > 0$) en O sur un plan horizontal dans un espace où règne un champ magnétique extérieur $va(B)_"ext" = B_"ext" ex$ uniforme et permanent ($B_"ext" > 0$).

        L'action du champ magnétique $va(B)_"ext"$ sur l'aimant est à l'origine de l'énergie potentielle $E_p = -va(cal(M)) dot va(B)_"ext"$. Nous ferons l'hypothèse que le système est conservatif et que l'énergie potentielle de l'aimant se réduit à l'énergie potentielle créée par $va(B)_"ext"$.

        L'angle $alpha = hat((ex\, va(u)))$ est tel que $alpha in class("opening", ]) -pi, pi]$.
    ],
    aimant(-24deg),
)

#question(réponse: [$E_p = -cal(M) B_"ext" cos alpha$])[
    Quelle est l'expression de l'énergie potentielle en fonction de $cal(M)$, $B_"ext"$ et $alpha$ ?
][
    Par définition du produit scalaire, $E_p = -cal(M) B_"ext" cos alpha$.
]

#question(réponse: [$alpha = 0$])[
    Déterminer la valeur de $alpha$ (connaissant son domaine de définition) correspondant à la position d'équilibre stable de l'aimant.
][
    Le système est conservatif, donc la position d'équilibre stable est un minimum d'énergie potentielle : $cos alpha = 1$, donc $alpha = 0$. Le moment magnétique a même direction et même sens que le champ magnétique extérieur.
]

#question(réponse: [$alpha = pi$])[
    Déterminer la valeur de $alpha$ (connaissant son domaine de définition) correspondant à la position d'équilibre instable de l'aimant.
][
    La position d'équilibre instable est un maximum d'énergie potentielle : $cos alpha = -1$, donc $alpha = pi$. Le moment magnétique a même direction que le champ magnétique extérieur, mais est de sens opposé.
]
