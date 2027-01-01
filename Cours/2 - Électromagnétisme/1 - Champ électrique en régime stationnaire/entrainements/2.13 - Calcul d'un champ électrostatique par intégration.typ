#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.13",
    titre: "Calcul d'un champ électrostatique par intégration",
    durée: 4,
)

#let fond = rgb("#b3b3ff")
#let axe = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.6pt)
#let tirets = (dash: "dashed", thickness: 0.5pt)

// Le disque vu en perspective, et le point M sur son axe.
#let profil = canvas(length: 0.7cm, {
    import cetz.draw: *
    let (P, M) = ((0.12, 0.75), (2.4, 0))
    circle((0, 0), radius: (0.5, 1.5), fill: fond, stroke: 0.6pt)
    line((0, 0), (0.028, 0.18), (0.21, 0.18), (0.18, 0), close: true, fill: rgb("#ffb3b3"), stroke: 0.4pt)
    line((0, 0), (3.5, 0), ..axe)
    content((3.5, 0), anchor: "north", padding: 0.12, $z$)
    line((0, 0), P, M, stroke: tirets)
    for p in ((0, 0), P, M) { circle(p, radius: 0.05, fill: black) }
    content((0, 0), anchor: "north", padding: 0.12)[O]
    content(P, anchor: "south", padding: 0.12)[P]
    content(M, anchor: "south", padding: 0.12, $"M"(z)$)
})

// Le disque vu de face, avec l'élément de surface en P(r, θ).
#let face = canvas(length: 0.7cm, {
    import cetz.draw: *
    let R = 1.6
    let polaire(r, θ) = (r * calc.cos(θ), r * calc.sin(θ))
    let (r1, r2, θ1, θ2) = (0.55, 1.35, 18deg, 52deg)
    circle((0, 0), radius: R, fill: fond, stroke: 0.6pt)
    line((-R - 0.3, 0), (R + 0.6, 0), ..axe)
    content((R + 0.6, 0), anchor: "west", padding: 0.08, $x$)
    line((0, -R - 0.25), (0, R + 0.45), ..axe)
    content((0, R + 0.45), anchor: "south", padding: 0.08, $y$)
    let bord(r, a, b) = range(0, 11).map(i => polaire(r, a + (b - a) * i / 10))
    for θ in (θ1, θ2) { line((0, 0), polaire(2.25, θ), stroke: tirets) }
    line(..bord(r2, θ1, θ2), ..bord(r1, θ2, θ1), close: true, fill: rgb("#6666ff"), stroke: 0.6pt)
    circle(polaire(0.85, 35deg), radius: 0.05, fill: black)
    content(polaire(0.85, 35deg), anchor: "west", padding: 0.08)[P]
    line(..bord(2.2, θ1, θ2), ..axe)
    content(polaire(2.25, 35deg), anchor: "south-west", padding: 0.03, $dd(theta)$)
    let décalé(r) = (rel: (-0.14, 0.14), to: polaire(r, θ2))
    line(décalé(r1), décalé(r2), mark: (symbol: ">", fill: black, scale: 0.45), stroke: 0.5pt)
    content(décalé(0.9), anchor: "south-east", padding: 0.02, $dd(r)$)
    line((0, 0), polaire(R, 225deg), mark: (symbol: ">", fill: black, scale: 0.6), stroke: 0.6pt)
    content(polaire(0.85, 225deg), anchor: "north-west", padding: 0.05, $R$)
    bezier((1.75, -0.95), polaire(0.95, 21deg), (1.7, -0.3), (0.95, -0.1), ..axe)
    content((1.75, -0.95), anchor: "north", padding: 0.05, $dd(S)$)
})

#grid(
    columns: (1fr, auto, auto),
    column-gutter: 1.2em,
    align: horizon,
    [
        // Cahier : le signe de z n'est pas précisé ; le résultat suppose z > 0.
        Un disque, d'axe $(O z)$ et de rayon $R$, possède une densité surfacique de charge uniforme $sigma$. On note P un point du disque tandis que M est un point de l'espace qui appartient à l'axe $(O z)$, de cote $z > 0$.
    ],
    profil,
    face,
)

