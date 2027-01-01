#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl, réaction

#show: entrainement.with(
    numéro: "30.6",
    titre: "Corrosion d'une lame de magnésium",
    durée: 2,
    sans-calculatrice: true,
)

// Allures, sans échelle. Une branche part de `départ`, suit l'axe jusqu'à `seuil`,
// puis va jusqu'à `fin` = (x, y). `points` : (abscisse, potentiel, côté).
#let allure(branches, points, dessin: none) = canvas(length: 1cm, {
    import cetz.draw: *
    let axe = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line((-0.2, 0), (3.25, 0), ..axe)
    content((3.28, 0), anchor: "west", text(8pt)[$E$ (V)])
    line((0, -1.1), (0, 1.2), ..axe)
    content((0.08, 1.15), anchor: "west", text(9pt, $i$))
    for (départ, seuil, fin, espèces, sens, à) in branches {
        let (xf, yf) = fin
        let courbe(u) = (seuil + (xf - seuil) * u, yf * calc.pow(u, 2.6))
        line((départ, 0), ..range(21).map(k => courbe(k / 20)), stroke: 1.2pt)
        réaction(courbe(calc.pow(à, 1 / 2.6)), ..espèces, sens: sens, demi: 0.22)
    }
    for (x, nom, côté) in points {
        circle((x, 0), radius: 0.05, fill: black)
        content((x, 0.1 * côté), anchor: if côté > 0 { "south" } else { "north" }, text(8pt, num(nom)))
    }
    dessin
})

#let (Mg, Mg2, H, H2) = (ce("Mg"), ce("Mg^2+"), ce("H+"), ce("H2"))
// Le diagramme correct ; dans la solution, sans les valeurs des potentiels.
#let bonne(dessin: none) = allure(
    (
        (0.6, 0.6, (1.75, 1.1), (Mg, Mg2), 1, 0.8),
        (2.5, 2.1, (1.35, -1.05), (H2, H), -1, 0.87),
    ),
    if dessin == none { ((0.6, "-2.55", 1), (2.1, "-0.34", 1), (2.5, "-0.24", -1)) } else { () },
    dessin: dessin,
)

Le but de l'exercice est de déterminer si le magnésium métallique est susceptible d'être corrodé par une solution aqueuse acidifiée de $"pH" = 4$.

#question(réponse: [$E(cpl("Mg^2+", "Mg")) = E^circ (cpl("Mg^2+", "Mg")) + #num("0.03") log(["Mg"^(2+)]/C^circ)$])[
    Exprimer le potentiel de Nernst $E(cpl("Mg^2+", "Mg"))$ en fonction du potentiel standard $E^circ (cpl("Mg^2+", "Mg"))$ et de #ce("[Mg^2+]").
][
    Deux électrons sont échangés : $E(cpl("Mg^2+", "Mg")) = E^circ (cpl("Mg^2+", "Mg")) + #num("0.03") log(["Mg"^(2+)]/C^circ)$.
]

#question(réponse: [$E(cpl("Mg^2+", "Mg")) = #quan[-2.55 V]$])[
    On donne $E^circ (cpl("Mg^2+", "Mg")) = #quan[-2.37 V]$ et $ce("[Mg^2+]") = #quan[1e-6 mol/L]$. Calculer sa valeur numérique.
][
    $E(cpl("Mg^2+", "Mg")) = #num("-2.37") + #num("0.03") times (-6) = #quan[-2.55 V]$
]

#question(réponse: [$E(cpl("H+", "H2")) = E^circ (cpl("H+", "H2")) - #num("0.06") "pH" - #num("0.03") log(p_ce("H2")/p^circ)$])[
    Exprimer le potentiel de Nernst $E(cpl("H+", "H2"))$ en fonction du potentiel standard $E^circ (cpl("H+", "H2"))$, du pH et de la pression partielle en dihydrogène $p_ce("H2")$.
][
    La demi-équation est #ce("2 H+ + 2 e^- = H2"), donc
    $ E(cpl("H+", "H2")) = E^circ (cpl("H+", "H2")) + #num("0.06")/2 log(((ce("[H+]")\/C^circ)^2)/(p_ce("H2")\/p^circ)) = E^circ (cpl("H+", "H2")) - #num("0.06") "pH" - #num("0.03") log(p_ce("H2")/p^circ) $
]

