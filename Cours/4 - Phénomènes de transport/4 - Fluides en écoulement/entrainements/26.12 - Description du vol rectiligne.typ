#import "@local/prepa:0.1.1": *
#import "schémas.typ": silhouette, ε

#show: entrainement.with(
    numéro: "26.12",
    titre: "Description du vol rectiligne",
    durée: 1,
)

// Les quatre directions, comptées depuis l'horizontale.
#let (trajectoire, axe) = (12deg, 23deg)
#let aile = axe + ε

// Le dessin commun aux deux figures : l'avion, et les quatre axes.
#let axes = {
    import cetz.draw: *
    for (angle, longueur, nom) in (
        (aile, 4.9, [axe de l'aile]),
        (axe, 5.4, [axe de l'avion]),
        (trajectoire, 5.5, [trajectoire]),
        (0deg, 5.4, [horizontale]),
    ) {
        line((0, 0), (angle, longueur), stroke: 0.5pt)
        content((angle, longueur + 0.08), anchor: "west", text(8pt, nom))
    }
    silhouette(axe)
    content((-1.95, 0.12), text(8pt)[queue])
    content((-1.35, -0.82), text(8pt)[avion])
    content((-0.5, -0.62), text(8pt)[aile])
    content((1.25, 1), anchor: "south-east", text(8pt)[hélice])
}

// Figure 1 : un vecteur unitaire le long de chaque axe, tourné vers l'avion.
#let figure-1 = canvas(length: 0.8cm, {
    import cetz.draw: *
    axes
    for (i, angle) in (aile, axe, trajectoire, 0deg).enumerate(start: 1) {
        let décalage = (angle + 90deg, 0.13)
        let départ = (rel: décalage, to: (angle, 4.5))
        line(départ, (rel: (angle + 180deg, 0.75), to: départ), mark: (end: "stealth", fill: black, scale: 0.6), stroke: 1pt)
        content((rel: (angle + 90deg, 0.42), to: (angle, 4.12)), text(9pt, $va(u_#i)$))
    }
})

// Figure 2 : les quatre angles à identifier.
#let figure-2 = canvas(length: 0.8cm, {
    import cetz.draw: *
    axes
    for (nom, début, fin, rayon) in (
        ($A_1$, axe, aile, 2.6),
        ($A_2$, 0deg, axe, 2.1),
        ($A_3$, 0deg, trajectoire, 3.1),
        ($A_4$, trajectoire, aile, 3.7),
    ) {
        arc((début, rayon), start: début, stop: fin, radius: rayon, stroke: (dash: "dashed", thickness: 0.6pt))
        // Au milieu de l'arc, sauf pour A₂ et A₄ que coupe un autre axe.
        let milieu = if nom == $A_2$ { 6deg } else if nom == $A_4$ { 17.5deg } else { (début + fin) / 2 }
        content((milieu, rayon + 0.27), text(8pt, nom))
    }
})

On étudie un aéronef de masse $m$ se déplaçant en mouvement rectiligne. On définit les quatre angles suivants :
- L'angle $epsilon$ est l'angle entre la corde (c'est-à-dire l'axe de l'aile) et l'axe longitudinal de l'avion. Cet angle est constant par construction de l'avion.
- L'angle $phi$ est l'angle entre l'axe de l'avion et l'horizontale. Cet angle est appelé _assiette_. C'est un paramètre que le pilote de l'avion contrôle lors du vol.
- L'angle $alpha_0$ est l'angle que fait la trajectoire du centre d'inertie de l'avion avec le sol horizontal.
- L'angle $i$ est l'angle entre la corde et le vent relatif (vitesse de l'air par rapport à l'avion). Cet angle est appelé _incidence_.
Les questions suivantes s'appuient sur les deux figures ci-dessous :

#grid(
    columns: (1fr, 1fr),
    align: center,
    row-gutter: 0.5em,
    figure-1, figure-2,
    text(9pt)[*Figure 1* – Divers axes pour un vol rectiligne], text(9pt)[*Figure 2* – Quatre angles],
)

#question(réponse: [$va(u_3)$])[
    On considère qu'il n'y a pas de vent. Identifier, sur la figure 1, le vecteur donnant la direction du vent relatif (vitesse de l'air par rapport à l'avion).
][
    $va(u_3)$. L'air est immobile par rapport au sol, donc sa vitesse par rapport à l'avion est l'opposé de celle de l'avion, qui est portée par la trajectoire.
]

#set par(justify: false)
#grid(
    columns: (1fr,) * 4,
    column-gutter: 1em,
    question(réponse: [$A_2$])[Identifier, sur la figure 2, l'angle $phi$.][$A_2$, entre l'axe de l'avion et l'horizontale.],
    question(réponse: [$A_1$])[Identifier, sur la figure 2, l'angle $epsilon$.][$A_1$, entre l'axe de l'aile et l'axe de l'avion.],
    question(réponse: [$A_4$])[Identifier, sur la figure 2, l'angle $i$.][$A_4$, entre l'axe de l'aile et la trajectoire, qui porte le vent relatif.],
    question(réponse: [$A_3$])[Identifier, sur la figure 2, l'angle $alpha_0$.][$A_3$, entre la trajectoire et l'horizontale.],
)

#question(réponse: [$i + alpha_0 = phi + epsilon$])[
    Quelle relation lie les quatre angles $epsilon$, $phi$, $alpha_0$ et $i$ ?
][
    On écrit de deux façons l'angle entre l'axe de l'aile et l'horizontale : $i + alpha_0 = phi + epsilon$.
]
