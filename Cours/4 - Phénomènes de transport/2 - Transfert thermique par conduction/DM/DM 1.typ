// DM 1 : étude thermique d'un bâtiment (CCP MP 2016, physique-chimie, problème I).
//
// Chaque question porte son corrigé. Les deux PDF déclarés dans infos.yml se tirent d'ici :
//     typst compile --input sans-corrigé=1 "DM 1.typ" "DM 1.pdf"
//     typst compile "DM 1.typ" "DM 1 - corrigé.pdf"
//
// Écarts avec le sujet d'origine : questions numérotées de 1 à 42 (I.1.a à I.12.f), figures
// redessinées et renumérotées (10 et 11 deviennent 6 et 7), « conductance thermique λᵢ »
// corrigé en « conductivité », quelques coquilles.
#import "@local/prepa:0.1.1": *

#let avec-corrigé = sys.inputs.at("sans-corrigé", default: "") == ""
#let titre = "Étude thermique d’un bâtiment"

// L'énoncé est celui d'un concours : pas de mention de licence CC en pied de page.
#show: init-document.with(
    titre: "DM 1 — " + titre + if avec-corrigé { " (corrigé)" },
    marge: (x: 1.6cm, top: 1cm, bottom: 1.6cm),
    pied: context align(center, text(size: 9pt, counter(page).display("1 / 1", both: true))),
)
#show <correction>: it => if avec-corrigé { it } else {}
#show heading.where(level: 1): set block(above: 1.4em, below: 0.8em)
#show heading.where(level: 2): set text(size: 11pt)
#show heading.where(level: 2): set block(above: 1.3em, below: 0.8em)
#set text(size: 10.5pt)
#set figure(supplement: [Figure], gap: 0.7em)
#set figure.caption(separator: [ -- ])
#show figure.caption: it => [#strong[#it.supplement #context it.counter.display(it.numbering)]#it.separator#it.body]
#set ref(supplement: it => if it.func() == figure [figure])
#show ref: it => if it.element != none and it.element.func() == math.equation [(#it)] else { it }

// -- Données et résultats numériques -------------------------------------------

#let n = {
    let (a, b, h, L, e) = (8, 5, 2.5, 0.15, 0.05) // m
    let (P, lambda, lambda-i, k) = (2000, 1.5, 0.05, 10)
    let (alpha, beta) = (200, 10) // valeurs fixées par l'énoncé
    let C = 1.25e3 * a * b * h
    let Sp = 2 * (a + b) * h
    let Vb = Sp * L
    let Cmur = 2.2e3 * 1.0e3 * Vb
    let R = L / (lambda * Sp)
    let Ri = e / (lambda-i * Sp)
    let Re = 1 / (k * Sp)
    (C: C, P: P, Sp: Sp, Vb: Vb, Cmur: Cmur, R: R, Ri: Ri, Re: Re, tau: R * C, alpha: alpha, beta: beta, dT: 10)
}

// Le circuit de la figure 5 : H(jω) = (1 + jNω)/(1 + jAω − Bω²). Rend les trois pulsations
// particulières, celle de coupure à −3 dB et le gain en décibels.
#let filtre(R1, R2, C1: n.C, C2: n.alpha * n.C) = {
    let N = R1 * R2 / (R1 + R2) * C2
    let A = (R1 + R2) * C1 + R2 * C2
    let B = R1 * R2 * C1 * C2
    let racine = calc.sqrt(A * A - 4 * B)
    let gain(w) = (
        10 * calc.log((1 + calc.pow(N * w, 2)) / (calc.pow(1 - B * w * w, 2) + calc.pow(A * w, 2)))
    )
    // |H|² = 1/2 : B²X² + (A² − 2B − 2N²)X − 1 = 0, avec X = ω².
    let m = A * A - 2 * B - 2 * N * N
    let X = (-m + calc.sqrt(m * m + 4 * B * B)) / (2 * B * B)
    (w1: (A - racine) / (2 * B), w2: 1 / N, w3: (A + racine) / (2 * B), wc: calc.sqrt(X), gain: gain)
}
#let f-sans = filtre(n.R / 2, n.R / 2)
#let f-int = filtre(n.R / 2 + n.Ri, n.R / 2)
#let f-ext = filtre(n.R / 2, n.R / 2 + n.Ri)

// -- Figures --------------------------------------------------------------------

#let bleu = rgb("#2c5d9e")
#let rouge = rgb("#b3261e")
#let _flèche = (end: "stealth", fill: black, scale: 0.7)

// Les deux positions de l'isolant.
#let parois = canvas(length: 0.74cm, {
    import cetz.draw: *
    let paroi(x, largeur, froid, chaud) = rect(
        (x, 0),
        (x + largeur, 4),
        fill: gradient.linear(froid, chaud),
    )
    let (f0, f1, c0, c1) = (rgb("#4a6fa5"), rgb("#b0b0b8"), rgb("#b8a8a0"), rgb("#b9623a"))
    let cadre(x, lettre, parois, étiquettes) = {
        rect((x, -0.9), (x + 7, 5.9))
        content((x + 0.4, -0.5), lettre)
        content((x + 0.95, 2.9), text(fill: rgb("#27408b"), size: 8pt)[Extérieur \ froid])
        content((x + 6.05, 2.9), text(fill: rgb("#8b1a1a"), size: 8pt)[Intérieur \ chaud])
        for (début, largeur, froid, chaud) in parois { paroi(x + début, largeur, froid, chaud) }
        line((x + 5.9, 1.3), (x + 1.1, 1.3), stroke: 1.3pt, mark: (end: "stealth", fill: black))
        content((x + 3.5, 1.7), box(fill: white, inset: 2pt, text(size: 9pt)[Flux thermique]))
        for (bas, haut, texte) in étiquettes {
            line((x + haut, 4.75), (x + bas, 4.05), mark: _flèche)
            content((x + haut, 5.25), text(size: 9pt, texte))
        }
    }
    set-style(content: (padding: 0))
    cadre(
        0,
        [a)],
        ((1.9, 2, f0, f1), (4.2, 0.8, c0, c1)),
        ((2.2, 1.9, [Mur extérieur \ à forte inertie]), (4.6, 4.9, [Isolant \ intérieur])),
    )
    cadre(
        7.4,
        [b)],
        ((2, 0.8, f0, f1), (3.1, 2, c0, c1)),
        ((2.4, 2.1, [Isolant \ extérieur]), (4.8, 5.1, [Mur intérieur \ à forte inertie])),
    )
})

#let mur = canvas({
    import cetz.draw: *
    rect((-1, -0.3), (0, 1.9), fill: rgb("#fbb4c0"))
    rect((6, -0.3), (7, 1.9), fill: rgb("#c9bfe3"))
    rect((0, 0), (6, 1.6), stroke: 1.2pt)
    content((-0.5, 0.8), $T_"int"$)
    content((6.5, 0.8), $T_"ext"$)
    content((4.4, 0.8), align(center)[Mur \ Section $S$])
    for (x, nom) in ((1.9, $x$), (2.8, $x + dd(x)$)) {
        line((x, 1.6), (x, -0.6), stroke: (dash: "dashed"))
        content((x, -0.7), nom, anchor: if nom == $x$ { "north" } else { "north-west" }, padding: (x: -0.25, y: 0.05))
    }
    line((-0.6, -0.5), (7.7, -0.5), mark: _flèche)
    content((7.8, -0.5), $x$, anchor: "west")
    content((0, -0.7), $0$, anchor: "north", padding: 0.05)
    content((6, -0.7), $L$, anchor: "north", padding: 0.05)
    line((0, -0.4), (0, -0.6))
    line((6, -0.4), (6, -0.6))
})

#let résistance = circuit({
    import zap: *
    import cetz.draw: content, line
    resistor("R", (0, 0), (3, 0), label: $R$)
    line((0.3, 0), (0.55, 0), mark: _flèche)
    content((0.35, 0.35), $I$)
    line((2.5, -0.55), (0.5, -0.55), mark: _flèche)
    content((1.5, -0.85), $Delta V$)
})

