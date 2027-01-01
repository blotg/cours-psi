#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "15.15",
    titre: "Démodulation d'amplitude",
    durée: 2,
)

#let utile = rgb("#c86400")
#let bruit = rgb("#c02080")
#let pointe(couleur) = (end: "stealth", fill: couleur, scale: 0.6)

// Un spectre : des listes de raies (fréquence en kHz, hauteur), le bruit en pointillés.
// L'axe vertical est gradué par `échelle`, placée à la hauteur 10. `taille` : les cm pour
// 100 kHz et pour une unité de hauteur.
#let spectre(raies, parasites: (), échelle: 100, nom: none, taille: (0.76, 0.115), autres: none) = canvas(length: 1cm, {
    import cetz.draw: *
    let (kx, ky) = (taille.at(0) / 100, taille.at(1))
    let P(f, a) = (f * kx, a * ky)
    let (large, haut) = (550, 16)
    for f in range(0, large + 1, step: 50) { line(P(f, 0), P(f, haut), stroke: 0.4pt + luma(78%)) }
    for a in range(0, haut + 1, step: 2) { line(P(0, a), P(large, a), stroke: 0.4pt + luma(78%)) }
    line((0, 0), P(large + 10, 0), mark: pointe(black), stroke: 0.6pt)
    line((0, 0), P(0, haut + 1), mark: pointe(black), stroke: 0.6pt)
    for f in range(0, 501, step: 100) { content(P(f, 0), anchor: "north", padding: 0.08, text(8pt)[#f]) }
    line((-0.06, 10 * ky), (0.06, 10 * ky), stroke: 0.6pt)
    content(P(0, 10), anchor: "east", padding: 0.1, text(8pt)[#échelle])
    for (f, a) in parasites {
        line(P(f, 0), P(f, a), stroke: (paint: bruit, thickness: 1pt, dash: "densely-dotted"))
        rect((rel: (-0.055, -0.055), to: P(f, a)), (rel: (0.055, 0.055), to: P(f, a)), fill: bruit, stroke: none)
    }
    for (f, a) in raies {
        line(P(f, 0), P(f, a), stroke: 1.1pt + utile)
        circle(P(f, a), radius: 0.065, fill: utile, stroke: none)
    }
    if nom != none { content(P(large / 2, haut + 1), anchor: "south", padding: 0.05, text(9pt, nom)) }
    if autres != none { autres(P) }
})

// Le signal modulé (porteuse d'amplitude 10, taux de modulation 0,6), puis le bruit.
#let (fp, fm) = (200, 10)
#let modulé = ((fp - fm, 3), (fp, 10), (fp + fm, 3))
#let parasites = ((50, 13), (250, 3), (300, 6), (400, 11), (450, 6))
// Le produit par la porteuse : chaque raie f donne |f − fp| et f + fp ; les deux bandes
// latérales s'ajoutent en fm.
#let basses = ((0, 10), (fm, 3 + 3))
#let hautes = modulé.map(((f, a)) => (f + fp, a))

#let spectre-reçu = spectre(modulé, parasites: parasites, échelle: 10, nom: [spectre de $u_1$], taille: (1, 0.17), autres: P => {
    import cetz.draw: *
    let nom(f, a, corps, couleur) = content(P(f, a), anchor: "south", padding: 0.07, text(8.5pt, couleur, corps))
    for ((f, a), lettre) in parasites.zip(("a", "b", "c", "d", "e")) { nom(f, a + 0.2, $f_lettre$, bruit) }
    nom(fp, 10.3, $f_"p"$, utile)
    // Les bandes latérales, trop serrées pour être nommées sur place.
    for (f, x, corps) in ((fp - fm, 132, $f_"p" - f_"m"$), (fp + fm, 278, $f_"p" + f_"m"$)) {
        nom(x, 13.5, corps, utile)
        line(P(x, 13.7), (rel: (if f < fp { -0.06 } else { 0.06 }, 0.1), to: P(f, 3)), mark: pointe(utile), stroke: 0.5pt + utile)
    }
    content(P(560, 0), anchor: "west", padding: 0.08, text(8.5pt)[$f$ (#unit("kHz"))])
    content(P(0, 17), anchor: "south", padding: 0.05, text(8.5pt)[amplitude])
})

// La chaine de démodulation, de l'antenne au signal u5.
#let chaine = canvas(length: 1cm, {
    import cetz.draw: *
    set-style(stroke: 0.7pt)
    let flèche(a, b, nom) = {
        line(a, b, stroke: 0.7pt + blue, mark: pointe(blue))
        if nom != none { content((a, 50%, b), anchor: "south", padding: 0.08, text(9pt, blue, nom)) }
    }
    let légende(p, corps, ancre: "south") = content(p, anchor: ancre, text(9pt, align(center, par(leading: 0.4em, corps))))
    // Les ondes reçues : des arcs centrés sur la source.
    let ondes(y, couleur, tirets, nom, ancre) = {
        for k in range(1, 6) {
            arc((-1.35 + 0.16 * k, y), start: -20deg, stop: 20deg, radius: 0.16 * k, anchor: "arc-center", stroke: (paint: couleur, thickness: 1.3pt, dash: tirets))
        }
        content((-0.95, if ancre == "south" { y + 0.32 } else { y - 0.32 }), anchor: ancre, text(8.5pt, couleur, nom))
    }
    ondes(2.0, bruit, "densely-dotted", [Bruit], "south")
    ondes(1.35, utile, none, [Onde radio], "north")
    // L'antenne.
    line((0.3, 1.45), (0.0, 2.05), (0.6, 2.05), close: true)
    line((0.3, 2.05), (0.3, 0))
    légende((0.3, 2.15), [Antenne])
    flèche((0.3, 0), (1.3, 0), $u_1$)
    // Le pré-amplificateur.
    line((1.3, -0.5), (1.3, 0.5), (2.05, 0), close: true)
    légende((1.65, -0.6), [Pré-amplificateur], ancre: "north")
    flèche((2.05, 0), (3.55, 0), $u_2$)
    // Un filtre : trois ondes, des hautes fréquences (en haut) aux basses ; celles qu'il coupe sont barrées.
    let filtre(x, coupées, nom) = {
        rect((x, -0.45), (x + 0.9, 0.45))
        for (y, coupée) in (0.24, 0, -0.24).zip(coupées) {
            let couleur = if coupée { red } else { green.darken(30%) }
            line(..range(21).map(i => (x + 0.15 + 0.6 * i / 20, y + 0.06 * calc.sin(i / 20 * 360deg))), stroke: 0.7pt + couleur)
            if coupée { line((x + 0.3, y - 0.1), (x + 0.6, y + 0.1), stroke: 0.7pt + couleur) }
        }
        légende((x + 0.45, 0.55), nom)
    }
    filtre(3.55, (true, false, true), [Filtre \ passe-bande])
    flèche((4.45, 0), (5.85, 0), $u_3$)
    // Le mélangeur et le GBF.
    circle((6.3, 0), radius: 0.45)
    for a in (45deg, 135deg) { line((6.3 + 0.45 * calc.cos(a), 0.45 * calc.sin(a)), (6.3 - 0.45 * calc.cos(a), -0.45 * calc.sin(a))) }
    légende((6.3, 0.55), [Mélangeur])
    circle((6.3, -1.45), radius: 0.4)
    line(..range(21).map(i => (6.08 + 0.44 * i / 20, -1.45 + 0.13 * calc.sin(i / 20 * 360deg))))
    content((6.75, -1.45), anchor: "west", padding: 0.05, text(9pt)[GBF])
    line((6.3, -1.05), (6.3, -0.45), stroke: 0.7pt + blue, mark: pointe(blue))
    content((6.3, -0.75), anchor: "east", padding: 0.1, text(9pt, blue, $u'_3$))
    flèche((6.75, 0), (8.15, 0), $u_4$)
    filtre(8.15, (true, true, false), [Filtre \ passe-bas])
    flèche((9.05, 0), (9.85, 0), $u_5$)
})

Le signal $u(t)$ modulé en amplitude est émis sous forme d'onde radio contenant les fréquences $f_"p"$, $f_"p" + f_"m"$ ainsi que $f_"p" - f_"m"$. Une antenne capte ce signal, mais également du bruit contenant les fréquences $f_"a"$, $f_"b"$, $f_"c"$, $f_"d"$ et $f_"e"$. Le spectre du signal $u_1 (t)$ généré par l'antenne est tracé ci-dessous.

#grid(
    columns: (auto, auto),
    column-gutter: 1fr,
    align: horizon,
    spectre-reçu, chaine,
)

Le signal $u_1 (t)$ capté est envoyé successivement au travers :
- d'un pré-amplificateur de gain $A = 10$,
- d'un filtre passe-bande idéal de bande passante $[#quan[175 kHz], #quan[225 kHz]]$,
- d'un mélangeur produisant un signal $u_4 (t) = k u_3 (t) times u'_3 (t)$ avec $k = #quan[0.1 /V]$ et $u'_3 (t) = U_"p" cos(2 pi f_"p" t)$,
- d'un filtre passe-bas idéal de fréquence de coupure $f_"c" = #quan[60 kHz]$.

// Cahier : les spectres D et E sont gradués à 100. Avec k = 0,1 V⁻¹, la porteuse de u4 a pour
// amplitude k × 100 × 10/2 = 50 : le facteur 1/2 du produit de cosinus y est oublié.
Les spectres des signaux $u_2 (t)$, $u_3 (t)$, $u'_3 (t)$, $u_4 (t)$ et $u_5 (t)$ sont représentés ci-dessous. Les titres des axes ont été retirés pour plus de clarté.

#let rangée(..spectres) = align(center, grid(columns: spectres.pos().len(), column-gutter: 1.6em, ..spectres))
#rangée(
    spectre(modulé, nom: [Spectre A]),
    spectre(modulé, parasites: parasites, nom: [Spectre B]),
    spectre(((fp, 10),), échelle: 10, nom: [Spectre C]),
)
#rangée(
    spectre(basses, échelle: 50, nom: [Spectre D]),
    spectre(basses + hautes, échelle: 50, nom: [Spectre E]),
)

Attribuer un des spectres proposés ci-dessus à chaque signal :

#set par(justify: false)
#set grid.cell(breakable: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [Spectre B])[$u_2 (t)$][
        Spectre B. Le pré-amplificateur multiplie toutes les amplitudes par 10 sans changer les fréquences.
    ],
    question(réponse: [Spectre A])[$u_3 (t)$][
        Spectre A. Le filtre passe-bande ne garde que $f_"p" - f_"m"$, $f_"p"$ et $f_"p" + f_"m"$, soit 190, 200 et #quan[210 kHz].
    ],
    question(réponse: [Spectre C])[$u'_3 (t)$][
        Spectre C. C'est une sinusoïde de fréquence $f_"p" = #quan[200 kHz]$ : une seule raie.
    ],
)
#grid(
    columns: (2fr, 1fr),
    column-gutter: 1em,
    // Cahier : les bandes latérales donnent « 2 f_p + f_m » dans les deux cas, au lieu de 2 f_p ± f_m.
    question(réponse: [Spectre E])[$u_4 (t)$][
        Spectre E. Une composante d'amplitude $a$ et de fréquence $f$ de $u_3$ donne en sortie du mélangeur
        $ k a cos(2 pi f t) times U_"p" cos(2 pi f_"p" t) = (k a U_"p")/2 (cos(2 pi (f - f_"p") t) + cos(2 pi (f + f_"p") t)) $
        - $f = f_"p"$ donne une composante continue et une composante à $2 f_"p" = #quan[400 kHz]$, d'amplitude $1/2 times #num("0.1") times 100 times 10 = 50$ ;
        - $f = f_"p" plus.minus f_"m"$ donnent toutes deux une composante à $f_"m" = #quan[10 kHz]$, et une autre à #box($2 f_"p" plus.minus f_"m"$).
    ],
    question(réponse: [Spectre D])[$u_5 (t)$][
        Spectre D. Le filtre passe-bas ne garde que les fréquences inférieures à #quan[60 kHz] : la composante continue et celle à $f_"m"$, la fréquence du signal à transmettre.
    ],
)
