#import "@local/prepa:0.1.1": *
#import "schémas.typ": _pointe, _trait-courbe, légende, montage

#show: entrainement.with(
    numéro: "17.2",
    titre: "Modèle du premier ordre",
    durée: 2,
)

// Cahier : la sortie est notée v_s sur le schéma et s dans le texte.
#let ALI = montage({
    import zap: *
    import cetz.draw: content
    opamp("ALI", (0, 0))
    wire((-0.9, 0.45), (-1.3, 0.45))
    wire((-0.9, -0.45), (-1.3, -0.45))
    wire((0.9, 0), (1.3, 0))
    content((-1.3, 0.45), anchor: "east", padding: 0.1, $v_-$)
    content((-1.3, -0.45), anchor: "east", padding: 0.1, $v_+$)
    content((1.3, 0), anchor: "west", padding: 0.1, $s$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Pour étudier la stabilité d'un montage à ALI, il faut passer par son modèle du premier ordre. On donne l'équation différentielle reliant le potentiel de sortie $s$ à ceux des deux entrées $v_+$ et $v_-$ :
        $ tau dv(s, t) + s = mu_0 (v_+ - v_-) $

        #question(réponse: [$display(underline(mu) = mu_0/(1 + j omega tau))$])[
            Écrire la fonction de transfert définie en régime harmonique par $underline(mu) = underline(s)/(underline(v_+) - underline(v_-))$.
        ][
            En régime harmonique, l'équation devient $(1 + j omega tau) underline(s) = mu_0 (underline(v_+) - underline(v_-))$, donc $display(underline(mu) = mu_0/(1 + j omega tau))$.
        ]
    ],
    ALI,
)

#question(réponse: [ⓐ])[
    Identifier le type de filtre associé ; c'est un filtre…
    #choix[passe-bas][passe-haut][passe-bande][coupe-bande]
][
    Réponse ⓐ. La fonction de transfert a la forme canonique d'un passe-bas du premier ordre, $display(underline(H) = H_0/(1 + j omega/omega_c))$, où $H_0$ est le gain statique et $omega_c$ la pulsation de coupure.
]

#[
    #set par(justify: false)
    #grid(
        columns: (1fr, 1fr),
        column-gutter: 1em,
        row-gutter: 0.75em,
        question(réponse: [$omega_c = 1/tau$])[Quelle est l'expression de la pulsation de coupure de ce filtre $omega_c$ ?][
            Par identification, $omega_c = 1/tau$.
        ],
        question(réponse: [$H_0 = mu_0$])[Quelle est l'expression du gain statique de ce filtre $H_0$ ?][
            Par identification, $H_0 = mu_0$.
        ],
        question(réponse: [$underline(mu)_"BF" = mu_0$])[Quelle est la fonction de transfert équivalente du filtre à basse fréquence ?][
            $omega << omega_c$, donc $underline(mu)_"BF" = mu_0$.
        ],
        question(réponse: [$display(underline(mu)_"HF" = -j mu_0 omega_c/omega)$])[Quelle est la fonction de transfert équivalente du filtre à haute fréquence ?][
            $omega >> omega_c$, donc $display(underline(mu)_"HF" = mu_0/(j omega/omega_c) = -j mu_0 omega_c/omega)$.
        ],
    )
]

// Un diagramme de Bode en gain : `gain` et `asymptote` donnent G_dB en fonction
// de log(x) ; `graduations` va du bas en haut, le bas étant une demi-graduation
// ou une graduation plus bas que la première.
#let bode(gain, asymptote, bas, graduations) = canvas(length: 1cm, {
    import cetz.draw: *
    let X(x) = 0.85 * x
    let Y(y) = (y - bas) / (100 - bas) * 1.9
    let grille = 0.4pt + luma(75%)
    for y in graduations {
        line((X(-2.6), Y(y)), (X(2.6), Y(y)), stroke: grille)
        content((X(-2.6), Y(y)), anchor: "east", padding: 0.08, text(8pt)[#y])
    }
    for x in range(-2, 3) {
        line((X(x), 0), (X(x), 2.1), stroke: if x == 0 { none } else { grille })
        content((X(x), 0), anchor: "north", padding: 0.08, text(8pt)[#num(x)])
    }
    line((X(-2.6), 0), (X(2.75), 0), mark: _pointe, stroke: 0.5pt)
    line((0, 0), (0, 2.3), mark: _pointe, stroke: 0.5pt)
    content((0, 2.3), anchor: "west", padding: 0.1, text(8pt, $G_"dB"$))
    content((X(2.75), 0), anchor: "west", padding: 0.05, text(8pt, $log(x)$))
    let courbe(f) = range(101).map(i => { let x = -2.5 + i * 0.05; (X(x), Y(f(x))) })
    line(..courbe(gain), stroke: _trait-courbe)
    line(..courbe(asymptote), stroke: (paint: blue, thickness: 1pt, dash: "densely-dotted"))
})
#let somme(x) = calc.log(1 + calc.pow(10, 2 * x))

#question(réponse: [Diagramme (1)])[
    Parmi les diagrammes de Bode suivants, lequel correspond à celui de $underline(mu)$ ? _On a noté $x = omega/omega_c$._ #h(1fr) #légende[asymptotique][réel]
    #grid(
        columns: (auto,) * 3,
        column-gutter: 1fr,
        row-gutter: 0.4em,
        align: center,
        bode(x => 100 - 10 * somme(x), x => 100 - 20 * calc.max(x, 0), 50, (60, 70, 80, 90, 100)),
        bode(x => 100 - 10 * somme(-x), x => 100 - 20 * calc.max(-x, 0), 50, (60, 70, 80, 90, 100)),
        bode(x => 100 - 20 * somme(x), x => 100 - 40 * calc.max(x, 0), 0, (20, 40, 60, 80, 100)),
        [(1)], [(2)], [(3)],
    )
][
    // Cahier : « G_dB,BF » aux deux endroits, et (3) éliminé parce que le gain
    // réel en ω_c vaudrait −3 dB ; la pente suffit et se lit mieux.
    Diagramme (1). À basse fréquence, le gain en décibels est constant et vaut $G_"dB,BF" = 20 log mu_0 = #quan[100 dB]$. À haute fréquence, $G_"dB,HF" = 20 log mu_0 - 20 log(omega/omega_c)$ : la pente est de #quan[-20 dB] par décade. Le diagramme (2) est celui d'un passe-haut. Le diagramme (3) a une pente de #quan[-40 dB] par décade, celle d'un filtre du second ordre.
]
