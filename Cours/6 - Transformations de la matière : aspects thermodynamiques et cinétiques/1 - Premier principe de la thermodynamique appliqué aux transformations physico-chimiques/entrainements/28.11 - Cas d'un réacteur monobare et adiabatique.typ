#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.11",
    titre: "Cas d'un réacteur monobare et adiabatique",
    durée: 3,
)

// Une proposition trop longue pour la ligne : la suite s'aligne sur le début du
// texte, et non sous la lettre.
#let sur-deux-lignes(corps) = box(width: 1fr, corps)

#let cycle = canvas(length: 0.8cm, {
    import cetz.draw: *
    let état(position, nom, ..lignes) = content(
        position,
        box(stroke: 0.6pt, radius: 3pt, inset: 0.5em, align(center, lignes.pos().join(linebreak()))),
        name: nom,
        padding: 0.05,
    )
    état((0, 3.1), "initial", $ce("C2H5OH(l)") : n_0$, $ce("O2(g)") : 3 n_0$, $T = T_i = #quan[25 °C]$)
    état((5.4, 3.1), "final", $ce("H2O(g)") : 3 n_0$, $ce("CO2(g)") : 2 n_0$, $T = T_f$)
    état((2.7, 0), "intermédiaire", $ce("H2O(g)") : 3 n_0$, $ce("CO2(g)") : 2 n_0$, $T = T_i$)
    let flèche = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line("initial", "final", ..flèche)
    line((0.3, 2.22), (1.9, 0.9), ..flèche)
    line((3.5, 0.9), (5.1, 2.22), ..flèche)
    content((2.85, 3.4), $Delta H$)
    content((1.45, 1.8))[(1)]
    content((3.95, 1.8))[(2)]
})

On considère la combustion de l'éthanol #ce("C2H5OH(l)"), supposée adiabatique et monobare, dont l'équation de réaction est $ce("C2H5OH(l)") + 3 thin ce("O2(g)") -> 3 thin ce("H2O(g)") + 2 thin ce("CO2(g)")$. L'éthanol et le dioxygène sont introduits en proportions stœchiométriques. On note $n_0$ la quantité de matière initiale en éthanol. L'enthalpie standard de la réaction à #quan[298 K] vaut $Delta_r H^circ = #quan[-1236 kJ/mol]$. Quelques capacités thermiques molaires standard, supposées indépendantes de la température, sont données ci-dessous.

#align(center, table(
    columns: 5,
    align: center + horizon,
    stroke: 0.5pt + luma(50%),
    inset: 0.45em,
    [], ce("C2H5OH(l)"), ce("O2(g)"), ce("CO2(g)"), ce("H2O(g)"),
    [$C_(P,m)^circ$ (#unit("J/K/mol"))], num("111"), num("29.9"), num("37.1"), num("33.6"),
))

#question(réponse: [ⓒ et ⓓ])[
    Parmi les affirmations, indiquer celles qui sont correctes.
    #choix(colonnes: 1)[Lors d'une transformation monobare, la pression du système est constante à tout instant.][Lors d'une transformation adiabatique, la température du système est constante à tout instant.][Lors d'une transformation adiabatique, le système n'échange pas de chaleur.][#sur-deux-lignes[Pour une transformation adiabatique et monobare sans travail autre que celui des forces de pression, la variation d'enthalpie du système est nulle : $Delta H = 0$.]]
][
    // Cahier : « lors d'une transformation monobare, la pression initiale du
    // système est égale à la pression finale », ce qui n'est pas la définition.
    Réponses ⓒ et ⓓ. Lors d'une transformation monobare, c'est la pression extérieure qui est constante : celle du système peut varier pendant la transformation, donc ⓐ est fausse. Lors d'une transformation adiabatique, le système n'échange pas de chaleur, mais sa température peut varier : ⓑ est fausse et ⓒ est exacte. Enfin, entre deux états d'équilibre d'une transformation monobare, $Delta H = Q = 0$ : ⓓ est exacte.
]

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        #question(réponse: [Étape (1) : $Delta H_"chi"$ ; étape (2) : $Delta H_"phy"$])[
            On décompose la transformation précédente en deux étapes :
            - une étape chimique isobare et isotherme d'avancement $xi$ dont la variation d'enthalpie est notée $Delta H_"chi"$ ;
            - une étape physique isobare et isoavancement durant laquelle la température varie et dont la variation d'enthalpie est notée $Delta H_"phy"$.
            Attribuer les variations d'enthalpie $Delta H_"chi"$ et $Delta H_"phy"$ aux étapes (1) et (2) du schéma ci-contre.
        ][
            L'étape (1) fait passer des réactifs aux produits sans variation de température : sa variation d'enthalpie est $Delta H_"chi"$. L'étape (2) fait passer la température de $T_i$ à $T_f$ sans modifier l'avancement : sa variation d'enthalpie est $Delta H_"phy"$.
        ]

        #question(réponse: [$Delta H_"chi" = n_0 Delta_r H^circ$])[
            Exprimer $Delta H_"chi"$ en fonction de l'enthalpie standard de réaction $Delta_r H^circ$ et de $n_0$. On pourra s'aider d'une analyse dimensionnelle.
        ][
            L'éthanol est entièrement consommé, donc $xi = n_0$ et $Delta H_"chi" = n_0 Delta_r H^circ$.
        ]
    ],
    cycle,
)

#question(réponse: [$Delta H_"phy" = (3 C_(P,m)^circ (ce("H2O(g)")) + 2 C_(P,m)^circ (ce("CO2(g)"))) n_0 (T_f - T_i)$])[
    Exprimer $Delta H_"phy"$ en fonction de $T_i$, $T_f$, $n_0$ et des capacités thermiques molaires $C_(P,m)^circ$.
][
    Seuls les produits sont chauffés :
    $ Delta H_"phy" = integral_(T_i)^(T_f) C_P dd(T) = (3 C_(P,m)^circ (ce("H2O(g)")) + 2 C_(P,m)^circ (ce("CO2(g)"))) n_0 (T_f - T_i) $
]

#question(réponse: [$Delta H = Delta H_"phy" + Delta H_"chi"$])[
    Établir la relation entre $Delta H$, $Delta H_"phy"$ et $Delta H_"chi"$.
][
    L'enthalpie est une fonction d'état : $Delta H = Delta H_"phy" + Delta H_"chi"$.
]

#question(réponse: [$T_f = #quan[7088 °C]$])[
    Exprimer puis calculer $T_f$ en #unit("°C").
][
    La transformation est adiabatique et monobare, donc $Delta H = 0$, soit $Delta H_"phy" = -Delta H_"chi"$. On en déduit
    $ T_f = T_i - (Delta_r H^circ)/(3 C_(P,m)^circ (ce("H2O(g)")) + 2 C_(P,m)^circ (ce("CO2(g)"))) = 25 + #num("1236e3")/(3 times #num("33.6") + 2 times #num("37.1")) = #quan[7088 °C] $
    La température réelle est bien plus basse : les capacités thermiques augmentent avec la température, et les produits se dissocient en partie.
]
