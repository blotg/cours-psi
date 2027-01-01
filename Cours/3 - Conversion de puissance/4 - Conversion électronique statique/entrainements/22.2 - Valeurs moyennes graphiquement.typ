#import "@local/prepa:0.1.1": *
#import "schémas.typ": chronogramme

#show: entrainement.with(
    numéro: "22.2",
    titre: "Valeurs moyennes graphiquement",
    durée: 2,
)

#let temps = ((1, $alpha T$), (3, $T$))
#let graphe-u = chronogramme(
    $u(t)$, (((0, 1.4), (1, 1.4), (1, 0), (3, 0), (3, 1.4), (3.9, 1.4)),),
    y: (0, 2.2), x: temps, graduations: ((1.4, $E$),),
)
// Cahier : la graduation du bas porte « αE » ; elle est du côté négatif et le
// corrigé calcule bien avec −αE.
#let graphe-v = chronogramme(
    $v(t)$, (((0, 1.4), (1, 1.4), (1, -0.7), (3, -0.7), (3, 1.4), (3.9, 1.4)),),
    y: (-1, 2.2), x: temps, bas: -0.7, graduations: ((1.4, $(1 - alpha) E$), (-0.7, $-alpha E$)),
)
#let graphe-i = chronogramme(
    $i(t)$, (((0, 1.4), (1, 0), (3, 1.4), (3.5, 0.7)),),
    y: (0, 2.2), x: temps, graduations: ((1.4, $I$),),
)
#let graphe-j = chronogramme(
    $j(t)$, (((0, 1.4), (1, 0.7), (3, 1.4), (3.5, 1.05)),),
    y: (0, 2.2), x: temps, graduations: ((1.4, $I_1$), (0.7, $I_2$)),
)

Déterminer la valeur moyenne des signaux $T$-périodiques suivants.

#set par(justify: false)
#let cas(graphe, réponse, corrigé) = question(réponse: réponse)[#box(baseline: 100% - 1em, graphe)][#corrigé]
#grid(
    columns: (1fr, 1.35fr, 1fr, 1fr),
    column-gutter: 0.6em,
    cas(graphe-u)[$mean(u(t)) = alpha E$][
        $ mean(u(t)) & = cal(A)/T = (E alpha T)/T \ & = alpha E $
    ],
    cas(graphe-v)[$mean(v(t)) = 0$][
        $ mean(v(t)) & = ((1 - alpha) E alpha T - alpha E (T - alpha T))/T \ & = 0 $
    ],
    cas(graphe-i)[$mean(i(t)) = I/2$][
        L'aire est celle de deux triangles de hauteur $I$ et de bases $alpha T$ et $T - alpha T$ :
        $ mean(i(t)) = 1/T times (I T)/2 = I/2 $
    ],
    cas(graphe-j)[$mean(j(t)) = (I_1 + I_2)/2$][
        On ajoute à celle de deux triangles de hauteur $I_1 - I_2$ l'aire d'un rectangle de hauteur $I_2$ :
        $ mean(j(t)) & = I_2 + (I_1 - I_2)/2 \ & = (I_1 + I_2)/2 $
    ],
)
