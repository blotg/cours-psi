#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "11.4",
    titre: "Nombre de Fourier : transformation adiabatique ?",
    durée: 1,
)

#let (λ, μ, c, Δt, L) = (13, 7800, 480, 1.5e-2, 5e-3)
#let Fo = λ * Δt / (μ * c * L * L)

Le nombre de Fourier $"Fo" = (D Delta t)/L^2$ est un nombre sans dimension utilisé couramment en transfert thermique, avec $D = lambda/(mu c)$ (#unit("m^2/s")) le coefficient de diffusion thermique, $Delta t$ (#unit("s")) la durée étudiée et $L$ (#unit("m")) la longueur caractéristique d'étude. Il se définit également comme le rapport entre la durée $Delta t$ d'un processus et un temps caractéristique de diffusion (qui est le temps nécessaire au transfert thermique pour diffuser sur une distance $L$).

#question(réponse: [ⓐ])[
    Dans quel cas un processus peut-il être considéré comme adiabatique ?
    #choix[$"Fo" << 1$][$"Fo" >> 1$]
][
    Réponse ⓐ. Lorsque $"Fo" << 1$, il ne s'est pas écoulé suffisamment de temps pour que la diffusion ait eu lieu : le processus peut être considéré comme adiabatique. Lorsque $"Fo" >> 1$, la diffusion a eu le temps d'avoir lieu.
]

On considère la compression du mélange {air + carburant} dans un cylindre d'un moteur 4 temps en acier. Avec un régime moteur d'environ #quan[2000 tr/min], la durée de la compression est de #quan[1.5e-2 s]. On considère que l'épaisseur du cylindre est de #quan[5 mm]. On donne $lambda_"acier" = #quan[13 W/m/K]$, $mu_"acier" = #quan[7800 kg/m^3]$ et $c_"acier" = #quan[480 J/K/kg]$.

#question(réponse: [$"Fo" = #num(Fo, chiffres: 1)$])[
    En exploitant les données ci-dessus, calculer la valeur du nombre de Fourier.
][
    $ "Fo" = (lambda Delta t)/(mu c L^2) = (#quan[13 W/m/K] times #quan[1.5e-2 s])/(#quan[7800 kg/m^3] times #quan[480 J/K/kg] times (#quan[5e-3 m])^2) = #num(Fo, chiffres: 1) $
]

#question(réponse: [Oui])[
    L'hypothèse d'une compression adiabatique habituellement utilisée est-elle valide ?
][
    Oui, car $"Fo" << 1$ : la chaleur n'a pas le temps de traverser le cylindre pendant la compression.
]
