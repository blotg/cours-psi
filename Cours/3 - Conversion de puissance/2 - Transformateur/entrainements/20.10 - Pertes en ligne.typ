#import "@local/prepa:0.1.1": *
#import "schémas.typ": tension

#show: entrainement.with(
    numéro: "20.10",
    titre: "Pertes en ligne",
    durée: 2,
)

#let ligne = circuit(length: 0.8cm, {
    import zap: *
    import cetz.draw: *
    rect((-2.2, -0.55), (0, 0.55), stroke: 0.6pt)
    content((-1.1, 0))[Source]
    rect((6.4, -0.55), (9, 0.55), stroke: 0.6pt)
    content((7.7, 0))[Installation]
    fil((0, 0.35), (2, 0.35), i: $i_"s" (t)$)
    resistor("R", (2, 0.35), (4.2, 0.35), label: (content: $R_ell$, distance: 4pt))
    fil((4.2, 0.35), (6.4, 0.35), i: $i_"i" (t)$)
    wire((0, -0.4), (6.4, -0.4))
    tension((0.4, -0.3), (0.4, 0.25), $u_"s" (t)$, ancre: "west")
    tension((6, -0.3), (6, 0.25), $u_"i" (t)$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    [
        On s'intéresse à une ligne électrique reliant une source à une installation de facteur de puissance $cos(phi)$. On modélise les pertes en ligne par une résistance $R_ell$.
    ],
    ligne,
)

// Cahier : i_s(t) = I₀√2 cos(2πft), en phase avec u_s = u_i : l'installation
// aurait alors un facteur de puissance de 1. On ajoute le déphasage φ.
On considèrera par la suite que $u_"i" (t) = u_"s" (t)$, la résistance $R_ell$ influant peu sur la tension reçue au niveau de l'installation. On donne les expressions suivantes : $u_"s" (t) = U_0 sqrt(2) cos(2 pi f t)$ et $i_"s" (t) = I_0 sqrt(2) cos(2 pi f t - phi)$. On note $cal(P)$ la puissance moyenne dissipée par effet Joule dans la ligne.

#grid(
    columns: (1fr, 1.3fr),
    column-gutter: 1.5em,
    question(réponse: [$cal(P) = R_ell I_0^2$])[Donner l'expression de cette puissance.][
        La valeur efficace de $i_"s"$ est $I_0$, donc $cal(P) = R_ell I_0^2$.
    ],
    question(réponse: [$cal(P)_"i" = U_0 I_0 cos(phi)$])[Donner l'expression de la puissance moyenne $cal(P)_"i"$ absorbée par l'installation.][
        $U_0$ et $I_0$ sont les valeurs efficaces, donc $cal(P)_"i" = U_0 I_0 cos(phi)$.
    ],
)

On en déduit que la puissance dissipée par effet Joule s'exprime ainsi : $cal(P) = (R_ell cal(P)_"i"^2)/(U_0^2 cos^2(phi))$.

On place en sortie de la source un transformateur permettant d'élever la tension de #quan[230 V] à #quan[400 kV].

#question(réponse: [$((#num("400e3"))/230)^2 = #num(calc.pow(400e3 / 230, 2), chiffres: 2)$])[De quel facteur la puissance dissipée par effet Joule est-elle réduite ?][
    À puissance $cal(P)_"i"$ et facteur de puissance fixés, $cal(P)$ est inversement proportionnelle à $U_0^2$. Elle est donc réduite d'un facteur $((#num("400e3"))/230)^2 = #num(calc.pow(400e3 / 230, 2), chiffres: 2)$.
]
