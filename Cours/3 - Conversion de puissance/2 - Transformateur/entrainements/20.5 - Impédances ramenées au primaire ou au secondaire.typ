#import "@local/prepa:0.1.1": *
#import "schémas.typ": source

#show: entrainement.with(
    numéro: "20.5",
    titre: "Impédances ramenées au primaire ou au secondaire",
    durée: 1,
)

#let montage = circuit(length: 0.8cm, {
    import zap: *
    transformateur("transfo", (0, 0), borne-homologue-secondaire-inversée: true)
    source(-5, $e$)
    resistor("R1", (-5, 1), (-3, 1), label: (content: $R_1$, distance: 4pt))
    inductor("L", (-3, 1), "transfo.P+", label: (content: $L$, distance: 4pt))
    wire((-5, -1), "transfo.P-")
    capacitor("C", "transfo.S+", (3.2, 1), label: (content: $C$, distance: 2pt))
    resistor("R2", (3.2, 1), (3.2, -1), label: (content: $R_2$, distance: 4pt))
    wire("transfo.S-", (3.2, -1))
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    [
        Les impédances ramenées permettent de s'affranchir des conventions des bornes homologues.

        On se place en régime sinusoïdal forcé de pulsation $omega$.
    ],
    montage,
)

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1.5em,
    question(réponse: [$underline(Z) = m^2 R_1 + j L omega m^2$])[Exprimer l'impédance complexe du primaire ramenée au secondaire.][
        On multiplie l'impédance par $m^2$ : $underline(Z) = m^2 R_1 + j L omega m^2$.
    ],
    question(réponse: [$underline(Z) = R_2/m^2 + 1/(j C omega m^2)$])[Exprimer l'impédance du secondaire ramenée au primaire.][
        On divise l'impédance par $m^2$ : $underline(Z) = R_2/m^2 + 1/(j C omega m^2)$.
    ],
    question(réponse: [$m e$, dirigée vers la borne homologue])[Exprimer la tension aux bornes du générateur ramenée au secondaire.][
        // Cahier : « m e », sans préciser l'orientation. Le signe dépend, lui, des
        // bornes homologues.
        On multiplie la tension par $m$ : $m e$. Comme $e$, cette tension est dirigée vers la borne homologue, donc ici vers le bas du schéma.
    ],
)
