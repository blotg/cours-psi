#import "@local/prepa:0.1.1": *
#import "schémas.typ": axe, bleu, descend, fresnel, rouge, source, vecteur, vert

#show: entrainement.with(
    numéro: "20.7",
    titre: "Facteur de puissance d'un transformateur (II)",
    durée: 3,
)

#let montage = circuit(length: 0.8cm, {
    import zap: *
    transformateur("transfo", (0, 0))
    source(-4.2, $e(t)$)
    fil((-4.2, 1), (-2.7, 1), i: $i$)
    fil((-2.7, 1), "transfo.P+", i: $i_"e"$)
    wire((-4.2, -1), "transfo.P-")
    resistor("R0", (-2.7, 1), (-2.7, -1), label: (content: $R_0$, distance: 4pt), n: "*-*", width: 1, position: 42%)
    descend((-2.7, -0.66), $i_0$)
    resistor("Z", (2.8, 1), (2.8, -1), label: (content: $underline(Z)$, distance: 4pt))
    wire("transfo.S+", (2.8, 1))
    wire("transfo.S-", (2.8, -1))
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    [
        On considère le circuit ci-contre comportant un transformateur idéal de rapport de transformation $m = 2$, où $e(t)$ est une tension alternative de valeur efficace $E = #quan[230 V]$ et de fréquence #quan[50 Hz], et où $R_0 = #quan[100 Ω]$.

        L'impédance $underline(Z)$ modélise une installation de facteur de puissance $cos(phi) = #num("0.80")$ et on donne $abs(underline(Z)) = #quan[100 Ω]$.
    ],
    montage,
)

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5em,
    question(réponse: [$underline(Z)_2 = underline(Z)/m^2$])[Exprimer l'impédance complexe du secondaire ramenée au primaire en fonction de $underline(Z)$ et $m$.][
        On divise l'impédance par $m^2$ : $underline(Z)_2 = underline(Z)/m^2$.
    ],
    question(réponse: [$cos(phi) = #num("0.80")$])[Calculer la valeur numérique du facteur de puissance de cette impédance.][
        $m^2$ est un réel positif : $underline(Z)/m^2$ a le même argument que $underline(Z)$, donc le même facteur de puissance, #num("0.80").
    ],
)

// Les trois diagrammes ont la même forme : seuls les noms changent.
// Cahier : φ y est orienté de la tension vers le courant. On l'oriente du courant
// vers la tension, car φ est l'argument de l'impédance.
#let diagramme(total, premier, second) = fresnel({
    axe((1.5, 0), longueur: 1)
    vecteur((0, 0), (1.5, 0), premier, couleur: rouge, ancre: "north")
    vecteur((1.5, 0), (2.7, 0.9), second, couleur: bleu, ancre: "north-west", place: 85%)
    vecteur((0, 0), (2.7, 0.9), total, couleur: vert, ancre: "south-east", écart: 0.03)
    let α = calc.atan(0.75)
    cetz.draw.arc(
        (1.5, 0), start: α, stop: 0deg, radius: 0.55, anchor: "origin", stroke: 0.6pt,
        mark: (end: "stealth", fill: black, scale: 0.45),
    )
    cetz.draw.content((2.2, 0.2), text(8.5pt, $phi$))
})
// Cahier : « les tensions du circuit », alors que les diagrammes portent les
// intensités ; et rien n'y prévient qu'ils ne sont pas à l'échelle (Ie = 4 I₀).
#question(réponse: [ⓒ])[
    Parmi les diagrammes de Fresnel ci-dessous, lequel représente correctement les intensités du circuit ? _Les diagrammes ne sont pas à l'échelle._
    #choix(
        diagramme($va(I)_"e"$, $va(I)$, $va(I)_0$),
        diagramme($va(I)_"e"$, $va(I)_0$, $va(I)$),
        diagramme($va(I)$, $va(I)_0$, $va(I)_"e"$),
    )
][
    Réponse ⓒ. La loi des nœuds donne $underline(i) = underline(i)_0 + underline(i)_"e" = underline(e)/R_0 + (m^2 underline(e))/underline(Z)$. L'intensité $i_0$ est en phase avec $e$. L'intensité $i_"e"$ est ici en avance sur $e$ : l'installation est capacitive. Si elle était inductive, $va(I)_"e"$ et $va(I)$ pointeraient vers le bas, et les résultats suivants seraient les mêmes.
]

#let (I0, Ie, c) = (230 / 100, 230 * 4 / 100, 0.8)
#grid(
    columns: (1fr, 1.2fr),
    column-gutter: 1.5em,
    question(réponse: [$I_0 = #quan[2.3 A]$])[Calculer la valeur de l'intensité efficace $I_0$ du courant traversant $R_0$.][
        $I_0 = E/R_0 = #quan[230 V]/#quan[100 Ω] = #quan[2.3 A]$
    ],
    question(réponse: [$I_"e" = #quan[9.2 A]$])[Calculer la valeur de l'intensité efficace $I_"e"$ du courant traversant le circuit primaire.][
        $I_"e" = (m^2 E)/abs(underline(Z)) = (2^2 times #quan[230 V])/#quan[100 Ω] = #quan[9.2 A]$
    ],
)

#question(réponse: [$cos(phi_"tot") = #num(calc.round((I0 + Ie * c) / calc.norm(I0 + Ie * c, Ie * 0.6), digits: 2))$])[Calculer la valeur du facteur de puissance du générateur.][
    On projette $va(I)$ sur l'horizontale, avec $sin(phi) = sqrt(1 - #num("0.80")^2) = #num("0.60")$ :
    $ cos(phi_"tot") = (I_0 + I_"e" cos(phi))/sqrt((I_0 + I_"e" cos(phi))^2 + (I_"e" sin(phi))^2) = (#num("2.3") + #num("9.2") times #num("0.80"))/sqrt((#num("2.3") + #num("9.2") times #num("0.80"))^2 + (#num("9.2") times #num("0.60"))^2) = #num(calc.round((I0 + Ie * c) / calc.norm(I0 + Ie * c, Ie * 0.6), digits: 2)) $
]