// Flèche de tension verticale, sa pointe en haut.
#let _tension(x, nom, côté: "west", haut: 2.4) = {
    import cetz.draw: content, line
    line((x, 0.3), (x, haut), mark: _flèche, stroke: 0.6pt)
    content((x, 1.3), nom, anchor: côté, padding: 0.12)
}

// La source de courant, le condensateur de la pièce et le mur entre ses résistances.
// `amont` : résistances entre la pièce et le mur ; `aval` : entre le mur et l'extérieur.
#let modèle(amont: ($R_1$,), aval: ($R_2$,), C1: $C_1$, C2: $C_2$, i: $i(t)$, u1: $u_1(t)$, u2: $u_2(t)$) = circuit(
    length: 0.85cm,
    {
        import zap: *
        import cetz.draw: content, line
        let y = 2.7
        let pas = 2.6
        isource("I", (0, 0), (0, y), scale: 0.8)
        line((0, 2.05), (0, 2.4), mark: _flèche)
        content((-0.15, 2.25), i, anchor: "east")
        wire((0, y), (3.5, y))
        _tension(2.5, u1, côté: "east")
        capacitor("C1", (3.2, 0), (3.2, y), label: (content: C1, anchor: "south", distance: 5pt), scale: 0.8)
        let x = 3.5
        for (k, r) in amont.enumerate() {
            resistor("A" + str(k), (x, y), (x + pas, y), label: (content: r, distance: 4pt), scale: 0.8)
            x += pas
        }
        capacitor("C2", (x, 0), (x, y), label: (content: C2, anchor: "north", distance: 5pt), scale: 0.8)
        _tension(x + 0.6, u2)
        node("M", (x, y))
        node("M2", (x, 0))
        wire((x, y), (x + 0.5, y))
        x += 0.5
        for (k, r) in aval.enumerate() {
            resistor("B" + str(k), (x, y), (x + pas, y), label: (content: r, distance: 4pt), scale: 0.8)
            x += pas
        }
        wire((x, y), (x, 0))
        wire((0, 0), (x, 0))
        node("N", (3.2, y))
        node("N2", (3.2, 0))
    },
)

// Diagramme de Bode en gain, papier semi-logarithmique. `décades` : exposants extrêmes ;
// `annotations` : fonction de (X, Y), qui convertissent ω et le gain en coordonnées du dessin.
#let bode(gain, décades, gmin, pas, taille: (12, 6), corps: 9pt, annotations: none) = canvas({
    import cetz.draw: *
    let (d0, d1) = décades
    let (largeur, hauteur) = taille
    let X(w) = (calc.log(w) - d0) / (d1 - d0) * largeur
    let Y(g) = (1 - g / gmin) * hauteur
    let fin = (paint: luma(55%), thickness: 0.35pt, dash: "dotted")
    for d in range(d0, d1) {
        for m in range(if d == d0 { 2 } else { 1 }, 10) {
            let x = X(m * calc.pow(10.0, d))
            line((x, 0), (x, hauteur), stroke: if m == 1 { 0.4pt + luma(55%) } else { fin })
        }
    }
    for d in range(d0, d1 + 1) {
        content((X(calc.pow(10.0, d)), -0.2), text(size: corps, $10^#d$), anchor: "north")
    }
    let g = 0
    while g >= gmin {
        if g < 0 and g > gmin { line((0, Y(g)), (largeur, Y(g)), stroke: 0.4pt + luma(55%)) }
        content((-0.1, Y(g)), text(size: corps, $#g$), anchor: "east")
        g -= pas
    }
    rect((0, 0), (largeur, hauteur), stroke: 0.8pt)
    let N = 240
    let points = range(N + 1)
        .map(k => {
            let w = calc.pow(10.0, d0 + (d1 - d0) * k / N)
            (X(w), Y(gain(w)))
        })
        .filter(p => p.at(1) >= 0)
    line(..points, stroke: 1.1pt + bleu)
    content((largeur / 2, -0.65), text(size: corps, $omega$ + [ (rad/s)]), anchor: "north")
    content((-1, hauteur / 2), text(size: corps)[Gain (dB)], angle: 90deg)
    if annotations != none { annotations(X, Y) }
})

// Repère de pulsation : trait vertical et nom au-dessus du cadre.
#let _pulsation(X, Y, w, nom, gmin, décalage: 0) = {
    import cetz.draw: *
    line((X(w), Y(gmin)), (X(w), Y(0) + 0.12), stroke: (paint: rouge, thickness: 0.8pt, dash: "dashed"))
    content((X(w) + décalage, Y(0) + 0.15), text(fill: rouge, nom), anchor: "south")
}

#let bode-sans = bode(
    f-sans.gain,
    (-6, -1),
    -30,
    5,
    taille: (13, 7),
    annotations: if avec-corrigé {
        (X, Y) => {
            import cetz.draw: *
            let trait = 1pt + rouge
            line((X(1e-6), Y(0)), (X(f-sans.w1), Y(0)), (X(f-sans.w2), Y(-6.02)), stroke: trait)
            line((X(f-sans.w2), Y(-6.02)), (X(f-sans.w3), Y(-6.02)), (X(0.1), Y(20 * calc.log(1 / (n.tau * 0.1)))), stroke: trait)
            _pulsation(X, Y, f-sans.w1, $omega_1$, -30)
            _pulsation(X, Y, f-sans.w2, $omega_2$, -30)
            _pulsation(X, Y, f-sans.w3, $omega_3$, -30)
            let étiquette(w, g, texte) = content((X(w), Y(g)), box(fill: white, inset: 2pt, text(size: 9pt, fill: rouge, texte)))
            étiquette(5e-6, -2, [plateau à $0$ dB])
            étiquette(1e-3, -4, [plateau à $-6$~dB])
            étiquette(2.2e-3, -19, [pente $-20$~dB/décade])
        }
    },
)

// Lecture de la pulsation de coupure sur une des courbes avec isolation.
#let _coupure(filtre, gmin) = if avec-corrigé {
    (X, Y) => {
        import cetz.draw: *
        let trait = (paint: rouge, thickness: 0.8pt, dash: "dashed")
        line((0, Y(-3)), (X(filtre.wc), Y(-3)), (X(filtre.wc), Y(gmin)), stroke: trait)
        content((X(filtre.wc) + 0.1, 0.1), box(fill: white, inset: 1.5pt, text(size: 9pt, fill: rouge, $omega_c$)), anchor: "south-west")
        content((0.1, Y(-3) - 0.08), box(fill: white, inset: 1.5pt, text(size: 8pt, fill: rouge)[$-3$ dB]), anchor: "north-west")
    }
}
#let bode-a = bode(f-int.gain, (-6, -2), -30, 5, taille: (7, 6), corps: 8pt, annotations: _coupure(f-int, -30))
#let bode-b = bode(f-ext.gain, (-7, -1), -50, 10, taille: (7, 6), corps: 8pt, annotations: _coupure(f-ext, -50))

// Tracé d'une droite pour les corrigés : axes, points remarquables en pointillés.
#let droite(départ, arrivée, x-max, y-max, repères-x, repères-y, axe-x, axe-y, pointillés: ()) = canvas({
    import cetz.draw: *
    line((0, 0), (x-max, 0), mark: _flèche)
    line((0, 0), (0, y-max), mark: _flèche)
    content((x-max, 0), axe-x, anchor: "west", padding: 0.1)
    content((0, y-max), axe-y, anchor: "south", padding: 0.1)
    for (x, y) in pointillés {
        line((0, y), (x, y), (x, 0), stroke: (dash: "dashed", thickness: 0.6pt))
    }
    line(départ, arrivée, stroke: 1.2pt + bleu)
    for (x, nom) in repères-x { content((x, 0), nom, anchor: "north", padding: 0.12) }
    for (y, nom) in repères-y { content((0, y), nom, anchor: "east", padding: 0.12) }
})

