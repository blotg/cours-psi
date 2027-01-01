#import "@local/prepa:0.1.1": *
#import "schémas.typ": comparateur-hystérésis

#show: entrainement.with(
    numéro: "17.4",
    titre: "Stabilité de l'ALI d'un comparateur à hystérésis",
    durée: 3,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On rappelle, pour les besoins de l'exercice, la fonction de transfert entre le potentiel de sortie $underline(s)$ et l'entrée différentielle $underline(v_+) - underline(v_-)$ de l'ALI :
        $ underline(mu) = underline(s)/(underline(v_+) - underline(v_-)) = mu_0/(1 + j omega tau) $

        #question(réponse: [ⓐ])[
            À l'aide d'une loi des nœuds appliquée à l'entrée non-inverseuse, déterminer laquelle de ces relations est valide.
            #choix[$(v_+ - e)/R + (v_+ - s)/R' = 0$][$e = s$][$e/R + s/R' = 0$]
        ][
            Réponse ⓐ. Le courant entrant dans l'entrée non-inverseuse est nul : on applique la loi des nœuds et la loi d'Ohm.
        ]
    ],
    comparateur-hystérésis(),
)

#question(réponse: [$display(epsilon = (R' e + R s)/(R + R'))$])[
    Exprimer l'entrée différentielle $epsilon = v_+ - v_-$.
][
    On isole $v_+$ dans la relation précédente. L'entrée inverseuse est à la masse, donc $display(epsilon = v_+ = (R' e + R s)/(R + R'))$.
]

#question(réponse: [$dv(s, t) + (R + R' - mu_0 R)/(R + R') s/tau = mu_0 R'/(R + R') e/tau$])[
    Établir l'équation différentielle reliant $s$ à $e$ en régime linéaire.
][
    La fonction de transfert de l'ALI donne $display((1 + j omega tau) underline(s) = mu_0 (R' underline(e) + R underline(s))/(R + R'))$. On regroupe les termes en $underline(s)$, on passe dans le domaine temporel et on divise par $tau$ :
    $ dv(s, t) + (R + R' - mu_0 R)/(R + R') s/tau = mu_0 R'/(R + R') e/tau $
]

#question(réponse: [Non])[
    Cet ALI peut-il fonctionner en régime linéaire ?
][
    Non. Le gain statique $mu_0$ est très grand, donc $R + R' - mu_0 R < 0$ : les coefficients de l'équation homogène sont de signes contraires. Le système est instable et l'ALI fonctionne en régime saturé.
]
