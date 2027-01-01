#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "25.1",
    titre: "Premiers calculs",
    durée: 1,
)

// Le débit volumique, en m³/h.
#let D = 15.4e-3 / 214 * 3600

On prélève pendant 3 minutes et 34 secondes de l'eau à un robinet à l'aide d'un récipient. Le volume prélevé est alors de #quan[15.4 L].

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$D_V = #qty(D, "m^3/h", chiffres: 3)$])[Calculer le débit volumique associé, en #unit("m^3/h").][
        La durée vaut $3 times 60 + 34 = #quan[214 s]$. On convertit en #unit("m^3") et en heures :
        $ D_V = #quan[15.4e-3 m^3]/#quan[214 s] times #quan[3600 s/h] = #qty(D, "m^3/h", chiffres: 3) $
    ],
    question(réponse: [$D_m = #qty(D * 1e3, "kg/h", chiffres: 3)$])[Calculer le débit massique associé, en #unit("kg/h").][
        // Cahier : le débit massique y est noté D_v, comme le débit volumique.
        On multiplie par la masse volumique de l'eau :
        $ D_m = rho_"eau" D_V = #qty(D * 1e3, "kg/h", chiffres: 3) $
    ],
)
