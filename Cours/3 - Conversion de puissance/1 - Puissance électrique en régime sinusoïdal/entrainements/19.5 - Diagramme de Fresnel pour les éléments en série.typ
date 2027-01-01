#import "@local/prepa:0.1.1": *
#import "schémas.typ": angle, axe, bleu, fresnel, rouge, vecteur, vert

#show: entrainement.with(
    numéro: "19.5",
    titre: "Diagramme de Fresnel pour les éléments en série",
    durée: 2,
)

On considère une alimentation de pulsation $omega = #quan[1.0e4 rad/s]$ et de tension efficace #quan[100 V]. Pour chacune des modélisations d'installations suivantes, choisir le schéma de Fresnel les représentant correctement en utilisant la loi des mailles. _Dans chacun des cas, le vecteur intensité $va(I)$ constitue la référence des phases._

#let RI = $R va(I)$
#let LωI = $L omega va(I)$
#let ICω = $va(I)\/C omega$

// Le repère de l'angle ±π/2, à droite du vecteur vertical.
#let quart(x, sens) = angle(
    (x, 0), 0.35, 0deg, sens * 90deg,
    if sens > 0 { $pi\/2$ } else { $-pi\/2$ },
    (x + if sens > 0 { 0.58 } else { 0.72 }, sens * 0.35),
)
// L'angle φ, de l'intensité vers la tension.
#let phi-orienté(fin) = angle((0, 0), 0.38, 0deg, fin, $phi$, (0.53 * calc.cos(fin / 2), 0.53 * calc.sin(fin / 2)))

#question(réponse: [ⓑ])[
    Une résistance $R$ de #quan[10 Ω].
    #choix(
        fresnel({
            axe((2, 0))
            vecteur((0, 0), (2, 0), RI, couleur: rouge, ancre: "north")
            vecteur((0, 0), (2, 0.9), $va(U)$, ancre: "south-east", écart: 0.03)
        }),
        fresnel({
            axe((2, 0))
            vecteur((0, 0), (2, 0), RI, couleur: rouge, ancre: "north")
            vecteur((0, 0.05), (2, 0.05), $va(U)$)
        }),
        fresnel({
            axe((2, 0))
            vecteur((0, 0), (2, 0), RI, couleur: rouge, ancre: "north")
            vecteur((0, 0.05), (1, 0.05), $va(U)$)
        }),
    )
][
    // Cahier : « U = U_R = RI = 10 V » ; c'est l'intensité qui vaut 10 A.
    Réponse ⓑ. La résistance $R$ est le seul dipôle, donc $U = R I = #quan[100 V]$ (et $I = #quan[10 A]$).
]

// RI vaut `u`, LωI vaut `l` fois RI ; `sens` : vers le haut ou vers le bas.
#let RL(l, sens) = fresnel(échelle: 0.95cm, {
    let u = 0.95
    axe((u, 0))
    quart(u, sens)
    vecteur((0, 0), (u, 0), RI, couleur: rouge, ancre: if sens > 0 { "north" } else { "south" })
    vecteur((u, 0), (u, sens * l * u), LωI, couleur: bleu, ancre: "west", place: if l > 1 { 72% } else { 100% })
    vecteur((0, 0), (u, sens * l * u), $va(U)$, ancre: if sens > 0 { "south-east" } else { "north-east" }, écart: 0.02, place: 60%)
    phi-orienté(sens * calc.atan(l))
})
#question(réponse: [ⓓ])[
    Une résistance $R$ de #quan[10 Ω] en série avec une bobine $L$ d'inductance #quan[2.0 mH].
    #choix(RL(2, -1), RL(1, 1), RL(1, -1), RL(2, 1))
][
    Réponse ⓓ. $I = U/abs(underline(Z)) = #quan[100 V]/#quan[22 Ω] = #quan[4.5 A]$. On a donc $R I = #quan[45 V]$ et $L omega I = #quan[89 V]$, soit le double, en avance de $pi/2$ sur $va(I)$.
]

// Lω I vers le haut (`l` fois RI), puis I/Cω (`c` fois RI, compté vers le haut).
#let RLC(l, c, autre) = fresnel(échelle: 0.95cm, {
    let u = 0.95
    let bout = (l + c) * u
    axe((u, 0))
    quart(u, 1)
    // Les vecteurs qui se recouvrent sont écartés d'un cheveu.
    let d = if c < 0 { 0.05 } else { 0 }
    vecteur((u, 0), (u, l * u), LωI, couleur: bleu, ..autre.L)
    vecteur((u + d, l * u), (u + d, bout), ICω, couleur: vert, ..autre.C)
    vecteur((0, 0), (u, 0), RI, couleur: rouge, ..autre.R)
    if bout == 0 {
        vecteur((0, 0.05), (u, 0.05), $va(U)$)
    } else {
        vecteur((0, 0), (u, bout), $va(U)$, ancre: if bout > 0 { "south-east" } else { "north-east" }, écart: 0.02, place: 60%)
        phi-orienté(calc.atan(bout / u))
    }
})
#question(réponse: [ⓐ])[
    Une résistance $R$ de #quan[10 Ω] en série avec une bobine $L$ d'inductance #quan[2.0 mH] et un condensateur $C$ de capacité #quan[10 uF].
    #choix(
        RLC(2, -1, (
            R: (ancre: "north"),
            L: (ancre: "west", place: 45%, écart: 0.12),
            C: (ancre: "west", place: 45%),
        )),
        RLC(1, 1, (
            R: (ancre: "north"),
            L: (ancre: "west", place: 80%),
            C: (ancre: "west"),
        )),
        RLC(1, -1, (
            R: (ancre: "north"),
            L: (ancre: "east", place: 90%),
            C: (ancre: "west", place: 10%),
        )),
        RLC(1, -2, (
            R: (ancre: "south"),
            L: (ancre: "east", place: 85%),
            C: (ancre: "west", place: 75%),
        )),
    )
][
    Réponse ⓐ. $I = U/abs(underline(Z)) = #quan[100 V]/#quan[14 Ω] = #quan[7.1 A]$. On a donc $R I = #quan[71 V]$, $L omega I = #quan[141 V]$ en avance de $pi/2$ sur $va(I)$, et $I/(C omega) = #quan[71 V]$ en retard de $pi/2$.
]
