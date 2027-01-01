#import "@local/prepa:0.1.1": *
#import "schémas.typ": charge

#show: entrainement.with(
    numéro: "2.20",
    titre: "Approximation dipolaire",
    durée: 3,
)

#let doublet = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (d, M) = (0.95, (4.1, 1.35))
    let tirets = (dash: "dashed", thickness: 0.5pt)
    line((0, d), M, stroke: tirets)
    line((0, -d), M, stroke: tirets)
    line((0, 0), (0, d), stroke: tirets)
    line((0, 0), M, stroke: 0.6pt)
    line((-0.12, 0), (0.12, 0), stroke: 0.6pt)
    line((0, -0.12), (0, 0.12), stroke: 0.6pt)
    content((2.1, 0.71), anchor: "south", padding: 0.05, $r$)
    // L'angle θ entre OA et OM.
    let θM = calc.atan2(M.at(0), M.at(1))
    let arc-θ = range(0, 11).map(i => 90deg + (θM - 90deg) * i / 10).map(t => (0.5 * calc.cos(t), 0.5 * calc.sin(t)))
    line(..arc-θ, stroke: 0.6pt, mark: (end: ">", fill: black, scale: 0.5))
    content((0.36, 0.42), anchor: "south-west", padding: 0.02, $theta$)
    charge((0, d), "+", rayon: 0.24)
    charge((0, -d), "-", rayon: 0.24)
    for (y, nom) in ((d, "A"), (0, "O"), (-d, "B")) { content((-0.24, y), anchor: "east", padding: 0.12, nom) }
    circle(M, radius: 0.06, fill: black)
    content(M, anchor: "west", padding: 0.12)[M]
    line((-1.05, -d), (-1.05, d), mark: (symbol: ">", fill: black, scale: 0.6), stroke: 0.5pt)
    content((-1.05, 0), anchor: "east", padding: 0.1, $a$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Soit un dipôle électrostatique constitué de deux charges ponctuelles opposées $+q$ et $-q$, séparées par une distance $"AB" = a$. D'après le théorème de superposition, le potentiel créé par ce doublet en un point M s'écrit
        $ V("M") = q/(4 pi epsilon_0) (1/"AM" - 1/"BM") $
    ],
    doublet,
)

// Cahier : « en fonction de a et θ ».
#question(réponse: [ⓒ])[
    Laquelle de ces propositions donne l'expression de $"AM" = norm(arrow("AM"))$ au carré en fonction de $a$, $r$ et $theta$ ?
    #choix[$"AM"^2 = r^2 + (a/2)^2 - a r sin(theta)$][$"AM"^2 = r^2 + (a/2)^2 + a r cos(theta)$][$"AM"^2 = r^2 + (a/2)^2 - a r cos(theta)$]
][
    Réponse ⓒ. $"AM"^2 = norm(arrow("OM") - arrow("OA"))^2 = "OM"^2 + "OA"^2 - 2 arrow("OM") dot arrow("OA") = r^2 + (a/2)^2 - 2 times r times a/2 cos(theta)$
]

On se place dans l'approximation dipolaire, c'est-à-dire loin du doublet de charges : $r >> a$.

#question(réponse: [$1/"AM" approx 1/r (1 + (a cos(theta))/(2 r))$])[
    Réaliser un développement limité de $1/"AM"$ à l'ordre 1 en $a slash r$.
][
    $1/"AM" = 1/r (1 - (a cos(theta))/r + (a/(2 r))^2)^(-1 slash 2)$. Le terme $(a/(2 r))^2$ est d'ordre 2 : on le néglige. Avec $(1 + epsilon)^alpha approx 1 + alpha epsilon$ quand $epsilon -> 0$,
    $ 1/"AM" approx 1/r (1 + (a cos(theta))/(2 r)) $
]

#question(réponse: [$1/"BM" approx 1/r (1 - (a cos(theta))/(2 r))$])[
    Même question pour $1/"BM"$.
][
    De même, $"BM"^2 = r^2 + (a/2)^2 + a r cos(theta)$, donc $1/"BM" approx 1/r (1 - (a cos(theta))/(2 r))$.
]

#question(réponse: [$V("M") = (q a cos(theta))/(4 pi epsilon_0 r^2)$])[
    En déduire l'expression du potentiel $V("M")$ dans l'approximation dipolaire.
][
    $
        V("M") = q/(4 pi epsilon_0 r) (1 + (a cos(theta))/(2 r) - 1 + (a cos(theta))/(2 r)) = (q a cos(theta))/(4 pi epsilon_0 r^2)
    $
]