#question(réponse: [$E(cpl("H+", "H2")) = #quan[-0.24 V]$])[
    On rappelle $E^circ (cpl("H+", "H2")) = #quan[0 V]$ et on suppose $p_ce("H2") = #quan[1 bar]$. Calculer sa valeur numérique.
][
    $E(cpl("H+", "H2")) = 0 - #num("0.06") times 4 - 0 = #quan[-0.24 V]$
]

#question(réponse: [ⓐ])[
    Le surpotentiel cathodique du couple #cpl("H+", "H2") sur une électrode de magnésium est de l'ordre de #quan[-0.1 V]. Parmi les diagrammes intensité-potentiel représentés ci-dessous, lequel correspond à la situation étudiée ?
    #grid(
        columns: (1fr,) * 4,
        align: center + bottom,
        row-gutter: 0.2em,
        bonne(),
        allure(
            (
                (0.6, 1.0, (2.15, 1.1), (Mg, Mg2), 1, 0.72),
                (2.5, 2.5, (1.85, -1.05), (H2, H), -1, 0.72),
            ),
            ((0.6, "-2.55", -1), (1.0, "-2.45", 1), (2.5, "-0.24", 1)),
        ),
        allure(
            (
                (0.6, 0.6, (1.75, -1.1), (Mg, Mg2), 1, 0.8),
                (2.5, 2.1, (1.35, 1.05), (H2, H), -1, 0.72),
            ),
            ((0.6, "-2.55", 1), (2.1, "-0.34", -1), (2.5, "-0.24", 1)),
        ),
        allure(
            (
                (1.35, 1.35, (1.0, -1.1), (Mg2, Mg), -1, 0.6),
                (2.15, 2.5, (3.0, 1.1), (H2, H), -1, 0.72),
            ),
            ((1.35, "-2.55", 1), (2.15, "-0.24", 1), (2.5, "-0.14", -1)),
        ),
        [ⓐ], [ⓑ], [ⓒ], [ⓓ],
    )
][
    Réponse ⓐ.
    - Le surpotentiel cathodique concerne la réduction de #ce("H+") : sa branche commence à $#num("-0.24") - #num("0.1") = #quan[-0.34 V]$. Cela élimine ⓑ et ⓓ.
    - Un courant d'oxydation est positif et un courant de réduction est négatif. Cela élimine ⓒ et ⓓ. L'intensité est d'ailleurs toujours une fonction croissante du potentiel, ce qui n'est pas le cas en ⓒ.
]

#question(réponse: [Elle sera corrodée])[
    En cherchant sur le diagramme courant-potentiel s'il existe un éventuel potentiel de corrosion, déterminer si la lame de magnésium sera corrodée.
][
    #grid(
        columns: (1fr, auto),
        column-gutter: 1em,
        align: horizon,
        [
            Le magnésium est oxydé dès #quan[-2.55 V] et #ce("H+") est réduit en dessous de #quan[-0.34 V]. Entre les deux, il existe un potentiel $E_"corr"$ pour lequel les courants anodique et cathodique sont opposés et non nuls. Le magnésium sera donc corrodé : #ce("Mg + 2 H+ = Mg^2+ + H2").
        ],
        // Les deux branches y ont des courants opposés : ±0,665 cm en x = 1,547.
        bonne(dessin: {
            import cetz.draw: *
            let (x, y) = (1.547, 0.665)
            let tirets = (paint: red, thickness: 0.6pt, dash: "dashed")
            line((0, y), (x, y), (x, -y), (0, -y), stroke: tirets)
            content((-0.05, y), anchor: "east", text(8pt, red, $i_"corr"$))
            content((-0.05, -y), anchor: "east", text(8pt, red, $-i_"corr"$))
            content((x + 0.05, 0.08), anchor: "south-west", text(8pt, red, $E_"corr"$))
        }),
    )
]
