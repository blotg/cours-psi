#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.16",
    titre: "Propagation diffusive",
    durée: 2,
)

On envisage la propagation d'une onde électromagnétique dans un conducteur de conductivité $gamma$. On donne les équations de Maxwell aux fréquences usuelles :
// Cahier : « Maxwell-Thompson ».
#align(center, table(
    columns: 4,
    align: center + horizon,
    stroke: 0.5pt + luma(50%),
    inset: 0.45em,
    [Maxwell-Gauss (MG)], [Maxwell-Thomson (M$Phi$)], [Maxwell-Faraday (MF)], [Maxwell-Ampère (MA)],
    $div va(E) = 0$, $div va(B) = 0$, $rot va(E) = -pdv(va(B), t)$, $rot va(B) = mu_0 gamma va(E)$,
))
L'analyse vectorielle stipule que $rot(rot va(E)) = grad(div va(E)) - va(Delta) va(E)$.

#question(réponse: [$rot(rot va(E)) = -va(Delta) va(E)$])[
    Simplifier cette relation en injectant (MG).
][
    Comme $div va(E) = 0$, on a $rot(rot va(E)) = -va(Delta) va(E)$.
]

Le théorème de Schwarz assure que $rot(pdv(va(B), t)) = pdv(, t) (rot va(B))$.

#question(réponse: [$rot(rot va(E)) = -mu_0 gamma pdv(va(E), t)$])[
    Exploiter (MF) et (MA) pour exprimer $rot(rot va(E))$.
][
    $ rot(rot va(E)) = -rot(pdv(va(B), t)) = -pdv(, t) (rot va(B)) = -pdv(, t) (mu_0 gamma va(E)) = -mu_0 gamma pdv(va(E), t) $
]

#question(réponse: [$va(Delta) va(E) = mu_0 gamma pdv(va(E), t)$])[
    En déduire l'équation d'onde électrique dans le conducteur.
][
    En combinant les deux réponses précédentes, on obtient une équation de diffusion : $va(Delta) va(E) = mu_0 gamma pdv(va(E), t)$.
]