// Numéro de la question qui contient l'étiquette.
#let numéro(étiquette) = context numQuestion.at(query(étiquette).first().location()).first()

// -- En-tête --------------------------------------------------------------------

#titre-document[DM 1 — #titre#if avec-corrigé [ \ Corrigé]]
#align(center)[_Source : Concours communs polytechniques (CCP), filière MP, session 2016, \ épreuve de physique-chimie, problème I_]

Les calculatrices sont autorisées. Le document réponse, en dernière page, est à rendre avec la copie.

Avec les nouvelles normes environnementales et les diagnostics de performance énergétique des bâtiments, la cartographie thermique permet de localiser les zones de déperdition thermique les plus importantes.

On peut ensuite cibler les travaux d'isolation à effectuer en toute connaissance de cause. L'isolation peut s'effectuer par l'intérieur ou l'extérieur avec des matériaux adéquats.

On pourra alors vérifier, à réception des travaux, l'efficacité de ces derniers.

#figure(
    grid(
        columns: 2,
        column-gutter: 1.5cm,
        image("figures/thermographie maison.jpg", height: 3.7cm), image("figures/thermographie immeuble.jpg", height: 3.7cm),
    ),
    caption: [Thermographie infrarouge.],
) <photos>

#figure(parois, caption: [Isolation a) par l'intérieur ou b) par l'extérieur.]) <parois>

= Préambule

== Modélisation de la pièce

On étudie une pièce parallélépipédique de longueur $a = #quan[8 m]$, de largeur $b = #quan[5 m]$, de hauteur $h = #quan[2.5 m]$ et possédant un radiateur électrique de puissance maximale $P = #quan[2 kW]$. Dans l'ensemble du problème, la pièce sera supposée parfaitement isolée au niveau du sol et du plafond. La capacité thermique volumique de l'air est $C_v = #num("1.25e3")$ SI. On suppose ici que la pièce est parfaitement calorifugée.

#question[
    Quelle est l'unité de la capacité thermique volumique ? Quelle est la valeur de la capacité thermique $C$ de la pièce ?
][
    La capacité thermique volumique est l'énergie à fournir pour élever d'un kelvin la température d'un mètre cube d'air : elle s'exprime en $unit("J/K/m^3")$.

    Pour toute la pièce, de volume $a b h = #quan[100 m^3]$ :
    $ C = C_v a b h = #qty(n.C, "J/K", chiffres: 3) $
]

#question[
    À l'aide d'un bilan d'énergie thermique appliqué à la pièce, établir l'équation différentielle régissant l'évolution de la température $T(t)$ dans la pièce en fonction de $C$ et de $P$.
][
    On applique le premier principe à l'air de la pièce, au repos et de volume constant, entre $t$ et $t + dd(t)$. La pièce étant calorifugée, la seule énergie reçue est celle que fournit le radiateur :
    $ dd(U) = C dd(T) = P dd(t) quad "donc" quad C dv(T, t) = P $
]

#question[
    Résoudre l'équation sachant que la température initiale de la pièce est $T_0 = #quan[10 °C]$. Tracer $T(t)$. Déterminer la durée nécessaire pour atteindre la température finale $T_f = #quan[20 °C]$.
][
    $P$ et $C$ sont constantes, la température croît linéairement :
    $ T(t) = T_0 + P/C t $
    #align(center, droite(
        (0, 0.7),
        (5, 2.7),
        5.6,
        2.9,
        ((4, $t_f$),),
        ((0.7, $T_0$), (2.3, $T_f$)),
        $t$,
        $T$,
        pointillés: ((4, 2.3),),
    ))
    La température $T_f$ est atteinte à l'instant
    $ t_f = (C (T_f - T_0)) / P = (#num("1.25e5") times 10) / #num("2.0e3") = #qty(n.C * n.dT / n.P, "s") approx #quan[10 min] $
]

#question[
    Proposer un modèle électrique simple conduisant à une équation différentielle du même type. Préciser quelles sont les grandeurs électriques associées aux grandeurs thermodynamiques que sont $T(t)$, $C$ et $P$. Dessiner le montage électrique analogue.
][
    Un condensateur de capacité $C$ chargé par une source idéale de courant d'intensité $I$ vérifie $C dv(u, t) = I$, équation de même forme.
    #grid(
        columns: (1fr, auto),
        align: horizon,
        align(center, table(
            columns: 2,
            stroke: none,
            align: center,
            table.header([Thermique], table.vline(), [Électricité]),
            table.hline(),
            [température $T(t)$], [tension $u(t)$],
            [capacité thermique $C$], [capacité électrique $C$],
            [puissance $P$ du radiateur], [intensité $I$ de la source],
        )),
        circuit(length: 0.85cm, {
            import zap: *
            import cetz.draw: content, line
            isource("I", (0, 0), (0, 2.5), scale: 0.8)
            line((0, 1.95), (0, 2.25), mark: _flèche)
            content((-0.15, 2.1), $I$, anchor: "east")
            wire((0, 2.5), (2.2, 2.5))
            wire((0, 0), (2.2, 0))
            capacitor("C", (2.2, 0), (2.2, 2.5), label: (content: $C$, anchor: "south", distance: 5pt), scale: 0.8)
            _tension(3.3, $u(t)$, haut: 2.2)
        }),
    )
    L'énergie thermique emmagasinée est l'analogue de la charge du condensateur.
]

== Influence des murs

La pièce est constituée d'une enceinte en béton d'épaisseur $L = #quan[15 cm]$ et de masse volumique $rho = #quan[2.2e3 kg/m^3]$. On note $c = #quan[1.0e3 J/kg/K]$ sa capacité thermique massique et $lambda$ sa conductivité thermique ($lambda = #num("1.5")$ SI).

#question[
    Exprimer l'aire $S_p$ de la surface en contact avec la pièce en fonction de $a$, $b$ et $h$, en négligeant l'épaisseur des murs. Faire l'application numérique.
][
    Le sol et le plafond sont parfaitement isolés : seuls les quatre murs comptent.
    $ S_p = 2 (a + b) h = #qty(n.Sp, "m^2") $
]

#question[
    Exprimer le volume de béton $V_b$ et la capacité thermique $C_"mur"$ de l'enceinte en béton en fonction de $S_p$, $L$, $rho$ et $c$. Comparer numériquement $C_"mur"$ à la capacité thermique de la pièce $C$. Par rapport à ces premiers résultats, quels commentaires pouvez-vous faire sur la durée de montée en température de la pièce en prenant en considération l'influence de la capacité thermique du mur ?
][
    $ V_b = S_p L = #qty(n.Vb, "m^3") quad "et" quad C_"mur" = rho c V_b = rho c S_p L = #qty(n.Cmur, "J/K", chiffres: 2) $
    $C_"mur" \/ C approx #calc.round(n.Cmur / n.C)$ : la capacité thermique de l'air est négligeable devant celle des murs.

    S'il fallait échauffer aussi les murs de #quan[10 °C], la durée serait
    $ ((C + C_"mur") (T_f - T_0)) / P = #qty((n.C + n.Cmur) * n.dT / n.P, "s", chiffres: 2) approx #quan[30 h] $
    au lieu de #quan[10 min]. C'est un ordre de grandeur, car les murs ne s'échauffent pas uniformément et laissent fuir de la chaleur, mais il montre que l'inertie thermique des murs ne peut pas être négligée : c'est elle qui fixe la durée de mise en température.
]

= Première partie : équation de la chaleur

On étudie la conduction thermique dans le mur modélisé par une barre de section $S$, de longueur $L$ en contact avec deux thermostats de températures $T_"int"$ et $T_"ext"$ (voir @mur).

On note $va(j) = j(x, t) ex$ le vecteur densité de flux thermique.

#figure(mur, caption: [Modélisation du mur.]) <mur>

== Généralités

