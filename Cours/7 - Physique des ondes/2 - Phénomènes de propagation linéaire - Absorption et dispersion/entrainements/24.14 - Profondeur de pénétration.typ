#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.14",
    titre: "Profondeur de pénétration",
    durée: 1,
)

On envisage la propagation d'une onde électromagnétique de pulsation $omega$ dans un milieu conducteur de conductivité $gamma$. Cette onde ne peut pénétrer le conducteur que sur une profondeur caractéristique $delta$, appelée _profondeur de peau_, qui dépend de $gamma$, $omega = 2 pi f$ et de la perméabilité magnétique du vide $mu_0 = 4 pi times 10^(-7) #unit("H/m")$.

#question(réponse: [ⓑ])[
    Identifier l'expression de $delta$ par analyse dimensionnelle.
    #choix[$delta = sqrt((mu_0 gamma omega)/2)$][$delta = sqrt(2/(mu_0 gamma omega))$][$delta = 2/(mu_0 gamma omega)$][$delta = sqrt((2 gamma)/(mu_0 omega))$][$delta = (gamma omega)/(2 mu_0)$][$delta = (2 omega)/(mu_0 gamma)$]
][
    Réponse ⓑ. Dans un conducteur, l'équation de propagation est une équation de diffusion, dont le coefficient de diffusion est $1/(mu_0 gamma)$. Il s'exprime en #unit("m^2/s"), donc $1/(mu_0 gamma omega)$ est homogène au carré d'une longueur.
]

#let (γ, f) = (5.96e7, 50)
#question(réponse: [$delta = #qty(calc.sqrt(2 / (4e-7 * calc.pi * γ * 2 * calc.pi * f)) * 1e3, "mm", chiffres: 2)$])[
    Calculer $delta$ pour du cuivre ($gamma = #quan[5.96e7 S/m]$, $f = #quan[50 Hz]$).
][
    $ delta = sqrt(2/(4 pi times 10^(-7) times #num("5.96e7") times 2 pi times 50)) = #qty(calc.sqrt(2 / (4e-7 * calc.pi * γ * 2 * calc.pi * f)) * 1e3, "mm", chiffres: 2) $
]
