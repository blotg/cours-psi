#import "@local/prepa:0.1.1": *
#import "schémas.typ": tension

#show: entrainement.with(
    numéro: "20.8",
    titre: "Transformateurs pour différents circuits magnétiques",
    durée: 3,
)

// -- Les circuits magnétiques ------------------------------------------------
// Branches extérieures d'épaisseur e (section S/2), noyau bobiné central (ou de
// droite dans le circuit 1) d'épaisseur 2e (section S), hauteur h.
#let (e, h, fenêtre) = (0.3, 2.8, 1.6)
#let trait-fil = (thickness: 1pt, cap: "round")

// Un brin de fil, dessiné devant le noyau compris entre a et b, de droite à
// gauche : il sort de derrière à droite en y et repart derrière à gauche.
#let brin(a, b, y, pas) = cetz.draw.hobby(
    (b, y), (b + 0.13, y - 0.5 * pas), ((a + b) / 2, y - 0.97 * pas),
    (a - 0.12, y - 0.72 * pas), (a, y - 0.5 * pas),
    stroke: trait-fil,
)
// Le brin du haut d'une bobine alimentée par la droite : le fil arrive de `x`.
#let brin-du-haut(x, a, b, y) = {
    cetz.draw.line((x, y), (b, y), stroke: trait-fil)
    cetz.draw.hobby((b, y), ((a + b) / 2, y), (a - 0.12, y + 0.06), (a, y + 0.13), stroke: trait-fil)
}
#let flèche(où, dx, dy, nom, ancre) = {
    import cetz.draw: *
    mark(où, (rel: (dx, dy), to: où), symbol: "stealth", fill: black, stroke: 0pt, anchor: "center", scale: 0.8)
    content(où, anchor: ancre, padding: 0.12, nom)
}

// Le primaire de gauche (circuits 1 et 2). i₁ arrive en haut par la gauche,
// passe derrière le noyau, puis devant de droite à gauche.
#let primaire-gauche = {
    import cetz.draw: *
    let (haut, pas) = (-0.65, 0.28)
    for k in range(5) { brin(0, e, haut - k * pas, pas) }
    let bas = haut - 6 * pas
    hobby((e, bas + pas), (e + 0.13, bas + 0.5 * pas), (e / 2, bas + 0.01), (0, bas), stroke: trait-fil)
    line((-1.3, bas), (0, bas), stroke: trait-fil)
    line((-1.3, haut), (0, haut), stroke: trait-fil)
    flèche((-0.8, haut), 0.1, 0, $i_1$, "south")
    tension((-1.3, bas + 0.1), (-1.3, haut - 0.1), $u_1$)
    content((-0.12, (haut + bas) / 2), anchor: "east", padding: 0.05, $N_1$)
}

// Le secondaire (circuits 1 et 2), autour du noyau de section S, de a à a + 2e.
// Le fil du haut passe devant le noyau, celui du bas en sort par derrière.
// `par-la-droite` : i₂ entre par le fil de droite, sinon par celui de gauche.
#let secondaire(a, par-la-droite) = {
    import cetz.draw: *
    let b = a + 2 * e
    let (haut, pas, bout) = (-0.8, 0.42, -3.6)
    hobby((b, haut), (b + 0.7, haut - 0.03), (b + 1.2, haut - 0.45), (b + 1.3, haut - 1.4), stroke: trait-fil)
    line((b + 1.3, haut - 1.4), (b + 1.3, bout), stroke: trait-fil)
    brin-du-haut(b, a, b, haut)
    for k in range(3) { brin(a, b, haut - 0.12 - k * pas, pas) }
    hobby((b, haut - 0.12 - 3 * pas), (b + 0.18, haut - 1.8), (b + 0.25, bout), stroke: trait-fil)
    content((b + 0.2, haut - 0.8), anchor: "west", padding: 0.05, $N_2$)
    let (g, d) = ((b + 0.33, bout), (b + 1.22, bout))
    if par-la-droite {
        flèche((b + 1.3, -3.05), 0, 0.1, $i_2$, "west")
        tension(g, d, $u_2$, ancre: "north")
    } else {
        flèche((b + 0.24, -3.05), 0, 0.1, $i_2$, "west")
        tension(d, g, $u_2$, ancre: "north")
    }
}

