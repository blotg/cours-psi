#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "8.15",
    titre: "Coefficients de réflexion et transmission en amplitude",
    durée: 3,
)

On considère les champs ${va(E_i), va(B_i)}$ dans le milieu d'indice $n_1$ en incidence normale sur un dioptre en $x = 0$ produisant les champs réfléchis ${va(E_r), va(B_r)}$ dans le milieu d'indice $n_1$ et transmis ${va(E_t), va(B_t)}$ dans le milieu d'indice $n_2$ tels que :
$
    cases(
        va(E_i) = E_0 cos(omega t - k_1 x) ey,
        va(B_i) = (n_1 E_0)/c cos(omega t - k_1 x) ez,
    ) quad
    cases(
        va(E_r) = r E_0 cos(omega t + k_1 x) ey,
        va(B_r) = -(n_1 r E_0)/c cos(omega t + k_1 x) ez,
    ) quad
    cases(
        va(E_t) = t E_0 cos(omega t - k_2 x) ey,
        va(B_t) = (n_2 t E_0)/c cos(omega t - k_2 x) ez,
    )
$

#question(réponse: [$1 + r = t$ et $n_1 - r n_1 = t n_2$])[
    Les relations de continuité des champs entre les milieux 1 et 2 en $x = 0$ imposent $va(E_1) = va(E_2)$ et $va(B_1) = va(B_2)$. En déduire deux relations entre $r$, $t$, $n_1$ et $n_2$.
][
    Continuité du champ électrique : $va(E_i)(0, t) + va(E_r)(0, t) = va(E_t)(0, t)$, donc $E_0 cos(omega t) + r E_0 cos(omega t) = t E_0 cos(omega t)$ et $1 + r = t$.

    Continuité du champ magnétique : $va(B_i)(0, t) + va(B_r)(0, t) = va(B_t)(0, t)$, donc $(n_1 E_0)/c cos(omega t) - (n_1 r E_0)/c cos(omega t) = (n_2 t E_0)/c cos(omega t)$ \ et $n_1 - r n_1 = t n_2$.
]

#question(réponse: [$r = (n_1 - n_2)/(n_1 + n_2)$ et $t = (2 n_1)/(n_1 + n_2)$])[
    En déduire l'expression des coefficients $r$ et $t$.
][
    On remplace $t$ par $1 + r$ : $n_1 - r n_1 = n_2 + r n_2$, donc $n_1 - n_2 = r (n_1 + n_2)$ et $r = (n_1 - n_2)/(n_1 + n_2)$.

    Puis $t = 1 + r = (n_1 + n_2 + n_1 - n_2)/(n_1 + n_2) = (2 n_1)/(n_1 + n_2)$.
]