#question[
    Rappeler la loi de Fourier. Interpréter son signe. Donner une signification physique de $j(x, t)$ et préciser son unité. Quelle est la dimension de la conductivité thermique ? En déduire son unité dans le système international.
][
    Loi de Fourier : $va(j) = -lambda grad T$, soit ici $j(x, t) = -lambda pdv(T, x)$.

    Le signe $-$ traduit le sens du transfert thermique, du chaud vers le froid : $va(j)$ est opposé au gradient de température, qui est dirigé vers les températures croissantes.

    $j(x, t)$ est la puissance thermique qui traverse une surface unité orthogonale à $ex$, à l'abscisse $x$ : elle s'exprime en $unit("W/m^2")$.

    Une puissance a pour dimension $sans(M L^2 T^(-3))$, donc $[j] = sans(M T^(-3))$ et
    $ [lambda] = ([j]) / ([pdv(T, x, style: "horizontal")]) = (sans(M T^(-3))) / (sans(Theta L^(-1))) = sans(M L T^(-3) Theta^(-1)) $
    La conductivité thermique s'exprime donc en $unit("kg m/s^3/K")$, c'est-à-dire en $unit("W/m/K")$.
]

#question[
    À l'aide d'un bilan d'énergie thermique sur la tranche comprise entre les abscisses $x$ et $x + dd(x)$ du mur, établir l'équation de diffusion thermique, c'est-à-dire l'équation différentielle régissant l'évolution de la température $T(x, t)$ à l'intérieur du mur en fonction de $rho$, $c$ et $lambda$.
][
    Le système est la tranche de mur de volume $S dd(x)$, immobile et sans source interne. Le premier principe entre $t$ et $t + dd(t)$ s'écrit
    $
        rho S dd(x) c (T(x, t + dd(t)) - T(x, t)) & = j(x, t) S dd(t) - j(x + dd(x), t) S dd(t) \
        rho c S dd(x) pdv(T, t) dd(t) & = -pdv(j, x) S dd(x) dd(t)
    $
    donc $rho c pdv(T, t) = -pdv(j, x)$. Avec la loi de Fourier $j = -lambda pdv(T, x)$ et $lambda$ uniforme :
    $ rho c pdv(T, t) = lambda pdv(T, x, 2) $
    ou encore $pdv(T, t) = D_"th" pdv(T, x, 2)$ avec $D_"th" = lambda/(rho c)$.
]

== Étude du régime stationnaire

#question[
    Rappeler la signification de « régime stationnaire ».
][
    En régime stationnaire, les grandeurs qui décrivent le système ne dépendent pas du temps : $T(x, t) = T(x)$ et $j(x, t) = j(x)$.
]

#question[
    Les températures de surface seront prises égales à celles des thermostats. Résoudre l'équation de la diffusion thermique et déterminer alors $T(x)$ la température à l'intérieur du mur à l'abscisse $x$. Tracer $T(x)$.
][
    En régime stationnaire, $dv(T, x, 2) = 0$ : $T(x)$ est une fonction affine. Avec $T(0) = T_"int"$ et $T(L) = T_"ext"$ :
    $ T(x) = T_"int" - (T_"int" - T_"ext") x/L $
    #align(center, droite(
        (0, 2.3),
        (4.4, 0.8),
        5.2,
        2.8,
        ((2.2, $L\/2$), (4.4, $L$)),
        ((2.3, $T_"int"$), (1.55, $T_"moy"$), (0.8, $T_"ext"$)),
        $x$,
        $T$,
        pointillés: ((2.2, 1.55), (4.4, 0.8)),
    ))
]

#question[
    Définir et exprimer la température moyenne du mur notée $T_"moy"$. Indiquer la position particulière $x_p$ où la température est égale à la température moyenne.
][
    $
        T_"moy" = 1/L integral_0^L T(x) dd(x) = T_"int" - (T_"int" - T_"ext")/L^2 times L^2/2 = (T_"int" + T_"ext")/2
    $
    $T(x_p) = T_"moy"$ donne $x_p = L/2$ : la température moyenne est celle du milieu du mur.
]

#question[
    Exprimer la densité de flux $j(x)$ qui traverse le mur. Que remarquez-vous ?
][
    $ j(x) = -lambda dv(T, x) = lambda (T_"int" - T_"ext")/L $
    La densité de flux ne dépend pas de $x$ : en régime stationnaire et sans source, le flux thermique se conserve à la traversée du mur. Elle est positive pour $T_"int" > T_"ext"$ : la chaleur va de l'intérieur vers l'extérieur.
]

#question[
    Calculer la puissance $P$ que le radiateur doit fournir afin de maintenir la température intérieure à #quan[20 °C] pour une température extérieure de #quan[10 °C]. Commenter ce résultat par rapport au radiateur installé.
][
    La température de la pièce est constante si le radiateur compense exactement le flux qui s'échappe par les murs, de surface $S_p$ :
    $ P = j S_p = (lambda S_p (T_"int" - T_"ext"))/L = (#num("1.5") times 65 times 10)/#num("0.15") = #qty(n.dT / n.R / 1000, "kW") $
    C'est plus de trois fois la puissance maximale du radiateur installé (#quan[2 kW]), qui ne suffit donc pas. À pleine puissance, il ne maintient qu'un écart $T_"int" - T_"ext" = #qty(calc.round(n.P * n.R, digits: 1), "K")$, soit #quan[13 °C] dans la pièce. Il faut isoler.
]

== Résistance thermique

#grid(
    columns: (1fr, auto),
    column-gutter: 1cm,
    align: horizon,
    [
        On définit en électricité la résistance d'un conducteur ohmique en convention récepteur par $display(R = (Delta V)/I)$ où $Delta V$ est la différence de potentiels aux bornes de la résistance et $I$ l'intensité du courant électrique qui traverse le conducteur (@résistance).
    ],
    [#figure(résistance, caption: [Résistance.]) <résistance>],
)

#question[
    Rappeler l'expression de la loi d'Ohm locale pour un conducteur de conductivité électrique $gamma$. En faisant l'analogie entre la loi d'Ohm et la loi de Fourier, indiquer à quelles grandeurs thermodynamiques sont analogues la conductivité électrique, la densité de courant électrique, le potentiel électrique et l'intensité du courant. Donner cette réponse sous la forme d'un tableau récapitulatif.
][
    #block(breakable: false)[
        Loi d'Ohm locale : $va(j)_"él" = gamma va(E) = -gamma grad V$ en régime stationnaire. Elle a la même forme que la loi de Fourier $va(j) = -lambda grad T$.
        #align(center, table(
            columns: 2,
            stroke: none,
            inset: (x: 0.8em, y: 0.4em),
            table.header([Électricité], table.vline(), [Thermique]),
            table.hline(),
            [conductivité électrique $gamma$], [conductivité thermique $lambda$],
            [densité de courant électrique $va(j)_"él"$ ($unit("A/m^2")$)], [densité de flux thermique $va(j)$ ($unit("W/m^2")$)],
            [potentiel électrique $V$], [température $T$],
            [intensité $I = integral.double va(j)_"él" dot va(dd(S))$ ($unit("A")$)], [flux thermique $Phi = integral.double va(j) dot va(dd(S))$ ($unit("W")$)],
        ))
    ]
]

#question[
    Par analogie, donner l'expression de la résistance thermique $R_"mur"$ du mur étudié. Préciser son unité et calculer sa valeur.
][
    La résistance électrique d'un conducteur de longueur $L$ et de section $S$ est $R = L/(gamma S)$. Par analogie, pour les murs de la pièce, de surface $S_p$ :
    $ R_"mur" = (T_"int" - T_"ext")/Phi = L/(lambda S_p) = #num("0.15")/(#num("1.5") times 65) = #qty(n.R, "K/W", chiffres: 3) $
    La puissance calculée pour le radiateur s'écrit bien $P = (T_"int" - T_"ext")/R_"mur"$.
]

= Deuxième partie : modélisation électrique

