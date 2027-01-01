#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "4.6",
    titre: "Conservation de la charge",
    durée: 2,
)

On note $rho$ la densité volumique de charge et $va(j)$ le vecteur densité volumique de courant. On rappelle les équations de Maxwell-Ampère : $rot va(B) = mu_0 va(j) + mu_0 epsilon_0 pdv(va(E), t)$, et de Maxwell-Gauss : $div va(E) = rho/epsilon_0$. On rappelle aussi le théorème de Schwarz : pour tout champ $va(A)$, on a $div (pdv(va(A), t)) = pdv((div va(A)), t)$.

#question(réponse: [$div (rot va(B)) = mu_0 div va(j) + mu_0 epsilon_0 pdv((div va(E)), t)$])[
    Développer $div (rot va(B))$ à l'aide de l'équation de Maxwell-Ampère.
][
    $ div (rot va(B)) = div (mu_0 va(j) + mu_0 epsilon_0 pdv(va(E), t)) = mu_0 div va(j) + mu_0 epsilon_0 pdv((div va(E)), t) $
]

#question(réponse: [$div (rot va(B)) = mu_0 (div va(j) + pdv(rho, t))$])[
    Exprimer $div (rot va(B))$ en injectant l'équation de Maxwell-Gauss.
][
    $ div (rot va(B)) = mu_0 div va(j) + mu_0 epsilon_0 pdv(, t) (rho/epsilon_0) = mu_0 (div va(j) + pdv(rho, t)) $
]

#question(réponse: [ⓑ])[
    On rappelle que, pour tout vecteur $va(A)$, $div (rot va(A)) = 0$. Quelle équation obtient-on ?
    #choix[$div va(j) - pdv(rho, t) = 0$][$div va(j) + pdv(rho, t) = 0$][$mu_0 div va(j) + pdv(rho, t) = 0$][$mu_0 div va(j) - pdv(rho, t) = 0$]
][
    Réponse ⓑ. Comme $div (rot va(B)) = 0$ et $mu_0 eq.not 0$, on obtient $div va(j) + pdv(rho, t) = 0$ : c'est l'équation locale de conservation de la charge.
]