#question(réponse: [ⓓ])[
    Comment s'exprime l'aire élémentaire $dd(S)$ centrée sur $"P"(r, theta)$ ?
    #choix[$dd(S) = r dd(r) dd(z)$][$dd(S) = r sin(theta) dd(r) dd(theta)$][$dd(S) = dd(x) dd(z)$][$dd(S) = r dd(r) dd(theta)$]
][
    Réponse ⓓ. En coordonnées cylindriques, $va(dd(ell)) = dd(r) er + r dd(theta) etheta + dd(z) ez$. Sur le disque, $z$ est fixé (à 0) : l'aire s'obtient en multipliant les deux autres composantes.
]

#question(réponse: [ⓒ])[
    Quelle est l'expression du produit scalaire $arrow("PM") dot ez$ ?
    #choix[$arrow("PM") dot ez = "PM"$][$arrow("PM") dot ez = dd(z)$][$arrow("PM") dot ez = z$][$arrow("PM") dot ez = r$]
][
    // Cahier : PM = r er + z ez, mais OP = r er donc PO = −r er.
    Réponse ⓒ. D'après la relation de Chasles, $arrow("PM") = arrow("PO") + arrow("OM") = -r er + z ez$, donc $arrow("PM") dot ez = z$.
]

#question(réponse: [ⓑ])[
    Quelle est l'expression de la distance $"PM" = norm(arrow("PM"))$ ?
    #choix[$"PM" = z^2 + r^2$][$"PM" = sqrt(z^2 + r^2)$][$"PM" = sqrt(dd(z)^2 + dd(r)^2)$][$"PM" = dd(r) + dd(z)$]
][
    Réponse ⓑ. $"PM" = sqrt(arrow("PM") dot arrow("PM")) = sqrt(z^2 + r^2)$ : c'est le théorème de Pythagore dans le triangle OPM.
]

Le théorème de superposition énonce que le champ électrique en M est la somme des champs électriques créés par chaque élément de surface d'aire $dd(S)$ et de charge $dd(Q) = sigma dd(S)$. L'expression du champ créé par une source ponctuelle permet alors d'exprimer la composante axiale $E_z = va(E) dot ez$ du champ créé par le disque sur l'axe $(O z)$ par :
$
    E_z = integral.double_"P" (sigma dd(S))/(4 pi epsilon_0) (arrow("PM") dot ez)/"PM"^3 = integral_(r=0)^R integral_(theta=0)^(2 pi) (sigma r dd(r) dd(theta))/(4 pi epsilon_0) z/(r^2 + z^2)^(3 slash 2)
$

#question(réponse: [$E_z = sigma/(2 epsilon_0) (1 - z/sqrt(z^2 + R^2))$])[
    Calculer l'intégrale précédente à l'aide du changement de variable $u = r^2$.
][
    On sépare les variables. Avec $dd(u) = 2 r dd(r)$ :
    $
        E_z & = (sigma z)/(8 pi epsilon_0) integral_0^(2 pi) dd(theta) times integral_0^(R^2) (u + z^2)^(-3 slash 2) dd(u) = (sigma z)/(4 epsilon_0) [-2 (u + z^2)^(-1 slash 2)]_0^(R^2) \
            & = (sigma z)/(2 epsilon_0) (1/z - 1/sqrt(R^2 + z^2)) = sigma/(2 epsilon_0) (1 - z/sqrt(z^2 + R^2))
    $
]

#question(réponse: [$E_z = sigma/(2 epsilon_0)$])[
    Simplifier l'expression obtenue en d) si $z << R$ afin de retrouver l'expression du champ créé par un plan infini uniformément chargé.
][
    $z slash sqrt(z^2 + R^2) -> 0$ quand $z slash R -> 0$, donc $E_z = sigma/(2 epsilon_0)$.
]

#question(réponse: [$E_z = Q_0/(4 pi epsilon_0 z^2)$])[
    Sachant que $(1 + epsilon)^alpha = 1 + alpha epsilon$ à l'ordre 1 en $epsilon$ quand $epsilon -> 0$, simplifier l'expression obtenue en d) si $z >> R$ afin de retrouver l'expression du champ créé par une charge ponctuelle $Q_0 = pi R^2 sigma$.
][
    $R^2 slash z^2$ est petit devant 1, donc
    $
        z/sqrt(z^2 + R^2) = (1 + R^2/z^2)^(-1 slash 2) approx 1 - R^2/(2 z^2) quad "d’où" quad E_z = sigma/(2 epsilon_0) times R^2/(2 z^2) = (pi R^2 sigma)/(4 pi epsilon_0 z^2) = Q_0/(4 pi epsilon_0 z^2)
    $
    C'est bien le champ créé à la distance $z$ par une charge ponctuelle $Q_0$.
]