Dans cette partie, on travaillera avec la température moyenne du mur. On modélise l'ensemble du système, composé de la pièce, du mur et du radiateur, par un réseau électrique. Le but est d'étudier le comportement dynamique de ce système via sa fonction de transfert.

== Circuit électrique

Dans l'approche électrique, la modélisation du système conduit au circuit électrique donné @modèle.

#figure(modèle(), caption: [Modèle électrique.]) <modèle>

#question[
    Justifier cette modélisation électrique par rapport à notre étude thermique de la première partie. Expliciter les valeurs de $i(t)$, $R_1$, $R_2$, $C_1$, $C_2$, $u_1(t)$ et $u_2(t)$, en fonction des grandeurs $P$, $R_"mur"$, $C$, $C_"mur"$, la température de la pièce $T(t)$, la température moyenne du mur $T_"moy" (t)$ et la température extérieure $T_"ext"$.
][
    On décrit le mur par sa seule température moyenne $T_"moy"$, celle de son milieu $x = L/2$. Toute sa capacité thermique y est concentrée, entre deux demi-murs de résistances $R_1$ (côté pièce) et $R_2$ (côté extérieur). Les bilans d'énergie de la pièce et du mur s'écrivent alors
    $
        C dv(T, t) & = P - (T - T_"moy")/R_1 \
        C_"mur" dv(T_"moy", t) & = (T - T_"moy")/R_1 - (T_"moy" - T_"ext")/R_2
    $
    Écrire un flux proportionnel à l'écart de température dans chaque demi-mur suppose l'ARQS, donc des variations lentes. Comme $T_"ext"$ est constante, ce sont les lois des nœuds du circuit de la @modèle, la masse représentant l'extérieur, avec :
    - $i(t) = P$, la puissance fournie par le radiateur ;
    - $C_1 = C$ et $C_2 = C_"mur"$ ;
    - $u_1(t) = T(t) - T_"ext"$ et $u_2(t) = T_"moy" (t) - T_"ext"$ ;
    - $R_1 = R_2 = R_"mur"/2$ : chaque demi-mur a une épaisseur $L/2$ (confirmé à la question suivante).
]

#question[
    Que devient ce circuit électrique en régime permanent continu ? Exprimer alors la tension $u_2(t -> infinity)$. Quelle valeur attribueriez-vous à $R_1$ et à $R_2$ en fonction de $R_"mur"$ ?
][
    #block(breakable: false)[
        En régime permanent continu, les condensateurs se comportent comme des interrupteurs ouverts : il reste la source, qui débite l'intensité constante $I_0$ dans $R_1$ et $R_2$ en série. Alors
        $ u_2(infinity) = R_2 I_0 quad "et" quad u_1(infinity) = (R_1 + R_2) I_0 $
    ]
    La première partie donne, en régime stationnaire, $T_"int" - T_"ext" = R_"mur" P$ et $T_"moy" - T_"ext" = (T_"int" - T_"ext")/2 = R_"mur"/2 P$. Par identification, $R_1 + R_2 = R_"mur"$ et $R_2 = R_"mur"/2$, donc
    $ R_1 = R_2 = R_"mur"/2 $
]

== Établissement de l'expression d'une impédance

Afin d'étudier le comportement du circuit en régime variable, on se place en régime sinusoïdal forcé $x(t)$ de pulsation $omega$ dont la grandeur complexe associée est notée $underline(x)(t)$ et l'amplitude complexe est $underline(X)$ avec :
$
    x(t) & = X_0 cos(omega t + phi) = "Re"(underline(x)(t)) \
    underline(x)(t) & = X_0 e^(j(omega t + phi)) = underline(X) e^(j omega t) \
    underline(X) & = X_0 e^(j phi)
$

La référence de phase sera prise sur la grandeur $i(t)$ délivrée par le générateur de courant :
$ i(t) = I_0 cos(omega t) $

#question[
    Exprimer l'impédance $underline(Z_2)$ relative à l'association de la résistance $R_2$ avec le condensateur de capacité $C_2$.
][
    $R_2$ et $C_2$ sont en parallèle :
    $ 1/underline(Z_2) = 1/R_2 + j C_2 omega quad "donc" quad underline(Z_2) = R_2/(1 + j R_2 C_2 omega) $
]

#question[
    Exprimer l'impédance $underline(Z_1)$ relative à l'association de la résistance $R_1$ avec l'impédance $underline(Z_2)$.
][
    $R_1$ et $underline(Z_2)$ sont en série :
    $ underline(Z_1) = R_1 + R_2/(1 + j R_2 C_2 omega) = (R_1 + R_2 + j R_1 R_2 C_2 omega)/(1 + j R_2 C_2 omega) $
]

#question[
    Exprimer le lien entre $underline(i)(t)$, $underline(u_1)(t)$, $underline(Z_1)$, $C_1$ et $omega$.
][
    Le courant $underline(i)$ se partage entre $C_1$ et $underline(Z_1)$, tous deux soumis à la tension $underline(u_1)$ :
    $ underline(i)(t) = (1/underline(Z_1) + j C_1 omega) underline(u_1)(t) $
]

#question[
    En déduire que la relation reliant $underline(U_1)(j omega)$ à $I_0$ est donnée par :
    #math.equation(block: true, numbering: "(1)", $
        underline(U_1)(j omega) = (1 + j (R_1 R_2)/(R_1 + R_2) C_2 omega)/(1 + j((R_1 + R_2) C_1 + R_2 C_2) omega - R_1 R_2 C_1 C_2 omega^2) (R_1 + R_2) I_0
    $) <U1>
][
    La référence de phase étant prise sur $i(t)$, $underline(I) = I_0$. La relation précédente donne
    $
        underline(U_1) = underline(Z_1)/(1 + j C_1 omega underline(Z_1)) I_0 & = (R_1 + R_2 + j R_1 R_2 C_2 omega)/(1 + j R_2 C_2 omega + j C_1 omega (R_1 + R_2 + j R_1 R_2 C_2 omega)) I_0 \
        & = (R_1 + R_2 + j R_1 R_2 C_2 omega)/(1 + j ((R_1 + R_2) C_1 + R_2 C_2) omega - R_1 R_2 C_1 C_2 omega^2) I_0
    $
    et on obtient @U1 en factorisant $R_1 + R_2$ au numérateur.
]

== Exploitation

#question[
    Vérifier la cohérence entre la fonction donnée par @U1 et les comportements du circuit pour les hautes et basses fréquences. Exprimer en fonction des données, $underline(U_10)$, la valeur de $underline(U_1)(j omega)$ pour $omega = 0$.
][
    *Basses fréquences.* Les condensateurs se comportent comme des interrupteurs ouverts, $I_0$ traverse $R_1$ et $R_2$ en série et $underline(U_1) = (R_1 + R_2) I_0$. L'expression @U1 donne la même chose pour $omega -> 0$ :
    $ underline(U_10) = (R_1 + R_2) I_0 $

    *Hautes fréquences.* Les condensateurs se comportent comme des fils, $C_1$ court-circuite la source et $underline(U_1) -> 0$. En ne gardant que les termes de plus haut degré dans @U1 :
    $ underline(U_1) tilde.op (j R_1 R_2 C_2 omega)/(-R_1 R_2 C_1 C_2 omega^2) I_0 = I_0/(j C_1 omega) -->_(omega -> infinity) 0 $
    Tout le courant passe dans $C_1$, dont l'impédance tend vers zéro : c'est cohérent.
]

