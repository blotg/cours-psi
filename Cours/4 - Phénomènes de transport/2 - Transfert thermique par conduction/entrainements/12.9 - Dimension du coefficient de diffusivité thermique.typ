#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.9",
    titre: "Dimension du coefficient de diffusivité thermique",
    durée: 1,
    lettres: false,
)

Dans un matériau solide de diffusivité $D$, le champ de température $T("M", t)$ en un point M à un instant $t$ vérifie l'équation de la diffusion thermique $pdv(T, t) = D Delta T$.

#question(réponse: [$[D] = upright(L)^2 dot upright(T)^(-1)$])[
    Quelle est la dimension physique de $D$ ?
][
    Le laplacien est une dérivée seconde par rapport à l'espace : $[T]/upright(T) = [D] [T]/upright(L)^2$, où $[T]$ est la dimension de la température et $upright(T)$ celle d'une durée. Donc $[D] = upright(L)^2 dot upright(T)^(-1)$.
]
