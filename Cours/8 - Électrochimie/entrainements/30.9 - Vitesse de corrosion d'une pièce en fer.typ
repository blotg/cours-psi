#import "@local/prepa:0.1.1": *
#import "schémas.typ": haute

#show: entrainement.with(
    numéro: "30.9",
    titre: "Vitesse de corrosion d'une pièce en fer",
    durée: 3,
)

Une pièce en fer de masse $m_0$ à l'instant initial se corrode en présence de dioxygène pour former de l'hydroxyde de fer #ce("Fe(OH)2") suivant la réaction $ce("Fe") + 1/2 ce("O2") + ce("H2O") = ce("Fe(OH)2")$.

Le courant de corrosion est défini par $i_c = alpha cal(F) dv(xi, t) > 0$, où $alpha$ est la variation du nombre d'oxydation du fer lors de la réaction (égal au nombre d'électrons échangés) et $xi$ l'avancement de la réaction. On cherche à le relier à la variation de la masse de la pièce de fer $dv(m, t)$.

#question(réponse: [$alpha = 2$])[
    Déterminer la valeur de $alpha$.
][
    Le nombre d'oxydation du fer est nul dans #ce("Fe") et vaut $+"II"$ dans l'hydroxyde #ce("Fe(OH)2"), donc $alpha = 2$.
]

#question(réponse: [$dv(m, t) = -M_ce("Fe") dv(xi, t)$])[
    Exprimer $dv(m, t)$ en fonction de $dv(xi, t)$ et de la masse molaire du fer.
][
    À l'instant $t$, il reste $n(ce("Fe")) = m_0/M_ce("Fe") - xi$ moles de fer, donc $m(t) = m_0 - M_ce("Fe") xi$. Ainsi, $dv(m, t) = -M_ce("Fe") dv(xi, t)$.
]

#question(réponse: [ⓓ])[
    En déduire la relation entre le courant de corrosion $i_c$ et $dv(m, t)$.
    #choix[#haute($display(i_c = -(2 M_ce("Fe"))/cal(F) dv(m, t))$)][#haute($display(i_c = -M_ce("Fe")/(2 cal(F)) dv(m, t))$)][#haute($display(i_c = -cal(F)/(2 M_ce("Fe")) dv(m, t))$)][#haute($display(i_c = -(2 cal(F))/M_ce("Fe") dv(m, t))$)]
][
    Réponse ⓓ. $i_c = 2 cal(F) dv(xi, t)$ avec $dv(xi, t) = -1/M_ce("Fe") dv(m, t)$. On vérifie que $i_c > 0$ quand la masse diminue.
]
