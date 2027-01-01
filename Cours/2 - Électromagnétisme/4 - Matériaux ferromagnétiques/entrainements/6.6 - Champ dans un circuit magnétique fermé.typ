#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "6.6",
    titre: "Champ dans un circuit magnétique fermé",
    durée: 3,
)

// Le circuit magnétique, bobiné sur sa branche gauche. Le courant entre en haut,
// passe devant de gauche à droite, puis derrière : il s'éloigne de nous (⊗) dans
// la fenêtre du circuit.
#let circuit-magnétique = canvas(length: 0.72cm, {
    import cetz.draw: *
    let (L, H, e) = (4.2, 4.9, 0.7)
    rect((0, 0), (L, H), radius: 0.12, stroke: 0.9pt)
    rect((e, e), (L - e, H - e), radius: 0.12, stroke: 0.9pt)
    for d in (0.16, 0.35, 0.54) {
        rect((d, d), (L - d, H - d), radius: 0.08, stroke: (dash: "dashed", thickness: 0.4pt))
    }
    // Le bobinage : sept passages devant, reliés par derrière.
    let (n, pas, pente, haut) = (7, 0.38, 0.36, H - e)
    let fil = 0.9pt
    for i in range(n) {
        let y = haut - i * (pas + 0.04)
        line((0, y), (e, y - pente), stroke: fil)
        arc((e, y - pente), start: 90deg, stop: -90deg, radius: 0.07, stroke: fil)
        if i > 0 { arc((0, y), start: -90deg, stop: -270deg, radius: 0.07, stroke: fil) }
    }
    let bas = haut - n * (pas + 0.04) - 0.2
    let courant(y, sens) = {
        line((-1.1, y), (0, y), stroke: fil)
        line((-0.55 - 0.2 * sens, y), (-0.55 + 0.12 * sens, y), stroke: none, mark: (end: ">", fill: black, scale: 0.8))
        content((-0.55, y - 0.28), $i$)
    }
    courant(haut, 1)
    courant(bas, -1)
    line((-1.1, bas + 0.15), (-1.1, haut - 0.15), stroke: 0.5pt, mark: (end: ">", fill: black, scale: 0.6))
    content((-1.2, (haut + bas) / 2), anchor: "east", $v$)
    let O = (e + 0.45, haut - 1.5)
    circle(O, radius: 0.15, stroke: 0.6pt)
    for a in (45deg, 135deg) { line((rel: (a, 0.15), to: O), (rel: (a, -0.15), to: O), stroke: 0.6pt) }
    content((rel: (0.2, 0), to: O), anchor: "west", $i$)
    line((L - e, 3.6), (L, 3.6), stroke: 1.2pt)
    for x in (L - e, L) { circle((x, 3.6), radius: 0.07, fill: black) }
    content((L + 0.12, 3.6), anchor: "west")[section $S$]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        L'utilisation de matériaux ferromagnétiques permet de réaliser des circuits magnétiques conduisant les lignes de champ magnétique.

        On considère un matériau ferromagnétique rectangulaire fermé, représenté ci-contre, de section $S$ et de perméabilité magnétique $mu$. Il est entouré en sa partie gauche par un bobinage composé de $N$ spires parcouru par un courant $i > 0$.

        #question(réponse: [ⓑ et ⓒ])[
            Parmi les propositions suivantes, lesquelles sont correctes pour expliquer ce qu'il se passe à l'intérieur du matériau ferromagnétique ? Les lignes de champ magnétique…
            #choix(colonnes: 1)[sont orthogonales aux surfaces extérieures du matériau ferromagnétique.][sont parallèles aux surfaces extérieures du matériau ferromagnétique.][sont canalisées par le matériau ferromagnétique.][fuient le matériau ferromagnétique.]
        ][
            Réponses ⓑ et ⓒ. Le matériau ferromagnétique guide les lignes de champ : elles restent à l'intérieur, donc elles longent ses surfaces.
        ]
    ],
    circuit-magnétique,
)

#question(réponse: [ⓓ])[
    Parmi les propositions suivantes, lesquelles sont correctes pour expliquer la forme des lignes de champ ? Les lignes de champ magnétique forment…
    #choix(colonnes: 2)[des cercles contenus dans le matériau.][des cercles qui sortent du matériau.][des boucles qui sortent du matériau.][des rectangles contenus dans le matériau.]
][
    Réponse ⓓ. Les lignes de champ ont la même forme que le circuit magnétique.
]

#question(réponse: [$integral.cont_Gamma va(H) dot va(dd(ell)) = N i$])[
    En considérant une ligne de champ moyenne d'un tube de champ à l'intérieur du matériau ferromagnétique, écrire le théorème d'Ampère.
][
    On note $Gamma$ cette ligne de champ. Elle entoure $N$ fois le courant $i$ : $integral.cont_Gamma va(H) dot va(dd(ell)) = N i$, en orientant $Gamma$ dans le sens horaire pour que les courants qui la traversent (#sym.times.o sur le schéma) soient comptés positivement.
]

#question(réponse: [$B = (mu N i)/ell$])[
    Si la longueur $ell$ du circuit magnétique est très grande devant $sqrt(S)$, on peut considérer $va(B)$ uniforme sur la section $S$ du matériau. Comment se simplifie alors le théorème d'Ampère pour relier la norme $B$ du champ magnétique et $i$ ?
][
    Si le courant est assez faible pour que le matériau soit dans son domaine linéaire, $H = B/mu$. Le théorème d'Ampère devient $B/mu ell = N i$, donc $B = (mu N i)/ell$.
]

#question(réponse: [$Phi = (mu S)/ell N i$])[
    On rappelle que le flux de $va(B)$ à travers une section $S$ orientée vaut $Phi = integral.double_S va(B) dot va(dd(S))$. Exprimer le flux de $va(B)$ à travers la section du matériau ferromagnétique orientée dans le même sens que les lignes de champ.
][
    Le champ est uniforme sur la section : $Phi = B S = (mu S)/ell N i$.
]

#set par(justify: false)
#grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    question(réponse: [$"fmm" = ell/(mu S) Phi$])[
        Exprimer la force magnétomotrice $"fmm" = N i$ en fonction de $Phi$.
    ][
        On isole $N i$ dans l'expression précédente : $"fmm" = ell/(mu S) Phi$.
    ],
    question(réponse: [$cal(R) = ell/(mu S)$])[
        Exprimer enfin la reluctance $cal(R)$, rapport entre la fmm et le flux de $va(B)$.
    ][
        $cal(R) = "fmm"/Phi = ell/(mu S)$
    ],
)
