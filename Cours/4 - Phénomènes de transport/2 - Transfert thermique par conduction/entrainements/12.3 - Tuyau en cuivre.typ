#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.3",
    titre: "Tuyau en cuivre",
    durée: 4,
)

#let jA = 400 * 10 / (calc.ln(2) * 0.02)

#let tuyau = canvas(length: 0.8cm, {
    import cetz.draw: *
    // Les rayons sont à l'échelle : c = 2a.
    let (a, c) = (0.8, 1.6)
    circle((0, 0), radius: c, fill: rgb("#ff8000"), stroke: 0.6pt)
    circle((0, 0), radius: a, fill: white, stroke: 0.6pt)
    let rayon = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    line((0, 0), (30deg, a), ..rayon)
    content((0.42, 0.02), $a$)
    line((0, 0), (120deg, c), ..rayon)
    content((-0.45, 0.4), $c$)
    circle((a, 0), radius: 0.055, fill: black)
    content((a, 0), anchor: "north-west", padding: 0.1)[A]
    circle((0, c), radius: 0.055, fill: black)
    content((0, c), anchor: "north-west", padding: 0.1)[C]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère un tuyau cylindrique en cuivre d'axe $(O z)$ et de conductivité thermique $lambda = #quan[400 W/m/K]$ séparant deux fluides de températures différentes. En régime stationnaire, la température de la face interne contenant A est $T_"A" = #quan[20 °C]$ et celle de la face externe contenant C est $T_"C" = #quan[10 °C]$. Le profil de température est alors, en coordonnées cylindriques,
        $ T(r) = T_"A" + (T_"C" - T_"A")/ln(c/a) ln(r/a) $
        Les distances à l'axe sont $a = #quan[2 cm]$ et $c = #quan[4 cm]$. Le vecteur densité de courant thermique en un point M est noté $va(j)_"th" ("M")$. On donne $grad f(r, theta, z) = pdv(f, r) er + 1/r pdv(f, theta) etheta + pdv(f, z) ez$ en coordonnées cylindriques.
    ],
    tuyau,
)

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5em,
    row-gutter: 0.6em,
    question(réponse: [ⓑ])[
        La direction de $va(j)_"th" ("A")$ est :
        #choix[$ez$][$er$][$etheta$]
    ][
        Réponse ⓑ. La température ne dépend spatialement que de $r$, donc $grad T = dv(T, r) er$.
    ],
    question(réponse: [ⓑ])[
        La direction de $va(j)_"th" ("C")$ est :
        #choix[$ez$][$er$][$etheta$]
    ][
        Réponse ⓑ, pour la même raison.
    ],

    question(réponse: [Dans le sens de $er$])[Donner le sens de $va(j)_"th" ("A")$.][
        $dv(T, r) < 0$, donc $va(j)_"th" dot er = -lambda dv(T, r) > 0$ : $va(j)_"th" ("A")$ est dans le sens de $er$, de l'intérieur chaud vers l'extérieur froid.
    ],
    question(réponse: [Dans le sens de $er$])[Donner le sens de $va(j)_"th" ("C")$.][
        De même, $va(j)_"th" ("C")$ est dans le sens de $er$.
    ],

    grid.cell(breakable: false, question(réponse: [$norm(va(j)_"th" ("A")) = #qty(jA, "W/m^2", chiffres: 2)$])[Calculer $norm(va(j)_"th" ("A"))$.][
        $dv(T, r) = (T_"C" - T_"A")/ln(c/a) 1/r$, donc
        $
            norm(va(j)_"th" ("A")) & = lambda (T_"A" - T_"C")/ln(c/a) 1/a \
                                  & = #quan[400 W/m/K] times #quan[10 K]/ln(2) times 1/#quan[2e-2 m] \
                                  & = #qty(jA, "W/m^2", chiffres: 2)
        $
    ]),
    grid.cell(breakable: false, question(réponse: [$norm(va(j)_"th" ("C")) = #qty(jA / 2, "W/m^2", chiffres: 2)$])[Calculer $norm(va(j)_"th" ("C"))$.][
        $
            norm(va(j)_"th" ("C")) & = lambda (T_"A" - T_"C")/ln(c/a) 1/c \
                                  & = a/c norm(va(j)_"th" ("A")) \
                                  & = #qty(jA / 2, "W/m^2", chiffres: 2)
        $
    ]),
)
