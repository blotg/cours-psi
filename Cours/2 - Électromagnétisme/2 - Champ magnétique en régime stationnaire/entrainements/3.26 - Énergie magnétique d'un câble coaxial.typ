#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "3.26",
    titre: "Énergie magnétique d'un câble coaxial",
    durée: 4,
)

#let câble = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (R1, R2, L, k) = (0.62, 1.25, 5.2, 0.38)
    let clair = rgb("#d9d9ff")
    let dégradé = gradient.linear(clair, white, clair, angle: 90deg)
    // La gaine, sa face de droite et l'âme en tirets.
    circle((0, 0), radius: (k * R2, R2), fill: dégradé, stroke: none)
    rect((0, -R2), (L, R2), fill: dégradé, stroke: none)
    arc((0, R2), start: 90deg, stop: 270deg, radius: (k * R2, R2), stroke: 0.4pt)
    for s in (-1, 1) {
        line((0, s * R2), (L, s * R2), stroke: 0.4pt)
        line((0, s * R1), (L, s * R1), stroke: (dash: "dashed", thickness: 0.6pt))
    }
    circle((L, 0), radius: (k * R2, R2), fill: clair, stroke: 0.6pt)
    circle((L, 0), radius: (k * R1, R1), fill: white, stroke: 0.6pt)
    line((-0.7, 0), (L + 1, 0), ..trait-fléché())
    content((L + 1, 0), anchor: "west", padding: 0.08, $z$)
    // Les cotes.
    line((0, R2 + 0.25), (L, R2 + 0.25), ..trait-fléché(double: true, échelle: 0.5, épaisseur: 0.5pt))
    content((L / 2, R2 + 0.25), anchor: "south", padding: 0.08, $ell$)
    for (x, R, y, nom, ancre) in ((0.7, R1, 0.32, $R_1$, "east"), (1.3, R2, 0.92, $R_2$, "west")) {
        line((x, 0), (x, R), ..trait-fléché(échelle: 0.5, épaisseur: 0.5pt))
        content((x, y), anchor: ancre, padding: 0.08, nom)
    }
    // Le courant va vers +z sur l'âme, et revient par la gaine.
    let courant = trait-fléché(épaisseur: 1.1pt, échelle: 0.7)
    line((2.2, -R1), (2.8, -R1), ..courant)
    content((2.45, -R1), anchor: "south", padding: 0.14, $I$)
    line((4, -R2), (3.4, -R2), ..courant)
    content((3.75, -R2), anchor: "south", padding: 0.16, $I$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Un cylindre long et creux de rayon $R_1$ est parcouru en surface par un courant d'intensité $I$. Ce courant « revient » par un cylindre de rayon $R_2 > R_1$, coaxial au premier et d'épaisseur négligeable. Cet ensemble forme un câble coaxial de longueur $ell$ et d'axe $(O z)$. Le champ magnétostatique produit est, en coordonnées cylindriques :
        $ va(B) = cases(gap: #0.7em, va(0) & "pour" r < R_1, display((mu_0 I)/(2 pi r) etheta) quad & "pour" R_1 <= r <= R_2, va(0) & "pour" r > R_2) $
    ],
    câble,
)

#question(réponse: [$Phi_p = (mu_0 I ell)/(2 pi) ln(R_2/R_1)$])[
    Exprimer le flux propre $Phi_p$, c'est-à-dire le flux du champ magnétostatique à travers une tranche du câble de surface #box($S = ell R_2$), en fonction de $I$, $ell$, $R_1$ et $R_2$.
][
    La tranche est un rectangle qui contient l'axe, de normale $etheta$. Le champ y est nul pour $r < R_1$ :
    $ Phi_p = integral.double va(B) dot va(dd(S)) = integral_(R_1)^(R_2) (mu_0 I)/(2 pi r) ell dd(r) = (mu_0 I ell)/(2 pi) ln(R_2/R_1) $
]

#question(réponse: auto)[
    En déduire l'expression de l'inductance propre par unité de longueur $Lambda = L/ell = Phi_p/(ell I)$ du câble en fonction de $R_1$ et $R_2$.
][
    $Lambda = mu_0/(2 pi) ln(R_2/R_1)$
]

On rappelle que la densité volumique d'énergie magnétique a pour expression $w_m = B^2/(2 mu_0)$ et que l'énergie magnétique s'exprime alors comme $W_m = integral.triple w_m dd(tau)$.

#question(réponse: [$W_m = (mu_0 I^2 ell)/(4 pi) ln(R_2/R_1)$])[
    Déterminer l'expression de l'énergie magnétique $W_m$ correspondant à une portion de longueur $ell$ du câble ainsi formé en fonction de $I$, $ell$, $R_1$ et $R_2$.
][
    Le champ ne dépend que de $r$ : on découpe le volume en couronnes cylindriques comprises entre $r$ et $r + dd(r)$, de volume #box($dd(tau) = 2 pi r ell dd(r)$).
    $ W_m = integral_(R_1)^(R_2) 1/(2 mu_0) ((mu_0 I)/(2 pi r))^2 2 pi r ell dd(r) = (mu_0 I^2 ell)/(4 pi) integral_(R_1)^(R_2) dd(r)/r = (mu_0 I^2 ell)/(4 pi) ln(R_2/R_1) $
]

#question(réponse: [$Lambda = mu_0/(2 pi) ln(R_2/R_1)$])[
    En déduire l'expression de l'inductance propre par unité de longueur $Lambda = L/ell = (2 W_m)/(ell I^2)$ du câble en fonction de $R_1$ et $R_2$.
][
    $Lambda = mu_0/(2 pi) ln(R_2/R_1)$ : on retrouve l'expression obtenue avec le flux propre.
]
