#import "@local/prepa:0.1.1": *
#import "schémas.typ": silhouette

#show: entrainement.with(
    numéro: "26.13",
    titre: "Un avion",
    durée: 3,
)

// Cahier : l'axe de l'avion et le vecteur e y sont inclinés de 2° alors que
// e_⊥ est vertical. Le vol étant en palier, e est horizontal.
#let avion = canvas(length: 0.8cm, {
    import cetz.draw: *
    let rouge = rgb("#d81e05")
    let force = (mark: (end: "stealth", fill: rouge, scale: 0.6), stroke: 0.8pt + rouge)
    let vecteur = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.8pt)
    line((0, 0), (0, 1.1), ..force)
    line((0, 0), (0, -1.1), ..force)
    line((-1.5, 0), (-2.5, 0), ..force)
    line((1.5, 0), (2.5, 0), ..force)
    silhouette(0deg)
    content((0, 1.4), text(rouge, $va(F)_"p"$))
    content((0, -1.4), text(rouge, $va(P)$))
    content((-2.3, -0.4), text(rouge, $va(F)_"t"$))
    content((2.3, -0.4), text(rouge, $va(F)_"m"$))
    line((1.9, 0.75), (1.9, 1.65), ..vecteur)
    line((1.9, 0.75), (1, 0.75), ..vecteur)
    content((2.33, 1.5), $va(e)_perp$)
    content((0.9, 1.08), $va(e)$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie un aéronef équipé d'un moteur à hélice, autrement dit un avion. L'avion est soumis à quatre forces :
        - La force motrice $va(F)_"m" = -F_"m" va(e)$, due à l'hélice, qui est colinéaire à l'axe longitudinal de l'avion.
        - Le poids $va(P) = m va(g)$.
        - La force de portance $va(F)_"p" = 1/2 mu S C_"p" v^2 va(e)_perp$, où $mu$ est la masse volumique de l'air au repos, $S$ est la surface alaire, $C_"p"$ est le coefficient de portance, $v$ est la norme de la vitesse du vent relatif et $va(e)_perp$ le vecteur unitaire qui correspond à une direction perpendiculaire au vent relatif.
    ],
    avion,
)
- La force de trainée $va(F)_"t" = 1/2 mu S C_"t" v^2 va(e)$, où $mu$ est la masse volumique de l'air au repos, $S$ est la surface alaire, $C_"t"$ est le coefficient de trainée, $v$ est la norme de la vitesse du vent relatif et $va(e)$ le vecteur unitaire qui correspond à la direction du vent relatif.
On considère un vol en palier (c'est-à-dire à altitude constante), dans une atmosphère globalement au repos (c'est-à-dire sans vent).

#question(réponse: [$va(F)_"p" + va(F)_"t" + va(P) + va(F)_"m" = va(0)$])[
    Donner l'équation reliant les quatre forces qui s'exercent sur l'avion, lors de ce vol en mouvement rectiligne uniforme.
][
    L'accélération est nulle, donc la loi de la quantité de mouvement donne $va(F)_"p" + va(F)_"t" + va(P) + va(F)_"m" = va(0)$.
]

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$1/2 mu S C_"p" v^2 = m g$])[Quelle relation lie $C_"p"$ et $m g$ ?][
        On projette selon l'axe vertical : $1/2 mu S C_"p" v^2 = m g$.
    ],
    question(réponse: [$1/2 mu S C_"t" v^2 = F_"m"$])[Quelle relation lie $C_"t"$ et $F_"m"$ ?][
        On projette selon l'axe horizontal : $1/2 mu S C_"t" v^2 = F_"m"$.
    ],
)
