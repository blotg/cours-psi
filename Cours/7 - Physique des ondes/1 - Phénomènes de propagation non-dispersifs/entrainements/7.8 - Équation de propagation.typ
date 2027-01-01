#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "7.8",
    titre: "Équation de propagation",
    durée: 2,
)

On cherche dans cet entrainement à démontrer l'équation de propagation des ondes électromagnétiques dans le vide. On rappelle pour cela les équations de Maxwell dans un espace vide de charges et de courants et la formule du double rotationnel d'un vecteur $va(A)$ :
$ div va(E) = 0 quad div va(B) = 0 quad rot va(E) = -pdv(va(B), t) quad rot va(B) = mu_0 epsilon_0 pdv(va(E), t) quad "et" quad rot(rot va(A)) = grad(div va(A)) - va(Delta) va(A) $

#question(réponse: [ⓒ])[
    En utilisant l'équation de Maxwell-Faraday puis celle de Maxwell-Ampère, on montre que $rot(rot va(E)) = alpha pdv(va(E), t, 2)$. Quelle est l'expression de $alpha$ ?
    #choix[$alpha = mu_0 epsilon_0$][$alpha = 1/(mu_0 epsilon_0)$][$alpha = -mu_0 epsilon_0$]
][
    Réponse ⓒ. On applique le rotationnel à l'équation de Maxwell-Faraday :
    $ rot(rot va(E)) = -pdv(, t) (rot va(B)) = -pdv(, t) (mu_0 epsilon_0 pdv(va(E), t)) = -mu_0 epsilon_0 pdv(va(E), t, 2) $
]

#question(réponse: [$rot(rot va(E)) = -va(Delta) va(E)$])[
    En utilisant l'équation de Maxwell-Gauss et la formule du double rotationnel, établir une seconde expression de $rot(rot va(E))$.
][
    $rot(rot va(E)) = grad(div va(E)) - va(Delta) va(E)$. Or $div va(E) = 0$ dans le vide, donc $rot(rot va(E)) = -va(Delta) va(E)$.
]

#question(réponse: [$c = 1/sqrt(mu_0 epsilon_0)$])[
    En égalisant les expressions de $rot(rot va(E))$ obtenues aux questions précédentes, on obtient l'équation de d'Alembert $va(Delta) va(E) = 1/c^2 pdv(va(E), t, 2)$. Exprimer $c$ en fonction de $epsilon_0$ et $mu_0$.
][
    $-va(Delta) va(E) = -mu_0 epsilon_0 pdv(va(E), t, 2)$, donc $1/c^2 = mu_0 epsilon_0$ et $c = 1/sqrt(mu_0 epsilon_0)$.
]
