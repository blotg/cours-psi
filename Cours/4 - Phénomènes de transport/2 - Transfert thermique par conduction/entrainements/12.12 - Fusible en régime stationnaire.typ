#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.12",
    titre: "Fusible en régime stationnaire",
    durée: 4,
)

Un câble métallique cylindrique d'axe $(O x)$, de rayon $a$, de section $S = pi a^2$, de longueur $L$, de conductivité thermique $lambda$ et de conductivité électrique $gamma$, est parcouru par un courant électrique d'intensité $I$ stationnaire. Les deux extrémités en #box($x = plus.minus L/2$) sont maintenues à la même température $T_0$.

Lorsque ce câble est latéralement calorifugé, la température $T(x)$ à l'abscisse $x$ vérifie, en régime stationnaire, l'équation différentielle :
$ dv(T, x, 2) = -I^2/(lambda gamma S^2) $

#question(réponse: [$T(x) = T_0 + I^2/(2 lambda gamma S^2) ((L/2)^2 - x^2)$])[
    Exprimer le profil de température $T(x)$ dans le câble.
][
    On intègre deux fois : $T(x) = -I^2/(lambda gamma S^2) x^2/2 + A x + B$. Les conditions aux limites $T(plus.minus L/2) = T_0$ donnent $A = 0$ (le profil est symétrique par rapport au plan $x = 0$) et $B = T_0 + I^2/(lambda gamma S^2) L^2/8$, donc
    $ T(x) = T_0 + I^2/(2 lambda gamma S^2) ((L/2)^2 - x^2) $
]

#grid(
    columns: (1.2fr, 1fr),
    column-gutter: 1em,
    grid.cell(breakable: false, question(réponse: [$x = 0$])[Quelle est l'abscisse du lieu où la température est extrémale ?][
        $dv(T, x) = -I^2/(lambda gamma S^2) x$ s'annule en $x = 0$, au milieu du câble. La température y est maximale.
    ]),
    grid.cell(breakable: false, question(réponse: auto)[Donner l'expression de cette température extrémale.][
        $ T(0) = T_0 + (I^2 L^2)/(8 lambda gamma S^2) $
    ]),
)

On note $va(j)_"th" (x)$ le vecteur densité de courant thermique de conduction à l'abscisse $x$.

// Cahier : la dérivée en +L/2 était notée comme la dérivée en −L/2.
#question(réponse: [ⓑ et ⓒ])[
    Quelles propositions sont vraies ?
    #choix[$va(j)_"th" (-L/2) dot ex > 0$][$va(j)_"th" (-L/2) dot ex < 0$][$va(j)_"th" (L/2) dot ex > 0$][$va(j)_"th" (L/2) dot ex < 0$]
][
    Réponses ⓑ et ⓒ. $va(j)_"th" dot ex = -lambda dv(T, x)$, avec $dv(T, x) > 0$ en $x = -L/2$ et $dv(T, x) < 0$ en $x = L/2$. La chaleur va du milieu du câble, le plus chaud, vers les deux extrémités.
]
