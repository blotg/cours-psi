#import "@local/prepa:0.1.1": *
#import "schémas.typ": tension

#show: entrainement.with(
    numéro: "18.10",
    titre: "Résistance négative",
    durée: 3,
)

// L'entrée du dipôle est reliée à l'entrée − de l'ALI (en haut).
#let dipôle = circuit(length: 0.76cm, {
    import zap: *
    import cetz.draw: content, line
    let masse = -4.1
    let (E, P, S) = ((-1.7, 0.45), (-1.7, -1.6), (1.7, 0))
    opamp("ALI", (0, 0))
    wire((-3.7, 0.45), E)
    wire(E, "ALI.minus")
    line((-3.1, 0.45), (-2.65, 0.45), stroke: none, mark: (end: ">", fill: black, scale: 0.9))
    content((-2.9, 0.8), $i_"e"$)
    wire(E, (E.at(0), 1.6))
    resistor("R1", (E.at(0), 1.6), (S.at(0), 1.6), label: $R_1$)
    wire((S.at(0), 1.6), (S.at(0), P.at(1)))
    wire("ALI.out", (2.3, 0))
    resistor("R2", P, (S.at(0), P.at(1)), label: (content: $R_2$, anchor: "south"))
    wire(P, (P.at(0), -0.45), "ALI.plus")
    resistor("R0", P, (P.at(0), masse), variable: true, label: (content: $R_0$, distance: 14pt))
    wire((-3.7, masse), (2.3, masse))
    frame("G", (0.3, masse))
    for (i, N) in (E, P, S, (P.at(0), masse), (0.3, masse)).enumerate() { node("n" + str(i), N) }
    tension((-3.7, masse + 0.1), (-3.7, 0.35), $u_"e"$, côté: "east")
    tension((2.3, masse + 0.1), (2.3, -0.1), $u_"s"$)
})

// Le cahier numérote les caractéristiques ①, ②, ③ : ⓐ, ⓑ, ⓒ ici, comme les autres
// propositions.
//
// Une caractéristique : trois segments, symétriques par rapport à l'origine.
#let caractéristique(nom, x, y, coude, bout) = canvas(length: 1cm, {
    import cetz.draw: *
    let axe = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    line((-1, 0), (1.05, 0), ..axe)
    line((0, -0.9), (0, 0.95), ..axe)
    content((1.1, 0), anchor: "west", x)
    content((0.08, 0.9), anchor: "west", y)
    let opposé(p) = p.map(c => -c)
    line(bout, coude, opposé(coude), opposé(bout), stroke: 1.2pt + red)
    content((0, -1.15), nom)
})
#let trio(x, y, coude, ..bouts) = grid(
    columns: 3,
    column-gutter: 0.8em,
    ..bouts.pos().zip(([ⓐ], [ⓑ], [ⓒ])).map(((bout, nom)) => caractéristique(nom, x, y, coude, bout)),
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On utilise le dipôle ci-contre dans lequel l'amplificateur linéaire intégré est idéal.

        #question(réponse: [$u_"e"/u_"s" = R_0/(R_0 + R_2)$])[
            En supposant le régime linéaire, déterminer le rapport $u_"e"/u_"s"$ en fonction des résistances $R_0$ et $R_2$.
        ][
            En régime linéaire, $V_+ = V_- = u_"e"$. L'intensité est nulle à l'entrée non-inverseuse, donc le pont diviseur de tension du bas donne $V_+ = R_0/(R_0 + R_2) u_"s"$. Ainsi, $u_"e"/u_"s" = R_0/(R_0 + R_2)$.
        ]

        #question(réponse: [$u_"e" - u_"s" = R_1 i_"e"$])[
            Donner la relation entre $u_"e"$, $u_"s"$ et $i_"e"$.
        ][
            L'intensité est nulle à l'entrée inverseuse, donc $R_1$ est parcourue par $i_"e"$. La loi d'Ohm donne $u_"e" - u_"s" = R_1 i_"e"$.
        ]

        #question(réponse: [$u_"e" = -R_0 R_1/R_2 i_"e"$])[
            En supposant le régime linéaire, en déduire l'expression de $u_"e"$ en fonction de $i_"e"$, ainsi que des résistances $R_0$, $R_1$ et $R_2$.
        ][
            On remplace $u_"s"$ par $(R_0 + R_2)/R_0 u_"e"$ : $R_1 i_"e" = (1 - (R_0 + R_2)/R_0) u_"e" = -R_2/R_0 u_"e"$, donc $u_"e" = -R_0 R_1/R_2 i_"e"$.
        ]

        #question(réponse: [ⓐ])[
            À quelle condition le régime reste-t-il linéaire ?
            #choix[$abs(u_"s") < V_"sat"$][$abs(u_"s") > V_"sat"$][$abs(u_"e") < V_"sat"$][$abs(u_"e") > V_"sat"$]
        ][
            Réponse ⓐ. Il faut éviter la saturation de la sortie.
        ]

        // Cahier : « |u_e| = u_s R0/(R0+R2) », sans la valeur absolue de u_s.
        #question(réponse: [ⓑ])[
            Supposons que le régime est linéaire tant que $abs(u_"s") < V_"sat"$. Que peut-on en déduire ?
            #choix[$abs(u_"e") > R_0/(R_0 + R_2) V_"sat"$][$abs(u_"e") < R_0/(R_0 + R_2) V_"sat"$]
        ][
            Réponse ⓑ. En régime linéaire, $abs(u_"e") = R_0/(R_0 + R_2) abs(u_"s")$, avec $abs(u_"s") < V_"sat"$.
        ]
    ],
    dipôle,
)