// Une bobine alimentée par la droite, autour du noyau compris entre a et b :
// les fils passent devant le noyau de droite à gauche.
#let bobine-droite(a, b, x, haut, n, pas, décalage) = {
    import cetz.draw: *
    brin-du-haut(x, a, b, haut)
    for k in range(n) { brin(a, b, haut - décalage - k * pas, pas) }
    let fin = haut - décalage - n * pas
    hobby((b, fin), (b + 0.12, fin - 0.05), (b + 0.3, fin - 0.08), stroke: trait-fil)
    line((b + 0.3, fin - 0.08), (x, fin - 0.08), stroke: trait-fil)
}

// Le contour Γ : les coins sont au milieu des branches. Il est tracé dans son
// sens, donné par le signe de sa pointe.
#let contour(droite) = cetz.draw.rect(
    (e / 2, -e / 2), (droite, -h + e / 2),
    stroke: (dash: "dashed", thickness: 0.6pt),
)
#let pointe(où, dx, dy) = cetz.draw.mark(
    où, (rel: (dx, dy), to: où), symbol: "straight", stroke: 0.7pt, scale: 1.1, anchor: "center",
)

// Les sections, repérées par des doubles flèches.
#let sections(a, ancre: "west") = {
    import cetz.draw: *
    let style = (mark: (symbol: "straight", scale: 0.6), stroke: 0.6pt)
    line((0.8, 0), (0.8, -e), ..style)
    content((0.8, 0), anchor: "south", padding: 0.08, $S\/2$)
    line((a, -0.48), (a + 2 * e, -0.48), ..style)
    content(if ancre == "west" { (a + 2 * e, -0.48) } else { (a, -0.48) }, anchor: ancre, padding: 0.08, $S$)
}

#let noyau(deux-fenêtres) = {
    import cetz.draw: *
    let (large, trait) = (if deux-fenêtres { 4 * e + 2 * fenêtre } else { 3 * e + fenêtre }, 0.6pt)
    rect((0, 0), (large, -h), stroke: trait)
    rect((e, -e), (e + fenêtre, -h + e), stroke: trait)
    if deux-fenêtres { rect((3 * e + fenêtre, -e), (3 * e + 2 * fenêtre, -h + e), stroke: trait) }
}

// Le noyau de section S commence en `a` ; son milieu est en a + e.
#let a = e + fenêtre
#let circuit-1 = canvas(length: 0.88cm, {
    import cetz.draw: *
    noyau(false)
    contour(a + e)
    pointe((1.05, -h + e / 2), -0.1, 0)
    content((1.05, -h + e), anchor: "south", padding: 0.06, $Gamma$)
    sections(a)
    primaire-gauche
    secondaire(a, true)
    content((1.2, -3.6))[(1)]
})
#let circuit-2 = canvas(length: 0.88cm, {
    import cetz.draw: *
    noyau(true)
    contour(a + e)
    pointe((1.05, -h + e / 2), 0.1, 0)
    content((1.05, -h + e), anchor: "south", padding: 0.06, $Gamma$)
    sections(a)
    primaire-gauche
    secondaire(a, false)
    // Le second primaire, sur la branche de droite.
    let (g, d) = (3 * e + 2 * fenêtre, 4 * e + 2 * fenêtre)
    let x = d + 1
    bobine-droite(g, d, x, -0.65, 5, 0.28, 0.08)
    flèche((x - 0.45, -0.65), -0.1, 0, $i_1$, "south")
    tension((x, -2.1), (x, -0.75), $u_1$, ancre: "west")
    content((d + 0.2, -1.5), anchor: "west", padding: 0.05, $N_1$)
    content((1.2, -3.6))[(2)]
})
#let circuit-3 = canvas(length: 0.88cm, {
    import cetz.draw: *
    noyau(true)
    contour(a + e)
    pointe((e / 2, -1.5), 0, 0.1)
    content((0, -1.5), anchor: "east", padding: 0.08, $Gamma$)
    sections(a, ancre: "east")
    let b = a + 2 * e
    let x = b + 1
    for (haut, i, u, N) in ((-0.85, $i_1$, $u_1$, $N_1$), (-1.7, $i_2$, $u_2$, $N_2$)) {
        bobine-droite(a, b, x, haut, 2, 0.21, 0.07)
        flèche((b + 0.6, haut), -0.1, 0, i, if haut > -1 { "south" } else { "north" })
        tension((x, haut - 0.5), (x, haut - 0.07), u, ancre: "west")
        content((a - 0.15, haut - 0.2), anchor: "east", padding: 0.05, N)
    }
    content((2.2, -3.6))[(3)]
})

