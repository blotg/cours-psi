#import "@local/prepa:0.1.1": *
#import "schémas.typ": chronogramme, courant, créneau, flèche, légende, montage, point, tension

#show: entrainement.with(
    numéro: "16.9",
    titre: "Étude d'un montage dérivateur",
    durée: 3,
)

#let schéma = montage({
    import zap: *
    opamp("ALI", (0, 0))
    let bas = -2.4
    let (xE, xA) = (-4.5, -1.8)
    inductor("L", (xA, 2.1), (1.4, 2.1), label: $L$)
    wire((xA, 2.1), (xA, 0.45), (-0.9, 0.45))
    wire((1.4, 2.1), (1.4, 0))
    capacitor("C", (xE, 0.45), (xA, 0.45), label: (content: $C$, anchor: "south"))
    wire((-0.9, -0.45), (-1.4, -0.45))
    resistor("R", (-1.4, -0.45), (-1.4, bas), label: $R$)
    frame("masse", (-1.4, bas))
    wire((0.9, 0), (2.1, 0))
    tension((xE, 0.45), bas, $u_"e"$)
    tension((2.1, 0), bas, $u_"s"$, côté: "est")
    point((xA, 0.45))
    cetz.draw.content((xA, 0.45), anchor: "south-east", padding: 0.08)[A]
    point((1.4, 0))
    courant((xE + 0.6, 0.45), "droite", $i_"e"$, côté: "sud")
    courant((-1.3, 0.45), "droite", $i_-$, côté: "sud")
    courant((-1.4, 2.1), "gauche", $i_L$)
    flèche((xA - 0.6, 1.1), (xE + 0.4, 1.1), $u_C$, couleur: black)
    flèche((-1.1, 1.65), (0.7, 1.65), $u_L$, côté: "sud", couleur: black)
})

On considère le montage dérivateur ci-contre. L'ALI est idéal et fonctionne en régime linéaire.

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        #question(réponse: [$V_- = 0$])[
            À l'aide des propriétés de l'ALI idéal en régime linéaire, exprimer le potentiel $V_-$.
        ][
            Le courant d'entrée $i_+$ est nul, donc la tension aux bornes de $R$ aussi, d'après la loi d'Ohm : $V_+ = 0$. En régime linéaire, $V_- = V_+ = 0$.
        ]

        #question(réponse: [$display(j C omega underline(u_"e") + underline(u_"s")/(j L omega) = 0)$])[
            Exprimer une relation entre $underline(u_"e")$ et $underline(u_"s")$ à l'aide d'une loi des nœuds en notation complexe au point A.
        ][
            La loi des nœuds s'écrit $underline(i_"e") + underline(i_L) = underline(i_-) = 0$, avec $V_"A" = V_- = 0$ :
            $ underline(i_"e") = j C omega (underline(u_"e") - underline(V_"A")) = j C omega underline(u_"e") quad "et" quad underline(i_L) = (underline(u_"s") - underline(V_"A"))/(j L omega) = underline(u_"s")/(j L omega) $
            donc $display(j C omega underline(u_"e") + underline(u_"s")/(j L omega) = 0)$.
        ]

        #question(réponse: [$underline(H) = L C omega^2$])[
            En déduire l'expression de la fonction de transfert du montage $underline(H) = underline(u_"s")/underline(u_"e")$.
        ][
            $ underline(H) = -j C omega times j L omega = L C omega^2 $
        ]

        #question(réponse: [$u_"s" (t) = -L C dv(u_"e", t, 2)$])[
            Exprimer l'équation différentielle qui relie $u_"e" (t)$ et $u_"s" (t)$.
        ][
            $underline(u_"s") = -L C (j omega)^2 underline(u_"e")$. On passe dans le domaine temporel :
            $ u_"s" (t) = -L C dv(u_"e", t, 2) $
        ]
    ],
    schéma,
)

#let triangle(a) = ((-1.25, 0), (-1, a), (-0.5, -a), (0, a), (0.5, -a), (1, a), (1.25, 0))
#let chrono(sortie) = box(baseline: 50%, chronogramme(plein: sortie, interrompu: triangle(1.15), x: 1.35cm, y: 0.75cm))

#question(réponse: [ⓒ])[
    On envoie un signal triangulaire (en pointillés) en entrée du montage dérivateur. Parmi les courbes de sortie (en traits pleins) suivantes, laquelle est compatible avec ce montage ? #h(1fr) #légende($u_"e" (t)$, $u_"s" (t)$)
    #choix(
        chrono(créneau(-1, (-1, -0.5, 0, 0.5, 1), ampl: 0.85)),
        chrono(triangle(-0.55)),
        chrono((
            (-1.25, 0),
            ..((-1, 1), (-0.5, -1), (0, 1), (0.5, -1), (1, 1)).map(((t, s)) => ((t, 0), (t, 1.35 * s), (t, 0))).join(),
            (1.25, 0),
        )),
        chrono(t => -0.55 * calc.cos(2 * calc.pi * t)),
    )
][
    Réponse ⓒ. Le montage est un double dérivateur. La dérivée d'un signal triangulaire est un signal créneau. La dérivée d'un créneau est nulle, sauf à ses fronts, où elle présente des pics.
]

#question(réponse: [$display(underline(Z_"e") = 1/(j C omega))$])[
    Exprimer l'impédance d'entrée $underline(Z_"e") = underline(u_"e")/underline(i_"e")$ du montage.
][
    On a vu que $underline(i_"e") = j C omega underline(u_"e")$, donc $display(underline(Z_"e") = 1/(j C omega))$.
]
