#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.19",
    titre: "Circulation et différence de potentiel",
    durée: 2,
)

Soit un segment orienté allant d'un point A à un point B de coordonnées cartésiennes respectives $(a, 0)$ et $(2 a, 2 a)$. Le vecteur déplacement élémentaire en coordonnées cartésiennes s'exprime comme $va(dd(ell)) = dd(x) ex + dd(y) ey$.

#question(réponse: [ⓑ])[
    Laquelle des relations suivantes est valable le long du segment AB ?
    #choix[$dd(y) = dd(x)$][$dd(y) = 2 dd(x)$][$dd(x) = 0$][$dd(y) = 0$]
][
    Réponse ⓑ. La pente du segment AB est constante : $dv(y, x) = (y_"B" - y_"A")/(x_"B" - x_"A") = (2 a - 0)/(2 a - a) = 2$.
]

// Cahier : « avec a > 0 » seulement, mais le sens du champ dépend du signe de E₀.
Soit un champ $va(E) = E_0 (1 - upright(e)^(-x slash a)) ex$, avec $a > 0$ et $E_0 > 0$.

#question(réponse: [$V(x = a)$])[
    Sachant que le champ électrique est orienté dans le sens des potentiels électriques $V$ décroissants, déterminer sans calcul lequel de $V(x = a)$ ou $V(x = 2 a)$ est le potentiel le plus élevé.
][
    Pour $x > 0$, le champ $va(E)$ est orienté suivant $+ex$ : le potentiel décroit quand $x$ augmente. Le potentiel le plus élevé est donc $V(x = a)$.
]

#question(réponse: [$V("A") - V("B") = E_0 a (1 + upright(e)^(-2) - upright(e)^(-1))$])[
    La circulation du champ électrique sur le segment AB est reliée à la différence de potentiel électrique par $V("A") - V("B") = integral_"A"^"B" va(E) dot va(dd(ell))$. Exprimer $V("A") - V("B")$ en fonction de $E_0$ et $a$.
][
    Le champ est porté par $ex$, donc $va(E) dot va(dd(ell)) = E_x dd(x)$ :
    $ V("A") - V("B") = integral_a^(2 a) E_0 (1 - upright(e)^(-x slash a)) dd(x) = E_0 [x + a upright(e)^(-x slash a)]_a^(2 a) = E_0 a (1 + upright(e)^(-2) - upright(e)^(-1)) $
    Cette différence est positive, en accord avec la question précédente.
]