#question[
    Vérifier les comportements limites lorsque $C_2$ tend vers zéro puis vers l'infini.
][
    *$C_2 -> 0$.* L'expression @U1 devient
    $ underline(U_1) = (R_1 + R_2)/(1 + j (R_1 + R_2) C_1 omega) I_0 $
    C'est l'impédance de $C_1$ en parallèle avec $R_1 + R_2$ : le condensateur $C_2$, d'impédance infinie, est un interrupteur ouvert. Le mur n'a plus d'inertie, seulement une résistance.

    *$C_2 -> infinity$* (à $omega != 0$ fixé). On ne garde que les termes proportionnels à $C_2$ :
    $ underline(U_1) -> (j R_1 R_2 C_2 omega)/(j R_2 C_2 omega - R_1 R_2 C_1 C_2 omega^2) I_0 = R_1/(1 + j R_1 C_1 omega) I_0 $
    C'est l'impédance de $C_1$ en parallèle avec $R_1$ : le condensateur $C_2$, d'impédance nulle, est un fil qui court-circuite $R_2$. Le mur, d'inertie infinie, garde une température constante.
]

#question[
    On appelle fonction de transfert $display(underline(H)(j omega) = (underline(U_1)(j omega))/underline(U_10))$. Quelle est la nature du filtre ?
][
    $underline(H) -> 1$ en basse fréquence et $underline(H) -> 0$ en haute fréquence : c'est un *filtre passe-bas* (d'ordre 2, le dénominateur étant un polynôme de degré 2 en $j omega$).
]

#question[
    Exprimer la fonction de transfert $underline(H)(j omega)$ dans le cas où $R_1 = R_2 = 1/2 R$ et $C_2 = alpha C_1 = alpha C$.
][
    $R_1 + R_2 = R$, $(R_1 R_2)/(R_1 + R_2) = R/4$, $(R_1 + R_2) C_1 + R_2 C_2 = (1 + alpha/2) R C$ et $R_1 R_2 C_1 C_2 = alpha/4 (R C)^2$, donc
    $ underline(H)(j omega) = (1 + j alpha/4 R C omega)/(1 + j (1 + alpha/2) R C omega - alpha/4 (R C omega)^2) $
]

== Diagramme de Bode

#question[
    Établir les expressions des asymptotes de $underline(H)(j omega)$ en basse fréquence et haute fréquence. Tracer le diagramme de Bode asymptotique en précisant bien le point d'intersection.
][
    *Basses fréquences.* $underline(H) tilde.op 1$ : le gain est $G = #quan[0 dB]$ et la phase $phi = 0$.

    *Hautes fréquences.* $ underline(H) tilde.op (j alpha/4 R C omega)/(-alpha/4 (R C omega)^2) = 1/(j R C omega) $
    donc $G = -20 log(R C omega)$, droite de pente $-20$~dB/décade, et $phi = -pi/2$.

    Les deux asymptotes du gain se coupent lorsque $R C omega = 1$, en $G = #quan[0 dB]$ et
    $ omega_0 = 1/(R C) = 1/(#num("1.54e-3") times #num("1.25e5")) = #qty(1 / n.tau, "rad/s", chiffres: 2) $
    #align(center, grid(
        columns: 2,
        column-gutter: 1.2cm,
        ..(
            ($G$, ((0, 2), (2.4, 2), (4.6, 0.2)), ((2, [$0$ dB]),), [$-20$~dB/décade], (3.75, 1.45)),
            ($phi$, ((0, 2), (2.4, 2), (2.4, 0.6), (4.6, 0.6)), ((2, $0$), (0.6, $-pi/2$)), none, none),
        ).map(((axe, points, repères, texte, où)) => canvas({
            import cetz.draw: *
            line((0, 2), (5, 2), mark: _flèche, stroke: 0.6pt)
            line((0, 0), (0, 2.6), mark: _flèche, stroke: 0.6pt)
            content((5, 2), $log omega$, anchor: "west", padding: 0.1)
            content((0, 2.6), axe, anchor: "south", padding: 0.1)
            line(..points, stroke: 1.3pt + bleu)
            content((2.4, 2), $omega_0$, anchor: "south", padding: 0.15)
            for (y, nom) in repères { content((0, y), nom, anchor: "east", padding: 0.12) }
            if texte != none { content(où, text(size: 9pt, texte), anchor: "west") }
        })),
    ))
]

#question[
    #metadata(none) <q-bode-sans>En pratique, pour $alpha = 200$, on obtient le diagramme de Bode de la @bode-sans du *document réponse*. Mettre clairement en évidence, sur le diagramme de la @bode-sans du *document réponse*, des zones rectilignes. Interpréter ces zones et placer trois pulsations particulières $omega_1 < omega_2 < omega_3$.
][
    Le tracé complété est sur le document réponse. On y voit deux plateaux, à #quan[0 dB] et #quan[-6 dB], puis une droite de pente $-20$~dB/décade. Le passage d'un plateau à l'autre, étroit, s'approche par un segment de pente $-20$~dB/décade centré sur $G = #quan[-3 dB]$.

    - *$omega << omega_1$* : plateau à #quan[0 dB], $underline(H) approx 1$. La pièce et le mur suivent les variations du chauffage ; les deux condensateurs sont des interrupteurs ouverts.
    - *$omega_2 << omega << omega_3$* : plateau à #quan[-6 dB], soit $|underline(H)| = 1/2 = R_1/(R_1 + R_2)$. Le mur, de forte inertie, ne suit plus et garde une température constante ($C_2$ est un fil), alors que l'air de la pièce suit encore ($C_1$ est un interrupteur ouvert).
    - *$omega >> omega_3$* : droite de pente $-20$~dB/décade, $underline(H) approx 1/(j R C omega)$. L'air de la pièce ne suit plus non plus : toute la puissance passe dans $C_1$.

    Les pulsations particulières sont aux ruptures de pente. On lit
    $
        omega_1 approx #qty(f-sans.w1, "rad/s", chiffres: 1), quad omega_2 approx #qty(f-sans.w2, "rad/s", chiffres: 1, omit-unity-mantissa: true) quad "et" quad omega_3 approx #qty(f-sans.w3, "rad/s", chiffres: 1, omit-unity-mantissa: true)
    $
]

#question[
    Sous quelle forme pourrait-on mettre $underline(H)(j omega)$ en fonction de $omega$, $omega_1$, $omega_2$ et $omega_3$ ?
][
    La pente diminue de #quan[20 dB] par décade en $omega_1$ et en $omega_3$, qui viennent du dénominateur, et augmente d'autant en $omega_2$, qui vient du numérateur :
    $ underline(H)(j omega) = (1 + j omega/omega_2)/((1 + j omega/omega_1)(1 + j omega/omega_3)) $
    Par identification avec l'expression de $underline(H)$ en fonction de $alpha$, $omega_2 = 4/(alpha R C) = #qty(f-sans.w2, "rad/s", chiffres: 2)$. Comme $alpha >> 1$, on a aussi $omega_1 approx 2/(alpha R C) = #qty(2 / n.alpha / n.tau, "rad/s", chiffres: 2)$ et $omega_3 approx 2/(R C) = #qty(2 / n.tau, "rad/s", chiffres: 2)$, en accord avec les valeurs lues.
]

#question[
    Définir la pulsation de coupure du filtre et donner sa valeur. Estimer la durée $tau$ du régime transitoire.
][
    La pulsation de coupure $omega_c$ est celle pour laquelle $|underline(H)| = (|underline(H)|_"max")/sqrt(2)$, c'est-à-dire $G = G_"max" - #quan[3 dB] = #quan[-3 dB]$. On lit sur la @bode-sans :
    $ omega_c approx #qty(f-sans.wc, "rad/s", chiffres: 1) $
    La durée du régime transitoire est de l'ordre de
    $ tau approx 1/omega_c approx #qty(1 / f-sans.wc, "s", chiffres: 2) approx #quan[4 h] $
    C'est bien plus que les #quan[10 min] trouvées en ne tenant compte que de l'air : l'inertie des murs impose la durée de la mise en température.
]

= Troisième partie : isolation

Afin de limiter sa consommation énergétique, le propriétaire décide d'isoler la pièce.

== Importance de l'isolation

