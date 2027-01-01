#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "8.17",
    titre: "Coefficients de réflexion et transmission en puissance",
    durée: 3,
)

En notation complexe, pour des ondes planes progressives harmoniques de vecteur d'onde $underline(va(k))_1$ perpendiculaire au champ électrique $underline(va(E))$, le champ magnétique $underline(va(B))$ associé est $underline(va(B)) = (underline(va(k))_1 and underline(va(E)))/omega$ et la moyenne temporelle du vecteur de Poynting est donnée par $mean(va(Pi)) = Re(underline(va(E))^* and underline(va(B)))/(2 mu_0)$. On rappelle la relation d'analyse vectorielle $va(u) and (va(v) and va(w)) = (va(u) dot va(w)) va(v) - (va(u) dot va(v)) va(w)$.

#question(réponse: [$mean(va(Pi)) = (|underline(E)|^2)/(2 mu_0 omega) Re(underline(va(k))_1)$])[
    Calculer la moyenne temporelle du vecteur de Poynting.
][
    $
        mean(va(Pi)) = 1/(2 mu_0) Re(underline(va(E))^* and (underline(va(k))_1 and underline(va(E)))/omega) = 1/(2 mu_0 omega) Re((underline(va(E))^* dot underline(va(E))) underline(va(k))_1 - (underline(va(E))^* dot underline(va(k))_1) underline(va(E)))
    $
    Or $underline(va(E))^* dot underline(va(k))_1 = 0$, donc $mean(va(Pi)) = (|underline(E)|^2)/(2 mu_0 omega) Re(underline(va(k))_1)$.
]

Ce champ, en incidence normale sur un dioptre, donne lieu à un champ réfléchi de coefficient d'amplitude $underline(r)$ de vecteur d'onde $-underline(va(k))_1$ ainsi qu'à un champ transmis de coefficient d'amplitude $underline(t)$ de vecteur d'onde $underline(va(k))_2$.

#question(réponse: [$mean(va(Pi)_r) = -(|underline(E)|^2 |underline(r)|^2)/(2 mu_0 omega) Re(underline(va(k))_1)$ et $mean(va(Pi)_t) = (|underline(E)|^2 |underline(t)|^2)/(2 mu_0 omega) Re(underline(va(k))_2)$])[
    Exprimer les puissances réfléchie et transmise.
][
    On applique la relation précédente aux champs réfléchi et transmis :
    $ mean(va(Pi)_r) = -(|underline(E)|^2 |underline(r)|^2)/(2 mu_0 omega) Re(underline(va(k))_1) quad "et" quad mean(va(Pi)_t) = (|underline(E)|^2 |underline(t)|^2)/(2 mu_0 omega) Re(underline(va(k))_2) $
]

#question(réponse: auto)[
    En déduire l'expression de $R = -mean(Pi_r)/mean(Pi)$ et $T = mean(Pi_t)/mean(Pi)$.
][
    // Cahier : « T = |t|² Re(k₂/k₁) », qui n'est juste que si k₁ est réel ; or
    // l'énoncé le prend complexe.
    $R = |underline(r)|^2$ et $T = |underline(t)|^2 Re(underline(k)_2)/Re(underline(k)_1)$.
]
