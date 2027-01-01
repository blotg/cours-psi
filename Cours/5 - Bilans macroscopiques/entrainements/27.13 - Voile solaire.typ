#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "27.13",
    titre: "Voile solaire",
    durée: 2,
)

On considère une sonde spatiale disposant d'une voile réfléchissante et rigide de surface $S$. Un flux de photons de densité volumique $n$ arrive en incidence normale sur la voile à une célérité $c$ selon le vecteur $ex$. La quantité de mouvement d'un photon est donnée par $h/lambda$ avec $h$ la constante de Planck et $lambda$ la longueur d'onde.

#question(réponse: [$S c dd(t)$])[
    Donner l'expression du volume dans lequel sont contenus les photons incidents sur la voile pendant une durée infinitésimale $dd(t)$ dans le référentiel $cal(R)$ de la voile.
][
    Les photons parcourent la distance $c dd(t)$ pendant $dd(t)$ : ils sont contenus dans un cylindre de base $S$ et de hauteur $c dd(t)$, de volume $S c dd(t)$.
]

#question(réponse: [$va(p)(t) = h/lambda n S c dd(t) ex$])[
    Exprimer la quantité de mouvement $va(p)(t)$ de ces photons incidents.
][
    Il y a $n S c dd(t)$ photons dans ce volume, chacun de quantité de mouvement $h/lambda ex$ : $va(p)(t) = h/lambda n S c dd(t) ex$.
]

#question(réponse: [$va(p)(t + dd(t)) = -h/lambda n S c dd(t) ex$])[
    Exprimer la quantité de mouvement $va(p)(t + dd(t))$ des mêmes photons après avoir heurté la voile.
][
    Les photons sont réfléchis, donc repartent en sens inverse : $va(p)(t + dd(t)) = -h/lambda n S c dd(t) ex$.
]

// Cahier : la deuxième force est aussi notée « voile → photons », au lieu de
// « photons → voile ».
#question(réponse: [$va(F)_("photons" -> "voile") = 2 h/lambda n S c ex$])[
    Par application du théorème de la quantité de mouvement $dv(va(p), t) = sum va(F)_"ext"$, en déduire la force exercée par les photons sur la voile.
][
    La voile exerce sur les photons la force
    $ va(F)_("voile" -> "photons") = (va(p)(t + dd(t)) - va(p)(t))/dd(t) = -2 h/lambda n S c ex $
    D'après le principe des actions réciproques, $va(F)_("photons" -> "voile") = 2 h/lambda n S c ex$.
]