La loi de Faraday permet de calculer la force électromotrice induite $e$ dans un circuit soumis à un flux de champ magnétique $Phi$ variable ; elle s'écrit : $e = -dv(Phi, t)$. Le théorème d'Ampère dans les milieux magnétiques s'écrit $integral.cont_Gamma va(H) dot va(dd(ell)) = I_"libre, enlacé"$, où $va(H)$ est l'excitation magnétique et $I_"libre, enlacé"$ l'intensité du courant enlacé par le contour d'Ampère $Gamma$ orienté et fermé.

On considère les trois circuits magnétiques suivants :

#align(center, grid(
    columns: 3,
    column-gutter: 1fr,
    align: bottom,
    circuit-1, circuit-2, circuit-3,
))

Les courants génèrent une excitation magnétique $va(H)$. On note $B_1$ (respectivement $B_2$) la norme du champ magnétique et $Phi_1$ (resp. $Phi_2$) le flux magnétique dans le primaire (resp. secondaire). L'excitation magnétique et les champs magnétiques sont orientés selon le contour $Gamma$.

Indiquer pour quel(s) circuit(s) les relations ci-dessous sont vraies.

#set par(justify: false)
#let ligne(..questions) = block(breakable: false, above: 0.8em, below: 0.8em, grid(
    columns: (1.1fr, 1.1fr, 1fr, 1fr),
    column-gutter: 1.2em,
    ..questions
))
#ligne(
    question(réponse: [(2) et (3)])[$integral.cont_Gamma va(H) dot va(dd(ell)) = N_1 i_1 + N_2 i_2$][
        (2) et (3). D'après la règle de la main droite, les deux courants y créent une excitation dans le sens de $Gamma$. Dans le circuit (1), $i_1$ crée une excitation dans l'autre sens.
    ],
    question(réponse: [Aucun])[$integral.cont_Gamma va(H) dot va(dd(ell)) = N_1 i_1 - N_2 i_2$][
        Aucun. Pour le circuit (1), on a $integral.cont_Gamma va(H) dot va(dd(ell)) = -N_1 i_1 + N_2 i_2$.
    ],
    question(réponse: [(2)])[$Phi_1 = N_1 S/2 B_1$][
        // Cahier : « Seul le circuit (2) obéit à cette relation car le flux magnétique
        // dans le primaire a deux composantes ».
        (2). La section du primaire y est $S\/2$. Dans le circuit (1) aussi, mais $Phi_1 = -N_1 B_1 S\/2$ car $i_1$ oriente les spires dans le sens opposé à $Gamma$. Dans le circuit (3), $Phi_1 = N_1 S B_1$.
    ],
    question(réponse: [(1), (2) et (3)])[$Phi_2 = N_2 S B_2$][
        (1), (2) et (3). Tous les secondaires ont $N_2$ spires de section $S$, que $i_2$ oriente dans le sens de $Gamma$.
    ],
)
#ligne(
    question(réponse: [(1)])[$B_1 S/2 = B_2 S$][
        (1). Toutes les lignes de champ du primaire passent au secondaire, et seulement elles : le flux est le même dans les sections $S\/2$ et $S$.
    ],
    question(réponse: [(2) et (3)])[$B_1 S = B_2 S$][
        // Cahier : « On a donc B₂ S/2 = B₁ S/2 », sans le bilan de flux.
        (2) et (3). Dans le circuit (2), le noyau central reçoit le flux des deux primaires : $B_2 S = 2 times B_1 S\/2$. Dans le circuit (3), les deux bobines sont sur le même noyau.
    ],
    question(réponse: [(2)])[$display(u_2/u_1 = (2 N_2)/N_1)$][
        (2). En convention récepteur, $u_1 = dv(Phi_1, t)$ et $u_2 = dv(Phi_2, t)$, avec $Phi_1 = N_1 B_1 S\/2$, $Phi_2 = N_2 B_2 S$ et $B_1 = B_2$.
    ],
    question(réponse: [(3)])[$display(u_2/u_1 = N_2/N_1)$][
        // Cahier : pour le circuit (1), « e₁ = -dΦ₁/dt = -N₁ dB₁S/dt » : il y manque le
        // facteur 1/2 et le signe de Φ₁.
        (3), car $Phi_1 = N_1 S B_1$ et $Phi_2 = N_2 S B_1$. Pour le circuit (1), $Phi_1 = -N_1 B_1 S\/2$ et $Phi_2 = N_2 B_1 S\/2$, donc $u_2\/u_1 = -N_2\/N_1$.
    ],
)
