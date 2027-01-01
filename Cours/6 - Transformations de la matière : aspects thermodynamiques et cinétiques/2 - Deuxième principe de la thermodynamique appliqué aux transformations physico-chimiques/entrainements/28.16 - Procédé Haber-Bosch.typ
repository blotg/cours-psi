#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.16",
    titre: "Procédé Haber-Bosch",
    durée: 3,
)

// Cahier : S°_m donnée en « J·K⁻¹·mol ».
#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Le procédé Haber-Bosch est un procédé chimique en phase gazeuse qui permet la synthèse de l'ammoniac #ce("NH3(g)") à partir de diazote #ce("N2(g)") et de dihydrogène #ce("H2(g)"), en présence d'un catalyseur :
        $ ce("N2(g)") + 3 thin ce("H2(g)") = 2 thin ce("NH3(g)") $
    ],
    table(
        columns: 4,
        align: center + horizon,
        stroke: 0.5pt + luma(50%),
        inset: 0.45em,
        [], ce("N2(g)"), ce("H2(g)"), ce("NH3(g)"),
        [$Delta_f H^circ$ (#unit("kJ/mol"))], num("0"), num("0"), num("-46"),
        [$S_m^circ$ (#unit("J/K/mol"))], num("190"), num("130"), num("192"),
    ),
)
Les grandeurs du tableau sont données à #quan[298 K].

#question(réponse: [$Delta_r H^circ = #quan[-92 kJ/mol]$])[
    Calculer à #quan[298 K] l'enthalpie standard de la réaction $Delta_r H^circ$, en #unit("kJ/mol").
][
    D'après la loi de Hess :
    $ Delta_r H^circ = 2 Delta_f H^circ (ce("NH3(g)")) - Delta_f H^circ (ce("N2(g)")) - 3 Delta_f H^circ (ce("H2(g)")) = 2 times (-46) - 0 - 3 times 0 = #quan[-92 kJ/mol] $
]

#question(réponse: [ⓐ])[
    Indiquer la thermicité de cette transformation.
    #choix[exothermique][endothermique][athermique]
][
    Réponse ⓐ, car $Delta_r H^circ < 0$.
]

#question(réponse: [$Delta_r S^circ = #quan[-196 J/K/mol]$])[
    Calculer à #quan[298 K] l'entropie standard de la réaction $Delta_r S^circ$, en #unit("J/K/mol").
][
    $ Delta_r S^circ = 2 S_m^circ (ce("NH3(g)")) - S_m^circ (ce("N2(g)")) - 3 S_m^circ (ce("H2(g)")) = 2 times 192 - 190 - 3 times 130 = #quan[-196 J/K/mol] $
]

#question(réponse: [$Delta_r G^circ = #quan[-33.6 kJ/mol]$])[
    Calculer à #quan[298 K] l'enthalpie libre standard de la réaction $Delta_r G^circ$, en #unit("kJ/mol").
][
    $ Delta_r G^circ = Delta_r H^circ - T Delta_r S^circ = -92 - 298 times (#num("-196e-3")) = #quan[-33.6 kJ/mol] $
]

// Cahier : l'exponentielle est écrite avec 34·10³ J/mol, ce qui donnerait
// 9,1·10⁵ ; son résultat, 7,7·10⁵, vient bien de 33,6·10³ J/mol.
#question(réponse: [$K^circ = #num("7.7e5")$])[
    Calculer la constante d'équilibre $K^circ$ de la réaction.
][
    $Delta_r G^circ = -R T ln K^circ$, donc
    $ K^circ = exp(-(Delta_r G^circ)/(R T)) = exp(#num("33.6e3")/(#num("8.314") times 298)) = #num("7.7e5") $
]

#question(réponse: [ⓐ])[
    Indiquer la ou les réponse(s) exacte(s).
    #choix(colonnes: 1)[Une augmentation de pression isotherme déplace l'équilibre dans le sens de formation de #ce("NH3(g)").][Une augmentation de température isobare déplace l'équilibre dans le sens de formation de #ce("NH3(g)").]
][
    Réponse ⓐ. Une augmentation de pression isotherme déplace l'équilibre dans le sens de la diminution de la quantité de matière de gaz, donc dans le sens direct (4 moles de gaz dans les réactifs, 2 moles dans les produits). Une augmentation de température isobare déplace l'équilibre dans le sens endothermique, donc dans le sens inverse : ⓑ est fausse.
]
