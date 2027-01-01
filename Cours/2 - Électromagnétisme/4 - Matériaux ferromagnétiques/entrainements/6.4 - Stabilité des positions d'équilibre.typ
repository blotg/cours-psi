#import "@local/prepa:0.1.1": *
#import "schémas.typ": aimant

#show: entrainement.with(
    numéro: "6.4",
    titre: "Stabilité des positions d'équilibre",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Nous plaçons un aimant de moment magnétique $va(cal(M)) = cal(M) va(u)$ ($cal(M) > 0$) et de moment d'inertie $J$ par rapport à l'axe $(O z)$ dans un espace où règne un champ magnétique extérieur $va(B)_"ext" = B_"ext" ex$ uniforme et permanent ($B_"ext" > 0$). L'aimant est alors le siège de l'action mécanique définie par
        - la force : $va(F) = (va(cal(M)) dot grad) va(B)_"ext"$ ;
        - le moment : $va(Gamma) = va(cal(M)) and va(B)_"ext"$.

        L'angle $alpha = hat((ex\, va(u)))$ est tel que $alpha in class("opening", ]) -pi, pi]$.
    ],
    aimant(24deg, rang: 3),
)

Le seul moment non nul agissant sur l'aimant est le moment lié à l'action du champ magnétique $va(B)_"ext"$. Afin de trouver les positions d'équilibre stable et instable, nous appliquerons le théorème du moment cinétique.

#question(réponse: [ⓓ])[
    Déterminer l'équation différentielle à laquelle $alpha$ obéit.
    #choix[$J dot.double(alpha) = cal(M) B_"ext" cos alpha$][$J dot.double(alpha) = -cal(M) B_"ext" cos alpha$][$J dot.double(alpha) = cal(M) B_"ext" sin alpha$][$J dot.double(alpha) = -cal(M) B_"ext" sin alpha$]
][
    Réponse ⓓ. Le théorème du moment cinétique suivant l'axe $(O z)$ s'écrit $J dot.double(alpha) = (va(cal(M)) and va(B)_"ext") dot ez$, avec
    $ va(cal(M)) and va(B)_"ext" = cal(M) (cos alpha ex + sin alpha ey) and B_"ext" ex = -cal(M) B_"ext" sin alpha ez $
]

#question(réponse: [$alpha = 0$ et $alpha = pi$])[
    Déterminer les valeurs de $alpha$ associées aux deux positions d'équilibre possibles.
][
    À l'équilibre, $dot.double(alpha) = 0$, donc $sin alpha = 0$. Les solutions appartenant au domaine de définition sont $0$ et $pi$.
]

#question(réponse: [ⓐ])[
    Considérant une petite perturbation modifiant légèrement $alpha_"eq1" = 0$, déterminer s'il s'agit d'une :
    #choix[position d'équilibre stable][position d'équilibre instable]
][
    Réponse ⓐ. On pose $alpha = alpha_"eq1" + epsilon = epsilon$ : l'équation différentielle devient $J dot.double(epsilon) + cal(M) B_"ext" sin epsilon = 0$. Dans l'approximation des petits angles, $J dot.double(epsilon) + cal(M) B_"ext" epsilon = 0$. Comme $cal(M) B_"ext" > 0$, c'est l'équation d'un oscillateur harmonique : l'aimant oscille autour de la position d'équilibre $alpha_"eq1"$, qui est stable.
]

#question(réponse: [ⓑ])[
    Considérant une petite perturbation modifiant légèrement $alpha_"eq2" = pi$, déterminer s'il s'agit d'une :
    #choix[position d'équilibre stable][position d'équilibre instable]
][
    Réponse ⓑ. On pose $alpha = pi + epsilon$. Comme $sin(pi + epsilon) = -sin epsilon$, l'équation différentielle devient $J dot.double(epsilon) - cal(M) B_"ext" sin epsilon = 0$. Dans l'approximation des petits angles, $J dot.double(epsilon) - cal(M) B_"ext" epsilon = 0$. Comme $cal(M) B_"ext" > 0$, ce n'est pas l'équation d'un oscillateur harmonique : la solution diverge, donc $alpha_"eq2"$ est une position d'équilibre instable.
]
