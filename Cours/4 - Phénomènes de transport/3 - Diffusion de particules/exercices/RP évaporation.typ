#import "@local/prepa:0.1.1": *

#show: exercice.with(
    titre: "Flaque d'eau",
    ouvert: true,
)

Après la pluie, une flaque d'eau reste sur un sol imperméable, à l'ombre. Un vent léger souffle et la température est de #quan[20 °C].

Au contact de l'eau, l'air est freiné. Dans une couche d'air d'épaisseur $delta$, appelée couche limite, on considère que la vapeur d'eau n'est transportée verticalement que par diffusion. Au-dessus, le vent renouvelle l'air. Si la flaque a une longueur $L$ et si le vent a une vitesse $U$, l'ordre de grandeur de cette épaisseur est
$ delta tilde sqrt((nu L)/U) $
où $nu = #quan[1.5e-5 m^2/s]$ est la viscosité cinématique de l'air.

Données :
- Pression de vapeur saturante de l'eau à #quan[20 °C] : $P_"sat" = #quan[2.3e3 Pa]$
- Coefficient de diffusion de la vapeur d'eau dans l'air : $D = #quan[2.5e-5 m^2/s]$
- Masse molaire de l'eau : $M = #quan[18 g/mol]$
- Masse volumique de l'eau liquide : $mu = #quan[1.0e3 kg/m^3]$
- Constante des gaz parfaits : $R = #quan[8.31 J/K/mol]$
- L'humidité relative de l'air est le rapport entre la pression partielle de la vapeur d'eau et $P_"sat"$.

#question(
    coups-de-pouce: (
        "Juste au-dessus de la surface de l'eau, l'air est saturé en vapeur d'eau. Que vaut la densité particulaire de la vapeur à cet endroit ? Et en haut de la couche limite ?",
        "Supposer que la vapeur diffuse en régime stationnaire dans la couche limite.",
        "Relier la baisse du niveau de l'eau au vecteur densité de courant de particules.",
    ),
)[
    En combien de temps la flaque sèche-t-elle ?
][
    #let long = 1.0
    #let vent = 1.0
    #let prof = 2e-3
    #let hum = 0.5
    #let ep = calc.sqrt(1.5e-5 * long / vent)
    #let D-vap = 2.5e-5
    #let durée = 1e3 * prof * 8.31 * 293 * ep / (18e-3 * D-vap * 2.3e3 * (1 - hum))
    *Modélisation.* On estime la longueur de la flaque à $L = #quan[1 m]$, sa profondeur à $e = #quan[2 mm]$, la vitesse du vent au ras du sol à $U = #quan[1 m/s]$ et l'humidité relative de l'air à $h = #num("0.5")$. On suppose que :
    - l'air est saturé en vapeur au contact de l'eau et a l'humidité de l'air ambiant en haut de la couche limite ;
    - la température est uniforme et vaut $T = #quan[293 K]$ ;
    - le régime est stationnaire dans la couche limite.

    L'épaisseur de la couche limite est $delta tilde sqrt((nu L)/U) = #qty(ep * 1e3, "mm", chiffres: 1)$.

    *Diffusion de la vapeur.* La vapeur est un gaz parfait, donc sa densité particulaire est $n = (P Na)/(R T)$, où $P$ est sa pression partielle. Elle vaut $n_"sat" = (P_"sat" Na)/(R T)$ au contact de l'eau et $h n_"sat"$ en haut de la couche limite.

    On note $z$ l'altitude au-dessus de l'eau. En régime stationnaire et sans terme source, l'équation de diffusion donne $dv(n, z, 2) = 0$, donc $n$ est une fonction affine de $z$. D'après la loi de Fick,
    $
        j_N = -D dv(n, z) = D (n_"sat" - h n_"sat")/delta = (D Na P_"sat" (1-h))/(R T delta)
    $

    *Séchage de la flaque.* La flaque, de surface $S$, a une masse $mu S e$. Elle est sèche lorsque toute cette masse s'est échappée sous forme de vapeur :
    $
        mu S e = M/Na j_N S t_f
    $
    La surface se simplifie :
    $
        t_f = (mu e R T delta)/(M D P_"sat" (1-h)) = #qty(durée, "s", chiffres: 2)
    $
    soit environ #calc.round(durée / 3600) heures.

    *Vérification.* Comme pour la diffusion thermique (chapitre « Transfert thermique par conduction »), la durée caractéristique de diffusion à travers la couche limite est $delta^2/D = #qty(ep * ep / D-vap, "s", chiffres: 1)$, très inférieure à $t_f$ : l'hypothèse du régime stationnaire est justifiée.

    *Commentaire.* Plus le vent est fort, plus la couche limite est fine et plus la flaque sèche vite. Elle sèche aussi plus vite si l'air est sec. En réalité, l'évaporation refroidit l'eau, ce qui diminue $P_"sat"$ et ralentit le séchage. Au soleil, au contraire, l'eau se réchauffe et le séchage est plus rapide.
]
