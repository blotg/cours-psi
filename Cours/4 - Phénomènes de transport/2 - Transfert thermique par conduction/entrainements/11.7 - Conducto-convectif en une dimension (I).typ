#import "@local/prepa:0.1.1": *
#import "schémas.typ": vitre

#show: entrainement.with(
    numéro: "11.7",
    titre: "Conducto-convectif en une dimension (I)",
    durée: 1,
    sans-calculatrice: true,
)

#let (S, L, λ, ΔT) = (1, 5e-3, 1, 10)
#let Rv = L / (λ * S)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Soit une vitre (surface $S = #quan[1 m^2]$, épaisseur $L = #quan[5 mm]$) fabriquée en verre, de conductivité thermique $lambda = #quan[1 W/K/m]$. Celle-ci sépare l'extérieur (à la température $T_1 = #quan[9 °C]$) de l'intérieur (à la température $T_2 = #quan[19 °C]$) d'une maison. La situation est étudiée en régime stationnaire. La conduction thermique envisagée est telle que la résistance thermique de la vitre est $R_"th,v" = L/(lambda S)$.

        #question(réponse: [ⓐ])[
            La résistance thermique de la vitre vaut :
            #choix[#quan[5e-3 K/W]][#quan[5e-3 W/K]][#quan[2e3 K/W]][#quan[2e3 W/K]]
        ][
            Réponse ⓐ. $R_"th,v" = #quan[5e-3 m]/(#quan[1 W/K/m] times #quan[1 m^2]) = #qty(Rv, "K/W", chiffres: 1)$
        ]
    ],
    vitre,
)

On rappelle que le flux thermique est relié à l'inhomogénéité de température par la relation $Delta T = R_"th" Phi$.

#question(réponse: [ⓒ])[
    Le flux thermique $Phi$ à travers la vitre vaut :
    #choix[#quan[5e-3 W]][#quan[5e-2 W]][#quan[2e3 W]][#quan[2e2 W]]
][
    Réponse ⓒ. L'écart de température vaut $Delta T = #quan[10 K]$, donc, en valeur absolue, $Phi = (Delta T)/R_"th,v" = #quan[10 K]/#quan[5e-3 K/W] = #qty(ΔT / Rv, "W", chiffres: 1)$. La chaleur va de l'intérieur, plus chaud, vers l'extérieur.
]

#question(réponse: [ⓒ])[
    En réalité la température n'est pas totalement uniforme dans l'air à proximité des surfaces de contact avec la vitre. Les transferts thermiques à l'interface avec les thermostats sont régis alors par la relation de Newton : $Phi = h_1 S (T_1 - T(0))$ et $Phi = h_2 S (T(L) - T_2)$, où $h_1$ et $h_2$ sont les coefficients de transfert conducto-convectifs dans les deux couches limites. Les résistances thermiques $R_("th", i)$ correspondantes sont de la forme :
    #choix[$R_("th", i) = h_i/S$][$R_("th", i) = S/h_i$][$R_("th", i) = 1/(h_i S)$][$R_("th", i) = h_i S$]
][
    Réponse ⓒ. On identifie $T_1 - T(0) = Phi/(h_1 S)$ avec $R_"th,1" Phi$, et $T(L) - T_2 = Phi/(h_2 S)$ avec $R_"th,2" Phi$.
]

#question(réponse: [En série])[
    Les résistances $R_"th,v"$, $R_"th,1"$ et $R_"th,2"$ sont-elles en série ou en parallèle ?
][
    Elles sont traversées par le même flux thermique, donc elles sont en série.
]

// Cahier : h₁ = h₂ = 5·10² W/K/m², irréaliste pour de l'air, d'où Φ' = 1,1·10³ W ;
// et Φ' = (T₁ − T₂)/R'th positif, alors que T₁ − T₂ = −10 K.
#question(réponse: [$abs(Phi') = #quan[69 W]$])[
    Évaluer le flux thermique $Phi'$ à travers la vitre en tenant compte des pertes conducto-convectives si $h_1 = #quan[25 W/K/m^2]$ (à l'extérieur) et $h_2 = #quan[10 W/K/m^2]$ (à l'intérieur).
][
    Les résistances en série s'ajoutent :
    $ R'_"th" = L/(lambda S) + 1/(h_1 S) + 1/(h_2 S) = #quan[0.005 K/W] + #quan[0.040 K/W] + #quan[0.100 K/W] = #quan[0.145 K/W] $
    donc, en valeur absolue, $Phi' = (Delta T)/R'_"th" = #quan[69 W]$. Avec les conventions de signe de la relation de Newton ci-dessus, $Phi'$ est négatif, car $T_1 < T_2$. C'est presque trente fois moins que dans le premier modèle : l'air au contact de la vitre isole bien plus que le verre, et le négliger conduit à surestimer fortement les pertes thermiques.
]
