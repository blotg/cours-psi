#import "@local/prepa:0.1.1": *
#import "schémas.typ": angle, axe, bleu, fresnel, rouge, vecteur, vert

#show: entrainement.with(
    numéro: "19.6",
    titre: "Diagramme de Fresnel pour les éléments en dérivation",
    durée: 2,
)

On considère une alimentation de pulsation $omega = #quan[1.0e4 rad/s]$ et de tension efficace #quan[100 V]. Pour chacune des modélisations d'installations suivantes, choisir le schéma de Fresnel les représentant correctement en utilisant la loi des nœuds. _Dans chacun des cas, le vecteur tension $va(U)$ constitue la référence des phases._

// U/R vaut `r` ; U/Lω vaut `l` et CωU vaut `c`, comptés vers le haut.
// Cahier : φ y est orienté de U vers I. On l'oriente de I vers U, comme dans les
// prérequis et dans le cours, où φ est l'argument de l'impédance.
#let RLC(r, l, c: 0, L: (:), C: (:), φ: 0.9) = fresnel(échelle: 0.9cm, {
    let sens = if l > 0 { 1 } else { -1 }
    let bout = l + c
    axe((r, 0))
    angle(
        (r, 0), 0.35, 0deg, sens * 90deg,
        if sens > 0 { $pi\/2$ } else { $-pi\/2$ },
        (r + if sens > 0 { 0.6 } else { 0.78 }, sens * 0.33),
    )
    vecteur((r, 0), (r, l), $va(U)\/L omega$, couleur: bleu, ..(ancre: "west") + L)
    let d = if c > 0 { 0.05 } else { 0 }
    if c != 0 { vecteur((r + d, l), (r + d, bout), $C omega va(U)$, couleur: vert, ..(ancre: "west") + C) }
    vecteur((0, 0), (r, 0), $va(U)\/R$, couleur: rouge, ancre: if bout > 0 { "north" } else { "south" })
    if bout == 0 {
        vecteur((0, -0.05), (r, -0.05), $va(U)\/abs(underline(Z))$, ancre: "north")
    } else {
        let ancre = if bout > 0 { "south-east" } else { "north-east" }
        vecteur((0, 0), (r, bout), $va(U)\/abs(underline(Z))$, ancre: ancre, écart: 0.02, place: 60%)
        let α = calc.atan(bout / r)
        angle((0, 0), 0.6, α, 0deg, $phi$, (φ * calc.cos(α / 2), φ * calc.sin(α / 2)))
    }
})

#question(réponse: [ⓑ])[
    Une résistance $R$ de #quan[10 Ω] en parallèle avec une bobine $L$ d'inductance #quan[2.0 mH].
    #choix(
        RLC(1, -1, L: (place: 85%), φ: 0.75),
        RLC(2, -1, L: (place: 85%)),
        RLC(2, 1, L: (place: 85%)),
        RLC(1, 1, L: (place: 85%), φ: 0.75),
    )
][
    Réponse ⓑ. L'intensité dans la résistance, $U/R = #quan[10 A]$, est en phase avec $U$. L'intensité dans la bobine, $U/(L omega) = #quan[5.0 A]$, est en retard de $pi/2$ sur $U$.
]

#question(réponse: [ⓓ])[
    Une résistance $R$ de #quan[10 Ω] en parallèle avec une bobine $L$ d'inductance #quan[2.0 mH] suivie d'un condensateur $C$ de capacité #quan[10 uF] également en parallèle.
    #choix(
        RLC(2, -2, c: 1, L: (place: 38%), C: (place: 30%)),
        RLC(2, -1, c: -1, L: (place: 78%), φ: 0.78),
        RLC(2, -1, c: 1, L: (place: 90%, ancre: "east"), C: (place: 10%)),
        RLC(2, -1, c: 2, L: (place: 80%, ancre: "east"), C: (place: 80%)),
    )
][
    Réponse ⓓ. Au schéma précédent, on ajoute l'intensité dans le condensateur, $C omega U = #quan[10 A]$, en avance de $pi/2$ sur $U$.
]