Le propriétaire peut disposer l'isolant à l'intérieur ou à l'extérieur du mur. Pour cela, il recouvre les murs d'un isolant de faible capacité thermique, de conductivité thermique $lambda_i = #num("0.05")$ SI et d'épaisseur $e = #quan[5 cm]$.

#question[
    Calculer la résistance thermique $R_i$ relative à l'isolation de la pièce. Comparer cette valeur à $R_"mur"$. Par la suite, on prendra $R_i = beta R_"mur"$ avec $beta = 10$.
][
    $ R_i = e/(lambda_i S_p) = #num("0.05")/(#num("0.05") times 65) = #qty(n.Ri, "K/W", chiffres: 3) = #calc.round(n.Ri / n.R) R_"mur" $
    Trois fois moins épais que le mur, l'isolant est dix fois plus résistant, car il conduit trente fois moins bien la chaleur que le béton.
]

#question[
    Modifier le schéma électrique de la @modèle et proposer les deux montages correspondants.
][
    L'isolant a une capacité thermique négligeable : il ajoute seulement une résistance $R_i$, traversée par le même flux que le demi-mur auquel il est accolé, donc en série avec lui.

    *Isolation intérieure* : $R_i$ est entre la pièce et le mur.
    #align(center, modèle(
        amont: ($R_i$, $R_"mur"/2$),
        aval: ($R_"mur"/2$,),
        C1: $C$,
        C2: $C_"mur"$,
        i: $P$,
        u1: $T - T_"ext"$,
        u2: $T_"moy" - T_"ext"$,
    ))
    *Isolation extérieure* : $R_i$ est entre le mur et l'extérieur.
    #align(center, modèle(
        amont: ($R_"mur"/2$,),
        aval: ($R_"mur"/2$, $R_i$),
        C1: $C$,
        C2: $C_"mur"$,
        i: $P$,
        u1: $T - T_"ext"$,
        u2: $T_"moy" - T_"ext"$,
    ))
]

#question[
    Déterminer la puissance nécessaire $P_"min"$ afin de maintenir une température dans la pièce de #quan[20 °C] pour une température extérieure de #quan[10 °C].
][
    En régime permanent, toutes les résistances sont en série, quelle que soit la position de l'isolant :
    $ P_"min" = (T_"int" - T_"ext")/(R_"mur" + R_i) = (T_"int" - T_"ext")/((1 + beta) R_"mur") = 10/(11 times #num("1.54e-3")) = #qty(arrondi-significatif(n.dT / (11 * n.R), 2), "W") $
    C'est onze fois moins que sans isolation : le radiateur de #quan[2 kW] suffit désormais.
]

== Isolation intérieure ou extérieure

#question[
    Choisir un type d'isolation intérieure ou extérieure en précisant clairement votre choix sur la copie.
][
    Le choix est libre. Ce corrigé traite les deux cas ; un seul était demandé.
]

#question[
    Déterminer, en régime permanent, les différentes tensions $U_10$ et $U_20$ en fonction de $beta$, $R$ et $I_0$.
][
    On pose $R = R_"mur"$. Les condensateurs sont des interrupteurs ouverts, $I_0$ traverse toutes les résistances. Dans les deux cas,
    $ U_10 = (R/2 + beta R + R/2) I_0 = (1 + beta) R I_0 $
    $U_20$ est la tension aux bornes des résistances situées entre le mur et l'extérieur :
    - isolation intérieure : $U_20 = R/2 I_0$ ;
    - isolation extérieure : $U_20 = (1/2 + beta) R I_0$.

    Pour $U_10 = #quan[10 K]$, on a $U_20 = #qty(calc.round(0.5 / 11 * 10, digits: 1), "K")$ avec l'isolation intérieure et $#qty(10.5 / 11 * 10, "K", chiffres: 2)$ avec l'isolation extérieure : le mur est à peu près à la température extérieure dans le premier cas, à celle de la pièce dans le second.
]

#question[
    Donner la nouvelle expression de $underline(H)(j omega)$ en fonction de $alpha$, $beta$, $R$, $C$ et $I_0$.
][
    Il suffit de remplacer $R_1$ et $R_2$ dans @U1 par les résistances totales situées de part et d'autre de $C_2$. Dans les deux cas, $R_1 + R_2 = (1 + beta) R$ et $R_1 R_2 = R/2 (1/2 + beta) R = (1 + 2 beta)/4 R^2$. Seul change le terme $R_2 C_2$.

    *Isolation intérieure* ($R_1 = (1/2 + beta) R$ et $R_2 = R/2$) :
    $
        underline(H)(j omega) = (1 + j (alpha (1 + 2 beta))/(4 (1 + beta)) R C omega)/(1 + j (1 + beta + alpha/2) R C omega - (alpha (1 + 2 beta))/4 (R C omega)^2)
    $
    *Isolation extérieure* ($R_1 = R/2$ et $R_2 = (1/2 + beta) R$) :
    $
        underline(H)(j omega) = (1 + j (alpha (1 + 2 beta))/(4 (1 + beta)) R C omega)/(1 + j (1 + beta + (alpha (1 + 2 beta))/2) R C omega - (alpha (1 + 2 beta))/4 (R C omega)^2)
    $
    $underline(H)$ ne dépend pas de $I_0$, et on retrouve bien l'expression sans isolation pour $beta = 0$.
]

#question[
    #metadata(none) <q-bode-avec>On obtient, comme diagrammes de Bode, les figures #ref(<bode-avec>, supplement: none) a) et #ref(<bode-avec>, supplement: none) b) du document réponse. Indiquer sur la copie et encadrer sur le document réponse celle qui correspond à votre choix d'isolation. Relever la pulsation de coupure correspondant à ce choix et en déduire le temps de réponse $tau_i$ de votre système. Commenter ce résultat par rapport au cas sans isolation et analyser votre choix sur le placement de l'isolant.
][
    Entre les pulsations où le mur ne suit plus et celles où l'air ne suit plus, $C_2$ est un fil, $C_1$ un interrupteur ouvert et $|underline(H)| = R_1/(R_1 + R_2)$. Ce plateau permet d'identifier les courbes :
    - isolation intérieure : $|underline(H)| = (1 + 2 beta)/(2 (1 + beta)) = #num("0.95")$, soit #quan[-0.4 dB]. Le plateau se confond presque avec celui à #quan[0 dB] : c'est la *courbe a)* ;
    - isolation extérieure : $|underline(H)| = 1/(2 (1 + beta)) = 1/22$, soit #quan[-27 dB] : c'est la *courbe b)*.

    On relève la pulsation de coupure à #quan[-3 dB] et on en déduit $tau_i approx 1/omega_c$ :
    #align(center, table(
        columns: 4,
        stroke: none,
        align: (left, center, center, center),
        inset: (x: 0.9em, y: 0.4em),
        table.header([], table.vline(), [sans isolation], [intérieure, a)], [extérieure, b)]),
        table.hline(),
        $omega_c$,
        qty(f-sans.wc, "rad/s", chiffres: 1),
        qty(f-int.wc, "rad/s", chiffres: 2),
        qty(f-ext.wc, "rad/s", chiffres: 2),
        $tau_i$,
        [$#qty(1 / f-sans.wc, "s", chiffres: 2) approx #quan[4 h]$],
        [$#qty(1 / f-int.wc, "s", chiffres: 2) approx #quan[40 min]$],
        [$#qty(1 / f-ext.wc, "s", chiffres: 1) approx 5$ jours],
    ))

    *Isolation intérieure.* La réponse est environ six fois plus rapide que sans isolation : l'isolant sépare la pièce du mur, qu'il n'y a presque plus à chauffer. En contrepartie, la pièce se refroidit aussi vite qu'elle se réchauffe. Ce choix convient à un local chauffé par intermittence (résidence secondaire, salle de réunion).

    *Isolation extérieure.* La réponse est environ trente fois plus lente que sans isolation : il faut chauffer tout le mur, qui n'échange presque plus avec l'extérieur. Une fois chaud, le mur stocke l'énergie et amortit les variations de température (nuit, coupure du chauffage, canicule). Ce choix convient à un logement occupé en permanence.

    La puissance nécessaire en régime permanent est la même dans les deux cas.
]

