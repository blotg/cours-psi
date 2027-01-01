#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "21.12",
    titre: "Moteur de treuil",
    durée: 4,
)

#let schéma = circuit(length: 0.8cm, {
    import zap: *
    import cetz.draw: *
    let h = 3.4
    let m = h / 2
    vsource("U", (0, 0), (0, h), u: $U$)
    dcmotor("M", (2.5, h), (2.5, 0))
    wire((0, h), (2.5, h))
    wire((0, 0), (2.5, 0))
    // L'arbre, puis la poulie, la corde et la masse.
    let (x, rho) = (5.3, 0.95)
    line((3.08, m), (x - rho, m), stroke: 0.6pt)
    line((x - rho, m), (x, m), stroke: (dash: "dashed", thickness: 0.6pt))
    circle((x, m), radius: rho, stroke: 0.6pt)
    circle((x, m), radius: 0.08, fill: black)
    // Le sens de rotation : la corde, à droite, monte.
    arc((3.95, m + 0.5), start: 90deg, stop: 270deg, radius: (0.25, 0.5), stroke: 0.8pt, mark: (end: ">", fill: black))
    content((3.85, m - 0.85), $Gamma, Omega$)
    let xc = x + rho
    line((xc, m), (xc, 0.35), stroke: 0.6pt)
    line((xc, 0.35), (xc, 1.1), stroke: 1pt, mark: (end: ">", fill: black))
    content((xc + 0.1, 0.8), anchor: "west", padding: 0.08, $F, v$)
    rect((xc - 0.55, -0.2), (xc + 0.55, 0.35), stroke: 0.6pt)
    content((xc, 0.075), $m$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On s'intéresse à un treuil constitué d'une poulie de rayon $rho$ et d'un moteur à courant continu de constante de couplage $Phi_0$, de résistance interne $r$ et d'inductance propre $L$ alimenté par une tension continue $U$. Le treuil soulève une masse $m$ en lui appliquant une force $va(F) = F ez$.

        On note $Omega$ la vitesse angulaire du moteur et $Gamma$ le couple qu'il fournit. On néglige les pertes fer et les pertes mécaniques du moteur, ainsi que le moment d'inertie de la poulie.
    ],
    schéma,
)

#question(réponse: [$Omega = 1/Phi_0 (U - r i - L dv(i, t))$])[
    Grâce à une loi des mailles, exprimer $Omega$ en fonction de $U$, $r$, $L$, $i$ et $Phi_0$.
][
    La loi des mailles s'écrit $U = r i + L dv(i, t) + E_"cem"$ avec $E_"cem" = Phi_0 Omega$. On isole $Omega$ :
    $ Omega = 1/Phi_0 (U - r i - L dv(i, t)) $
]

#question(réponse: [$Omega = U/Phi_0 - r Gamma/Phi_0^2 - L/Phi_0^2 dv(Gamma, t)$])[
    Exprimer $Omega$ en fonction de $U$, $r$, $L$, $Gamma$ et $Phi_0$.
][
    On a $Gamma = Phi_0 i$, donc $i = Gamma/Phi_0$, d'où
    $ Omega = U/Phi_0 - r Gamma/Phi_0^2 - L/Phi_0^2 dv(Gamma, t) $
]

#question(réponse: [$v = rho Omega$])[
    Relier la vitesse $v$ à $Omega$.
][
    La corde ne glisse pas sur la poulie, donc $v = rho Omega$.
]

#question(réponse: [$F = Gamma/rho$])[
    Relier la force $F$ exercée par la poulie sur la masse au couple $Gamma$ exercé par le moteur.
][
    Le bras de levier de la force est $rho$ et le moment d'inertie de la poulie est négligé, donc $F = Gamma/rho$.
]

#question(réponse: [$v = (rho U)/Phi_0 - (r rho^2)/Phi_0^2 F - (L rho^2)/Phi_0^2 dv(F, t)$])[
    // Cahier : ρ manque dans la liste.
    Exprimer $v$ en fonction de $U$, $r$, $L$, $F$, $rho$ et $Phi_0$.
][
    // Cahier : « En remplaçant Γ par −ρF », d'où v = ρU/Φ₀ + rρ²F/Φ₀² + Lρ²/Φ₀² dF/dt,
    // en contradiction avec F = Γ/ρ (question d) et avec le résultat de g).
    On remplace $Gamma$ par $rho F$ et $Omega$ par $v/rho$ dans l'équation de la question b) :
    $ v = (rho U)/Phi_0 - (r rho^2)/Phi_0^2 F - (L rho^2)/Phi_0^2 dv(F, t) $
]

#question(réponse: [$F = m dv(v, t) + m g$])[
    En appliquant le théorème de la résultante cinétique à la masse, exprimer $F$ en fonction de $v$, $m$ et l'accélération gravitationnelle $g$.
][
    En projection sur $ez$, $m dv(v, t) = F - m g$, d'où $F = m dv(v, t) + m g$.
]

#question(réponse: [$(m L rho^2)/Phi_0^2 dv(v, t, 2) + (m r rho^2)/Phi_0^2 dv(v, t) + v = (rho U)/Phi_0 - (m r rho^2 g)/Phi_0^2$])[
    En déduire l'équation différentielle vérifiée par $v$ en fonction de $r$, $L$, $rho$, $Phi_0$, $U$, $m$ et $g$. _On ne cherchera pas à la résoudre._
][
    On remplace $F$ dans l'équation de la question e) :
    $ (m L rho^2)/Phi_0^2 dv(v, t, 2) + (m r rho^2)/Phi_0^2 dv(v, t) + v = (rho U)/Phi_0 - (m r rho^2 g)/Phi_0^2 $
]
