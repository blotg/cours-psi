#import "@local/prepa:0.1.1": *
#import "schémas.typ": chronogramme, comparateur-hystérésis, créneau, légende

#show: entrainement.with(
    numéro: "17.9",
    titre: "Étude expérimentale du comparateur à hystérésis",
    durée: 2,
    sans-calculatrice: true,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère un montage comparateur à hystérésis dont le circuit est donné ci-contre. On rappelle que l'ALI bascule d'une saturation à l'autre lorsque la tension d'entrée atteint une valeur limite $plus.minus V_"lim"$ telle que :
        $ V_"lim" = R/R' V_"sat" $
        où $V_"sat"$ est la tension de saturation positive de l'ALI. On connait $R = #quan[100 Ω]$ et on cherche à mesurer la valeur de $R'$.
    ],
    comparateur-hystérésis(),
)

// Les acquisitions, en carreaux : le basculement a lieu pour e = ± 1/3 de carreau.
#let écran(e, s) = block(breakable: false, align(center, stack(
    spacing: 0.3em,
    légende($s(t)$, $e(t)$),
    chronogramme(
        plein: e,
        interrompu: s,
        domaine: (-3, 3),
        haut: 1.5,
        x: 0.95cm,
        y: 0.95cm,
        grille: true,
    ),
)))

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Une première acquisition donne le chronogramme ci-contre :
        - Échelle verticale : pour $e(t)$, 1 carreau $<->$ #quan[5 V] ; pour $s(t)$, 1 carreau $<->$ #quan[15 V].
        - Échelle horizontale : 1 carreau $<->$ #quan[10 us].

        #question(réponse: [$V_"sat" = #quan[15 V]$])[Quelle est la valeur de la tension de saturation de l'ALI ?][
            La tension $s$ (en pointillés) a une amplitude de 1 carreau, donc $V_"sat" = #quan[15 V]$.
        ]

        // Cahier : la table des réponses donne 2 V, le corrigé 1,7 V.
        #question(réponse: [$V_"lim" = #qty(5 / 3, "V", chiffres: 2)$])[Pour quelle valeur de la tension d'entrée l'état de saturation bascule-t-il ?][
            Quand $s$ bascule, $abs(e)$ vaut $2/6 = 1/3$ de carreau, donc $V_"lim" = 1/3 times #quan[5 V] = #qty(5 / 3, "V", chiffres: 2)$.
        ]

        #question(réponse: [$R' = #quan[900 Ω]$])[En déduire la valeur de $R'$.][
            $ R' = V_"sat"/V_"lim" R = 15/(5 slash 3) times #quan[100 Ω] = #quan[900 Ω] $
        ]
    ],
    écran(
        t => 1.3 * calc.sin(calc.pi * (t + 1 / 3)),
        créneau(-1, (-2.25, -1.25, -0.25, 0.75, 1.75, 2.75), domaine: (-3, 3)),
    ),
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Une deuxième acquisition donne le chronogramme ci-contre :
        - Échelle verticale : pour $e(t)$, 1 carreau $<->$ #quan[1 V] ; pour $s(t)$, 1 carreau $<->$ #quan[15 V].
        - Échelle horizontale : 1 carreau $<->$ #quan[10 us].

        #question(réponse: [ⓒ])[
            Pourquoi l'ALI reste-t-il bloqué en saturation haute ?
            #choix(colonnes: 1)[La tension d'entrée n'atteint jamais la valeur $plus.minus V_"sat"$.][La tension d'entrée n'est pas suffisante pour saturer en courant de sortie.][La tension d'entrée n'atteint jamais la valeur $plus.minus V_"lim"$.]
        ][
            Réponse ⓒ. $V_"lim" = #qty(5 / 3, "V", chiffres: 2)$ correspond à #num(5 / 3, chiffres: 2) carreau avec cette échelle. L'amplitude de $e$ est plus faible, donc la tension de bascule n'est jamais atteinte.
        ]
    ],
    écran(t => 1.15 * calc.cos(calc.pi * t), créneau(1, (), domaine: (-3, 3))),
)
