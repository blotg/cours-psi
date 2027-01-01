#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "27.15",
    titre: "Bilan de moments d'une turbine",
    durée: 2,
)

#let turbine = canvas(length: 0.8cm, {
    import cetz.draw: *
    let R = 1.6
    let P(θ, r: R) = (r * calc.cos(θ), r * calc.sin(θ))
    let bout = 3.2
    // Le carter : la sortie en haut à droite, l'entrée en bas à gauche.
    line((bout, R), (0, R), stroke: 1pt)
    arc((0, R), start: 90deg, stop: 210deg, radius: R, stroke: 1pt)
    line(P(210deg), (-bout, -R / 2), stroke: 1pt)
    line((-bout, -R), (0, -R), stroke: 1pt)
    arc((0, -R), start: 270deg, stop: 390deg, radius: R, stroke: 1pt)
    line(P(30deg), (bout, R / 2), stroke: 1pt)
    // Les huit pales, courbées, et l'axe (Oz) vers le lecteur.
    for k in range(8) {
        let θ = 90deg + k * 45deg
        bezier(P(θ, r: 0.16), P(θ - 22.5deg, r: 1.42), P(θ, r: 0.85), stroke: 0.9pt)
    }
    circle((0, 0), radius: 0.16, fill: white, stroke: 0.7pt)
    circle((0, 0), radius: 0.07, fill: black)
    content((0.62, -0.3), $z$)
    // Le sens de rotation et celui de l'eau.
    arc(P(45deg, r: 1.02), start: 45deg, stop: 135deg, radius: 1.02, stroke: 1pt + red, mark: (end: "stealth", fill: red, scale: 0.7))
    content((0, 1.3), text(red, $omega$))
    let flèche = (mark: (end: "stealth", fill: blue, scale: 0.7), stroke: 1pt + blue)
    line((-2.4, -1.2), (rel: (0.8, 0)), ..flèche)
    content((-2.5, -1.2), anchor: "east", text(blue)[eau])
    line((1.6, 1.2), (rel: (0.8, 0)), ..flèche)
    content((2.5, 1.2), anchor: "west", text(blue)[eau])
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie le mouvement du rotor d'axe $(O z)$ d'une turbine entrainée par un écoulement d'eau avec un coefficient de frottement $lambda$.

        #question(réponse: [Il est nul suivant l'axe $(O z)$])[
            On modélise la liaison du rotor par un pivot parfait. Quel est le moment résultant de l'action de liaison ?
        ][
            // Cahier : « 0 ». C'est vrai de sa projection sur l'axe seulement.
            Il est nul suivant l'axe $(O z)$ : une liaison pivot parfaite ne transmet aucun moment suivant son axe.
        ]

        #question(réponse: [$-lambda omega ez$ avec $lambda > 0$])[
            On note $omega$ la vitesse angulaire de rotation. La charge mécanique du rotor exerce un couple résistant linéaire. Quelle est son expression ?
        ][
            $-lambda omega ez$ avec $lambda > 0$ : il s'oppose à la rotation.
        ]
    ],
    turbine,
)

#question(réponse: [$-va(Gamma)$])[
    On néglige les effets de pesanteur, et les effets pressants sont de résultante nulle sur l'écoulement ; on note $va(Gamma)$ le moment ressenti par l'écoulement. Exprimer le moment des forces exercé par l'eau sur le rotor.
][
    $-va(Gamma)$, d'après le principe des actions réciproques.
]

// Cahier : « on montre que Γ = D_m (ℓ₁v₁ - ℓ₂v₂) ». C'est le moment reçu par le
// rotor, donc la norme de Γ : l'eau reçoit, suivant (Oz), D_m (ℓ₂v₂ - ℓ₁v₁).
#question(réponse: [ⓐ])[
    Par application du théorème du moment cinétique, on montre que $norm(va(Gamma)) = D_m (ell_1 v_1 - ell_2 v_2)$ en négligeant les frottements et avec $D_m$ le débit massique. Que représentent $ell_1$ et $ell_2$ ?
    #choix(colonnes: 2)[Les bras de levier des écoulements d'entrée et de sortie.][Le rayon des tubes d'entrée et de sortie.][La longueur des tubes d'entrée et de sortie.][Les diamètres du carter et de la turbine.]
][
    Réponse ⓐ. Pendant $dd(t)$, la masse $D_m dd(t)$ entre avec le moment cinétique $ell_1 v_1 D_m dd(t)$ par rapport à $(O z)$, où $ell_1$ est la distance algébrique de l'axe à la droite qui porte $va(v_1)$, c'est-à-dire le bras de levier. Il en est de même en sortie avec $ell_2$, négatif sur le schéma : l'eau ressort en tournant dans l'autre sens autour de l'axe.
]
