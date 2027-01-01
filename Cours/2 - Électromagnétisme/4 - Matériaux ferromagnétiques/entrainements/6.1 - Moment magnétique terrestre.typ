#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "6.1",
    titre: "Moment magnétique terrestre",
    durée: 2,
)

#let terre = canvas(length: 0.8cm, {
    import cetz.draw: *
    let R = 1.55
    let axe = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.6pt)
    let dir = 25deg // direction de OM, comptée depuis l'horizontale
    let M = (dir, R)
    circle((0, 0), radius: R, stroke: 0.6pt)
    line((0, -2.15), (0, 2.2), ..axe)
    content((0, 2.2), anchor: "south", padding: 0.08, $z$)
    content((0.08, 1.85), anchor: "west")[Nord]
    content((0.08, -1.85), anchor: "west")[Sud]
    circle((0, 0), radius: 0.06, fill: black)
    content((-0.1, 0), anchor: "east", padding: 0.05)[O]
    line((0, 0), (-115deg, R), ..axe)
    content((-0.6, -0.7), anchor: "east", $R_T$)
    line((0, 0), M, stroke: (dash: "dashed", thickness: 0.5pt))
    arc((0, 0.52), start: 90deg, stop: dir, radius: 0.52, ..axe)
    content((0.32, 0.72), $theta$)
    // La base sphérique en M : eφ entre dans la figure.
    line(M, (rel: (dir, 1)), ..axe)
    content((rel: (dir, 1), to: M), anchor: "west", padding: 0.06, $er$)
    line(M, (rel: (dir - 90deg, 1), to: M), ..axe)
    content((rel: (dir - 90deg, 1), to: M), anchor: "north-west", padding: 0.02, $etheta$)
    circle(M, radius: 0.15, fill: white, stroke: 0.6pt)
    for a in (45deg, 135deg) { line((rel: (a, 0.15), to: M), (rel: (a, -0.15), to: M), stroke: 0.6pt) }
    content((rel: (0.3, -0.2), to: M), anchor: "west", $ephi$)
    content((rel: (-0.02, 0.25), to: M), anchor: "south")[M]
})

#let (B, θ, RT) = (5.1e-5, 41deg, 6370e3)
#let racine = calc.sqrt(4 * calc.pow(calc.cos(θ), 2) + calc.pow(calc.sin(θ), 2))
#let moment = -1e7 * calc.pow(RT, 3) * B / racine

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un étudiant à Paris utilise son portable pour mesurer l'intensité du champ magnétique terrestre. Il mesure $B_T = #quan[5.1e-5 T]$. Le noyau ferreux de la Terre peut être modélisé par un dipôle magnétique de moment magnétique $va(cal(M))$ que l'étudiant cherche à déterminer à partir de sa mesure.

        Pour rappel : un dipôle magnétique $va(cal(M)) = cal(M) ez$, situé au centre O d'un repère, crée un champ magnétique dans le vide dont les composantes en coordonnées sphériques ont pour expression à grande distance du point O :
        $ B_r = (2 mu_0 cal(M) cos theta)/(4 pi r^3) quad quad B_theta = (mu_0 cal(M) sin theta)/(4 pi r^3) quad quad B_phi = 0 $
        Si l'on se place à Paris, on a $theta_P = #quan[41 °]$ et $R_T = #quan[6370 km]$. On donne $mu_0 = 4 pi dot 10^(-7) thin #unit("T m/A")$.
    ],
    terre,
)

#question(réponse: [ⓑ])[
    Le moment magnétique terrestre est dirigé du nord géographique vers le sud. En adoptant la notation $va(cal(M)) = cal(M) ez$, $cal(M)$ est-il :
    #choix[positif ?][négatif ?]
][
    Réponse ⓑ. Le vecteur $ez$ est dirigé du sud vers le nord, donc $cal(M) = va(cal(M)) dot ez < 0$.
]

#question(réponse: [$norm(va(B)) = (mu_0 abs(cal(M)))/(4 pi R_T^3) sqrt(4 cos^2 theta_P + sin^2 theta_P)$])[
    Exprimer la norme du champ magnétique à Paris en fonction de $cal(M)$, $mu_0$, $theta_P$ et $R_T$.
][
    $ norm(va(B)) = sqrt(B_r^2 + B_theta^2 + B_phi^2) = (mu_0 abs(cal(M)))/(4 pi R_T^3) sqrt(4 cos^2 theta_P + sin^2 theta_P) $
]

#question(réponse: [$cal(M) = #qty(moment, "A m^2", chiffres: 2)$])[
    En déduire la valeur de $cal(M)$ d'après la mesure de $B_T$.
][
    $cal(M)$ est négatif, donc
    $ cal(M) = -(4 pi R_T^3 B_T)/(mu_0 sqrt(4 cos^2 theta_P + sin^2 theta_P)) = -(4 pi times (#quan[6370e3 m])^3 times #quan[5.1e-5 T])/(4 pi dot 10^(-7) thin #unit("T m/A") times sqrt(4 cos^2 (#quan[41 °]) + sin^2 (#quan[41 °]))) = #qty(moment, "A m^2", chiffres: 2) $
]

// Cahier : pas de réponse à cette question.
#question(réponse: [Un résultat proche de #qty(moment, "A m^2", chiffres: 1)])[
    Prenez votre téléphone et trouvez une application qui permette de mesurer le champ magnétique terrestre à l'endroit exact où vous vous trouvez. On peut considérer que le rayon terrestre est le même chez vous qu'à Paris. Calculez $cal(M)$ à partir de vos valeurs.
][
    Dans l'expression précédente, on remplace $B_T$ par sa propre mesure et $theta_P$ par l'angle $theta = #quan[90 °] - "latitude"$ du lieu. On doit retrouver un résultat proche de #qty(moment, "A m^2", chiffres: 1), puisque $cal(M)$ ne dépend pas du lieu de la mesure.
]
