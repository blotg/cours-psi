#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "29.6",
    titre: "Calcul de surpotentiels à partir du potentiel à l'abandon",
    durée: 2,
    sans-calculatrice: true,
)

// Cahier : pH = 4, donc E = −0,14 V, η_a,0 = 0,34 V et η_c,0 = −0,36 V. Mais HSO₄⁻
// (pKa ≈ 2) et SO₂ (pKa ≈ 1,8) ne peuvent pas être aux concentrations données à
// ce pH : il faudrait 10 mol/L de SO₄²⁻. À pH = 1 (H₂SO₄ à 0,1 mol/L), si.
#let E-ox = $E(cpl("HSO4^-", "SO2"))$
On fait l'acquisition, à #quan[25 °C], de la courbe $i$–$E$ du couple #cpl("HSO4^-", "SO2") dans une solution où $ce("[HSO4^-]") = #quan[0.100 mol/L]$, $ce("[SO2]") = #quan[0.001 mol/L]$ et $"pH" = 1$. Le potentiel standard du couple considéré est $E^circ = #quan[0.16 V]$.
// Cahier : « son potentiel devient non nul en réduction ».
- On constate que le courant en oxydation devient non nul quand le potentiel de l'électrode devient supérieur à $V_"ox" = #quan[0.2 V]$.
- De même, le courant devient non nul en réduction quand le potentiel de l'électrode devient inférieur à $V_"red" = #quan[-0.5 V]$.

#question(réponse: [Lent])[
    Dans les conditions de l'expérience, le couple #cpl("HSO4^-", "SO2") est-il lent ou rapide ?
][
    $V_"ox" != V_"red"$ : entre ces deux potentiels, le courant est nul. Le couple est donc lent.
]

#question(réponse: auto)[
    Écrire la demi-équation d'oxydoréduction associée au couple #cpl("HSO4^-", "SO2").
][
    #ce("HSO4^- + 3 H+ + 2 e^- = SO2 + 2 H2O")
]

#question(réponse: [$#E-ox = #quan[0.13 V]$])[
    Calculer la valeur du potentiel de Nernst dans les conditions de l'expérience.
][
    $
        #E-ox = E^circ + #num("0.06")/2 log((ce("[HSO4^-]") ce("[H+]")^3)/(ce("[SO2]") (C^circ)^3)) = #num("0.16") + #num("0.03") log((10^(-1) times (10^(-1))^3)/10^(-3)) = #num("0.16") - #num("0.03") = #quan[0.13 V]
    $
]

#question(réponse: [$eta_(a,0) = #quan[0.07 V]$])[
    Déterminer le surpotentiel anodique à courant nul $eta_(a,0)$ dans les conditions expérimentales proposées.
][
    $eta_(a,0) = V_"ox" - #E-ox = #num("0.20") - #num("0.13") = #quan[0.07 V]$
]

#question(réponse: [$eta_(c,0) = #quan[-0.63 V]$])[
    Déterminer le surpotentiel cathodique à courant nul $eta_(c,0)$ dans les conditions expérimentales proposées.
][
    $eta_(c,0) = V_"red" - #E-ox = #num("-0.50") - #num("0.13") = #quan[-0.63 V]$
]
