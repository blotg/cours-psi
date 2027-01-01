#import "@local/prepa:0.1.1": *
#import "schémas.typ": axe, bleu, fresnel, rouge, source, tension, vecteur, vert

#show: entrainement.with(
    numéro: "20.6",
    titre: "Facteur de puissance d'un transformateur (I)",
    durée: 3,
)

#let montage = circuit(length: 0.8cm, {
    import zap: *
    transformateur("transfo", (0, 0), borne-homologue-secondaire-inversée: true)
    source(-5.6, $e(t)$)
    resistor("R0", (-5.6, 1), (-2.6, 1), label: (content: $R_0$, distance: 4pt))
    wire((-2.6, 1), "transfo.P+")
    wire((-5.6, -1), "transfo.P-")
    tension((-3.3, 0.55), (-4.9, 0.55), $u_R_0$, ancre: "north")
    tension((-2, -0.8), (-2, 0.8), $u_"e"$)
    resistor("R", "transfo.S+", (3.5, 1), label: (content: $R$, distance: 4pt))
    tension((3.2, 0.55), (1.6, 0.55), $u_R$, ancre: "north")
    inductor("L", (3.5, 1), (3.5, -1), label: (content: $L$, distance: 4pt))
    wire("transfo.S-", (3.5, -1))
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    [
        On considère le circuit ci-contre comportant un transformateur idéal de rapport de transformation $m = 2$, où $e(t)$ est une tension alternative de valeur efficace $E = #quan[230 V]$ et de fréquence $f = #quan[50 Hz]$, où $R_0 = R = #quan[100 Ω]$ et où $L = #quan[0.30 H]$. On note $omega = 2 pi f$.
    ],
    montage,
)

#let (R0, R, X, m) = (100, 100, 0.30 * 2 * calc.pi * 50, 2)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5em,
    question(réponse: [$underline(Z)_1 = R/m^2 + (j L omega)/m^2$])[Exprimer l'impédance complexe du secondaire ramenée au primaire en fonction de $L$, $R$, $m$ et $omega$.][
        On divise l'impédance par $m^2$ : $underline(Z)_1 = R/m^2 + (j L omega)/m^2$.
    ],
    question(réponse: [$cos(phi) = #num(calc.round(R / calc.norm(R, X), digits: 2))$])[Calculer la valeur numérique du facteur de puissance de cette impédance.][
        L'argument de $underline(Z)_1$ est celui de $R + j L omega$ :
        $ cos(phi) = R/sqrt(R^2 + L^2 omega^2) = 100/sqrt(100^2 + (#num("0.30") times 2 pi times 50)^2) = #num(calc.round(R / calc.norm(R, X), digits: 2)) $
    ],
)

// Les trois diagrammes ont la même forme : seuls les noms changent.
#let diagramme(total, premier, incliné, second, vertical) = fresnel({
    axe((3, 0))
    vecteur((0, 0), (1.5, 0), premier, couleur: rouge, ancre: "north")
    vecteur((1.5, 0), (3, 0), second, ancre: "north", écart: 0.12)
    vecteur((3, 0), (3, 1.5), vertical, ancre: "west")
    vecteur((0, 0), (3, 1.5), total, couleur: vert, ancre: "south-east", écart: 0.03)
    vecteur((1.5, 0), (3, 1.5), incliné, couleur: bleu, ancre: "north-west", écart: 0.03, place: 62%)
})
// Cahier : rien ne prévient que les diagrammes ne sont pas à l'échelle, alors
// que R₀ i vaut quatre fois R i/m².
#question(réponse: [ⓑ])[
    Parmi les diagrammes de Fresnel ci-dessous, lequel représente correctement les tensions du circuit ? _On précise que $i$ désigne le courant du primaire. Les diagrammes ne sont pas à l'échelle._
    #choix(
        diagramme($va(E)$, $va(U)_"e"$, $va(U)_R$, $R/m^2 va(I)$, $(L omega)/m^2 va(I)$),
        diagramme($va(E)$, $va(U)_R_0$, $va(U)_"e"$, $R/m^2 va(I)$, $(L omega)/m^2 va(I)$),
        diagramme($va(U)_"e"$, $va(E)$, $va(U)_R$, $(L omega)/m^2 va(I)$, $R/m^2 va(I)$),
    )
][
    Réponse ⓑ. La loi des mailles donne $underline(e) = underline(u)_R_0 + underline(u)_"e" = R_0 underline(i) + R/m^2 underline(i) + (j L omega)/m^2 underline(i)$. Les deux premiers termes sont en phase avec $underline(i)$, le troisième est en avance de $pi/2$.
]

#question(réponse: [$cos(phi_"tot") = #num(calc.round((R0 + R / m / m) / calc.norm(R0 + R / m / m, X / m / m), digits: 2))$])[
    Calculer la valeur numérique du facteur de puissance du générateur. _On pourra s'appuyer sur le diagramme trouvé à la question précédente._
][
    Le déphasage entre $e$ et $i$ est l'angle entre $va(E)$ et $va(I)$. D'après le diagramme :
    $ cos(phi_"tot") = (R_0 + R\/m^2)/sqrt((R_0 + R\/m^2)^2 + (L omega\/m^2)^2) = 125/sqrt(125^2 + #num(calc.round(X / m / m, digits: 1))^2) = #num(calc.round((R0 + R / m / m) / calc.norm(R0 + R / m / m, X / m / m), digits: 2)) $
]