#question(réponse: [$u_"e" = R_1 i_"e" + V_"sat"$])[
    En supposant le régime en saturation haute, déterminer $u_"e"$ en fonction de $i_"e"$, $R_1$ et $V_"sat"$.
][
    La relation $u_"e" - u_"s" = R_1 i_"e"$ reste vraie. Avec $u_"s" = +V_"sat"$, on obtient $u_"e" = R_1 i_"e" + V_"sat"$.
]

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On donne les caractéristiques $u_"e" = f(i_"e")$ ci-contre.

        // Cahier : « Sachant que, même en régime de saturation, |u_e| < R0/(R0+R2) V_sat »,
        // ce qui est faux : chaque saturation ne borne u_e que d'un côté. Et, dans le
        // corrigé, pente « −R0 R1/(d R2) », avec un d de trop.
        #question(réponse: [ⓐ])[
            Sachant que $u_"e" < R_0/(R_0 + R_2) V_"sat"$ en saturation haute et que $u_"e" > -R_0/(R_0 + R_2) V_"sat"$ en saturation basse, indiquer celle qui correspond au dipôle précédent.
        ][
            Réponse ⓐ.
            - En régime linéaire, la pente $-(R_0 R_1)/R_2$ est négative : les trois caractéristiques conviennent.
            - En régime saturé, $u_"e" = R_1 i_"e" plus.minus V_"sat"$ : la pente est positive, ce qui élimine ⓑ.
            - En saturation haute, $V_+ > V_-$, donc $u_"e" < R_0/(R_0 + R_2) V_"sat"$ : à partir du coude en haut à gauche, $u_"e"$ diminue, ce qui élimine ⓒ. De même, en saturation basse, $V_+ < V_-$, donc $u_"e" > -R_0/(R_0 + R_2) V_"sat"$.
        ]
    ],
    trio($i_"e"$, $u_"e"$, (-0.69, 0.55), (-0.9, 0.13), (-0.97, 0.55), (-0.48, 0.97)),
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On donne les caractéristiques $i_"e" = g(u_"e")$ ci-contre.

        #question(réponse: [ⓒ])[
            Indiquer celle qui correspond au dipôle précédent.
        ][
            Réponse ⓒ. On échange les deux axes de la caractéristique ⓐ de la question précédente, par une symétrie par rapport à la première bissectrice.

            Vérification : en saturation haute, $i_"e" = (u_"e" - V_"sat")/R_1$ et $u_"e" < R_0/(R_0 + R_2) V_"sat"$. C'est le segment du bas, qui part du coude vers la gauche en descendant.
        ]
    ],
    trio($u_"e"$, $i_"e"$, (-0.55, 0.69), (-0.9, 0.52), (-0.9, 0.69), (-0.21, 0.87)),
)

#question(réponse: [ⓒ])[
    Dans quel intervalle de tension ce dipôle se comporte-t-il comme une résistance négative ?
    #choix[$u_"e" < -R_0/(R_0 + R_2) V_"sat"$][$u_"e" > R_0/(R_0 + R_2) V_"sat"$][$abs(u_"e") < R_0/(R_0 + R_2) V_"sat"$][$abs(u_"e") > R_0/(R_0 + R_2) V_"sat"$]
][
    Réponse ⓒ. C'est dans la zone centrale, où l'ALI est en régime linéaire, que $u_"e" = -(R_0 R_1)/R_2 i_"e"$.
]