= Quatrième partie : prise en compte des échanges à la surface

On prend en considération les échanges thermiques à la surface en contact avec l'air extérieur par la loi de Newton. On prendra pour le coefficient de transfert thermique de surface $k = 10$ SI.

#question[
    Rappeler la loi de Newton. Quelle peut être l'unité du coefficient $k$ ?
][
    La puissance thermique cédée par une paroi de surface $S$ et de température $T_"paroi"$ à un fluide de température $T_"fluide"$ loin de la paroi est proportionnelle à l'écart de température :
    $ Phi = k S (T_"paroi" - T_"fluide") $
    Le coefficient $k$ s'exprime donc en $unit("W/m^2/K")$.
]

#question[
    Établir la relation en $x = L$ entre le flux sortant de l'habitation $Phi$ et les données $k$, $S$, $T_"ext"$ et $T(L)$.
][
    Le flux thermique est continu en $x = L$ : celui qui sort du mur par conduction est celui que reçoit l'air extérieur,
    $ Phi = k S (T(L) - T_"ext") $
]

#question[
    Modéliser l'échange thermique en $x = L$ par une résistance thermique notée $R_e$. Comparer numériquement $R_e$ à $R_"mur"$ et à $R_i$.
][
    $T(L) - T_"ext" = Phi/(k S)$ : l'échange est modélisé par une résistance thermique $R_e = 1/(k S)$. Avec $S = S_p$ :
    $ R_e = 1/(k S_p) = 1/(10 times 65) = #qty(n.Re, "K/W", chiffres: 3) $
    $R_e = R_"mur"$ et $R_e = R_i/10$ : l'échange à la surface compte autant que le mur, mais reste petit devant l'isolant.
]

#question[
    Quelle est la conséquence principale de $R_e$ sur l'installation ? Calculer la nouvelle puissance à délivrer afin de maintenir la température intérieure à #quan[20 °C] pour une température extérieure de #quan[10 °C].
][
    #block(breakable: false)[
        $R_e$ s'ajoute en série aux autres résistances entre la pièce et l'extérieur : les pertes diminuent, et avec elles la puissance à fournir. Avec isolation :
        $ P' = (T_"int" - T_"ext")/(R_"mur" + R_i + R_e) = 10/(12 times #num("1.54e-3")) = #qty(arrondi-significatif(n.dT / (12 * n.R), 2), "W") $
    ]
    au lieu de #quan[590 W], soit une baisse de #quan[8 %] seulement : l'isolant limite déjà le flux.

    Sans isolation, l'effet serait bien plus important : $P' = (T_"int" - T_"ext")/(2 R_"mur") = #qty(calc.round(n.dT / (2 * n.R) / 1000, digits: 2), "kW")$ au lieu de #quan[6.5 kW], soit deux fois moins.
]

#question[
    Comment modéliser la prise en considération du sol de la pièce ? Comment traduire l'influence de la présence d'une fenêtre dans la pièce ? Élaborer un modèle électrique plus complet de la pièce.
][
    *Sol.* Comme le mur, la dalle a une résistance $R_"sol"$ et une capacité thermique $C_"sol"$ : on la représente par une cellule $R_"sol"/2$, $C_"sol"$, $R_"sol"/2$ branchée entre la pièce et la terre, de température $T_"terre"$ presque constante. La tension $T_"terre" - T_"ext"$ est imposée par une source idéale de tension, qui se réduit à un fil si la terre est à la température extérieure.

    *Fenêtre.* Elle offre à la chaleur un autre chemin entre la pièce et l'extérieur : c'est une résistance $R_"fen"$ en parallèle avec le mur. Sa capacité thermique est négligeable.

    Modèle complet, avec isolation intérieure et échanges à la surface du mur :
    #align(center, circuit(length: 0.8cm, {
        import zap: *
        import cetz.draw: content, line
        let y = 2.9
        let étiquette(c, côté: "south") = (content: c, anchor: côté, distance: 5pt)
        // Sol, à gauche de la pièce.
        vsource("E", (-6.6, 0), (-6.6, y), scale: 0.8)
        line((-7.2, 0.9), (-7.2, 2), mark: _flèche, stroke: 0.6pt)
        content((-7.3, 1.45), $T_"terre" - T_"ext"$, anchor: "east")
        resistor("S1", (-6.6, y), (-4.2, y), label: (content: $R_"sol"/2$, distance: 4pt), scale: 0.8)
        capacitor("Cs", (-4.2, 0), (-4.2, y), label: étiquette($C_"sol"$), scale: 0.8)
        resistor("S2", (-4.2, y), (-1.8, y), label: (content: $R_"sol"/2$, distance: 4pt), scale: 0.8)
        // Pièce : radiateur, air et fenêtre.
        isource("I", (-1.8, 0), (-1.8, y), scale: 0.8)
        line((-1.8, 2.15), (-1.8, 2.5), mark: _flèche)
        content((-1.95, 2.35), $P$, anchor: "east")
        capacitor("C", (-0.3, 0), (-0.3, y), label: étiquette($C$), scale: 0.8)
        resistor("F", (1.2, 0), (1.2, y), label: étiquette($R_"fen"$), scale: 0.8)
        wire((-1.8, y), (2, y))
        content((-0.3, y + 0.15), $T$, anchor: "south")
        // Mur, à droite.
        resistor("M1", (2, y), (5.2, y), label: (content: $R_i + R_"mur"/2$, distance: 4pt), scale: 0.8)
        capacitor("Cm", (5.2, 0), (5.2, y), label: étiquette($C_"mur"$), scale: 0.8)
        content((5.2, y + 0.15), $T_"moy"$, anchor: "south")
        resistor("M2", (5.2, y), (8.4, y), label: (content: $R_"mur"/2 + R_e$, distance: 4pt), scale: 0.8)
        wire((8.4, y), (8.4, 0))
        wire((-6.6, 0), (8.4, 0))
        content((8.5, 0), $T_"ext"$, anchor: "west")
        for (k, x) in (-4.2, -1.8, -0.3, 1.2, 5.2).enumerate() {
            node("h" + str(k), (x, y))
            node("b" + str(k), (x, 0))
        }
    }))
    On traiterait le plafond comme le sol, et les fuites d'air comme la fenêtre.
]

#question[
    En revenant sur les photographies de la @photos, quel phénomène avons-nous négligé ?
][
    Le *rayonnement thermique* : les murs émettent un rayonnement infrarouge, que mesure justement la caméra. Ils perdent ainsi de l'énergie en plus des échanges avec l'air, et en reçoivent de leur environnement (Soleil, sol, bâtiments voisins).

    Les photographies montrent aussi que la température des façades n'est pas uniforme : fenêtres, mais aussi bandes chaudes au niveau des planchers, où l'isolation est interrompue (ponts thermiques). Le modèle à une dimension ne les décrit pas.
]

// -- Document réponse --------------------------------------------------------------

#pagebreak()
#titre-document(taille: 14pt)[Document réponse#if avec-corrigé [ complété] else [ à rendre avec la copie]]
#if not avec-corrigé [
    #v(0.5em)
    Nom : #box(width: 7cm, repeat[.])
]

== Question #numéro(<q-bode-sans>)

#figure(bode-sans, caption: [Diagramme de Bode sans isolation.]) <bode-sans>

== Question #numéro(<q-bode-avec>)

#figure(
    grid(
        columns: 2,
        column-gutter: 0.6cm,
        row-gutter: 0.5em,
        bode-a, bode-b,
        [a)#if avec-corrigé [ isolation intérieure]], [b)#if avec-corrigé [ isolation extérieure]],
    ),
    caption: [Diagrammes de Bode avec isolation. Il s'agit de déterminer à quels choix d'isolation correspondent les courbes a) ou b).],
) <bode-avec>
