#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.9",
    titre: "Relation de Klein-Gordon",
    durée: 3,
)

// Les trois graphes, avec ω_p = c = 1 ; `gauche` est la plus petite pulsation.
#let graphe(lettre, gauche, ..courbes) = canvas(length: 1cm, {
    import cetz.draw: *
    let (large, haut) = (4.2, 1.9)
    let X(ω) = (ω - gauche) / (5 - gauche) * large
    let Y(k) = k / 5.1 * haut
    let axe = (mark: (end: "stealth", fill: black, scale: 0.5), stroke: 0.5pt)
    line((0, 0), (large + 0.25, 0), ..axe)
    line((X(0), 0), (X(0), haut + 0.3), ..axe)
    content((large + 0.45, 0), text(9pt)[$omega$])
    content((X(0) - 0.2, haut + 0.2), text(9pt)[$k$])
    content((large / 2 + 0.95, haut + 0.25), text(9pt)[Figure #lettre])
    for points in courbes.pos() {
        line(..points.map(((ω, k)) => (X(ω), Y(k))), stroke: 0.8pt + blue)
    }
})
// Des points resserrés là où la tangente est verticale.
#let points(f, de, à) = range(61).map(i => {
    let ω = de + (à - de) * calc.pow(i / 60, 2)
    (ω, f(ω))
})
#let plasma(ω) = calc.sqrt(calc.max(0, ω * ω - 1))
#let hyperbole(ω) = calc.sqrt(ω * ω + 1)

La propagation d'une onde électromagnétique dans un plasma dilué est conditionnée à haute fréquence par la relation de dispersion suivante : $k^2 = (omega^2 - omega_p^2)/c^2$. On donne les représentations graphiques suivantes :
#align(center, grid(
    columns: 3,
    column-gutter: 1.5em,
    graphe([ⓐ], -5, points(plasma, -1, -5), points(plasma, 1, 5)),
    graphe([ⓑ], -5, points(hyperbole, 0, -5), points(hyperbole, 0, 5)),
    graphe([ⓒ], 0, points(ω => 5 * calc.sqrt(ω / 5), 0, 5)),
))

#question(réponse: [ⓐ])[
    Identifier le graphe représentant la fonction $k(omega)$.
][
    // Cahier : asymptote « k = ω » (non homogène) et intervalle fermé.
    Réponse ⓐ. La fonction $k(omega)$ n'est pas définie si $-omega_p < omega < omega_p$, ce qui exclut ⓑ et ⓒ. De plus, elle a pour asymptote la droite d'équation $k = omega/c$ en $+infinity$, ce que ne montre pas ⓒ.
]

#question(réponse: [$v_phi = c/sqrt(1 - omega_p^2/omega^2)$])[
    Donner l'expression de la vitesse de phase $v_phi (omega) = omega/k$.
][
    $k = omega/c sqrt(1 - omega_p^2/omega^2)$, donc $v_phi = c/sqrt(1 - omega_p^2/omega^2)$. Le résultat est bien homogène à une vitesse.
]

#question(réponse: [$v_g = c sqrt(1 - omega_p^2/omega^2)$])[
    Donner l'expression de la vitesse de groupe $v_g (omega) = dv(omega, k)$.
][
    $omega^2 = omega_p^2 + c^2 k^2$, donc $omega = sqrt(omega_p^2 + c^2 k^2)$. On dérive, puis on utilise $v_phi$ :
    $ v_g = dv(omega, k) = (c^2 k)/sqrt(omega_p^2 + c^2 k^2) = (c^2 k)/omega = c^2/v_phi = c sqrt(1 - omega_p^2/omega^2) $
]
