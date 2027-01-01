#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "27.8",
    titre: "Pression dans un immeuble",
    durée: 2,
)

#let circuit-eau = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (eau, métal) = (luma(85%), luma(65%))
    let e = 0.5 // diamètre du tuyau
    let (h, r) = (3.7, 0.6) // hauteur du tube, rayon intérieur des coudes
    // Le tube T.
    rect((0, 0), (e, h), fill: eau, stroke: none)
    for x in (0, e) { line((x, 0), (x, h), stroke: 0.8pt) }
    // Le coude C, un peu plus large que le tube.
    let b = 0.08
    merge-path(close: true, fill: métal, stroke: 0.8pt, {
        arc((-b, h), start: 180deg, stop: 90deg, radius: r + e + b)
        arc((e + r, h + r - b), start: 90deg, stop: 180deg, radius: r - b)
    })
    // Le tuyau horizontal, son retour vers le bas et le jet.
    let (x1, x2) = (e + r, 2.6)
    merge-path(close: true, fill: eau, stroke: none, {
        line((x1, h + r + e), (x2, h + r + e))
        arc((x2, h + r + e), start: 90deg, stop: 0deg, radius: 0.35 + e)
        line((x2 + 0.35 + e, h), (x2 + 0.35, h))
        line((x2 + 0.35, h), (x2 + 0.35, h + r - 0.35))
        arc((x2 + 0.35, h + r - 0.35), start: 0deg, stop: 90deg, radius: 0.35)
        line((x2, h + r), (x1, h + r))
    })
    merge-path(stroke: 0.8pt, {
        line((x1, h + r + e), (x2, h + r + e))
        arc((x2, h + r + e), start: 90deg, stop: 0deg, radius: 0.35 + e)
        line((x2 + 0.35 + e, h + r - 0.35), (x2 + 0.35 + e, h))
    })
    merge-path(stroke: 0.8pt, {
        line((x1, h + r), (x2, h + r))
        arc((x2, h + r), start: 90deg, stop: 0deg, radius: 0.35)
        line((x2 + 0.35, h + r - 0.35), (x2 + 0.35, h))
    })
    rect((x2 + 0.35, h - 0.3), (x2 + 0.35 + e, h - 1.6), fill: luma(90%), stroke: none)
    rect((x2 + 0.2, h), (x2 + 0.5 + e, h - 0.32), fill: métal, stroke: 0.8pt)
    // Le robinet.
    line((2.2, h + r), (2.2, h + r + e + 0.45), stroke: 1.4pt)
    line((1.8, h + r + e + 0.45), (2.6, h + r + e + 0.45), stroke: 1.4pt)
    content((2.72, h + r + e + 0.45), anchor: "west", $R_0$)
    content((-0.45, h + 0.4), $C$)
    content((-0.35, h / 2), $T$)
    content((e / 2, -0.3), $P_i$)
    content((x2 + 0.5 + e, h - 1.1), anchor: "west", $P_0$)
    line((1.3, 0), (1.3, h), mark: (symbol: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    content((1.42, h / 2), anchor: "west", $L$)
})

#let (L, D, k1, k2, Dv, P0, μ, g) = (19, 10e-3, 1.3, 1.5, 0.25e-3, 1e5, 1000, 9.81)
#let U = Dv / (calc.pi * D * D / 4)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie le circuit d'eau d'un immeuble. Il comprend un tuyau $T$ de longueur $L = #quan[19 m]$ permettant d'amener de l'eau jusqu'au dernier étage. Son diamètre est $D = #quan[10 mm]$. À l'extrémité de ce tube se trouve un coude $C$ permettant l'accès à un robinet $R_0$.

        Au passage dans le coude et dans le robinet, le fluide subit les pertes de charge singulières $Delta P_C = 1/2 k_1 mu U_1^2$ et $Delta P_(R_0) = 1/2 k_2 mu U_2^2$, correspondant à des pertes de pression. On note $U_1$ et $U_2$ les vitesses débitantes respectivement en amont du coude et du robinet. On donne $k_1 = #num("1.3")$ et $k_2 = #num("1.5")$.

        On rappelle que le débit volumique s'écrit $D_v = S U$, avec $S$ la section de l'écoulement. On donne la relation de Bernoulli généralisée, permettant de prendre en compte les chutes de pression liées à la dissipation d'énergie mécanique au sein d'un écoulement réel (pertes de charge) :
        $ 1/2 Delta v^2 + (Delta P)/mu + g Delta z = w_u - (Delta P_"pc")/mu $
    ],
    circuit-eau,
)

#question(réponse: [$U_1 = U_2 = #qty(U, "m/s", chiffres: 2)$])[
    Le débit volumique voulu est de #quan[0.25 L/s]. Calculer les vitesses $U_1$ et $U_2$.
][
    Le diamètre est le même dans tout le circuit, donc les vitesses sont égales :
    $ U_1 = U_2 = D_v/S = (4 D_v)/(pi D^2) = #qty(U, "m/s", chiffres: 2) $
]

#question(réponse: [$P_i = #quan[3.0 bar]$])[
    Quelle pression $P_i$ faut-il imposer en amont du circuit d'eau, sachant que $P_0 = #quan[1.0 bar]$ ?
][
    On applique la relation de Bernoulli généralisée, multipliée par $mu$, entre le bas du tuyau vertical et un point en aval du robinet. Il n'y a pas de pompe ($w_u = 0$) et la vitesse $U$ est la même aux deux points :
    $ 0 + P_0 - P_i + mu g L = -1/2 mu U^2 (k_1 + k_2) $
    $ P_i = P_0 + mu g L + 1/2 mu U^2 (k_1 + k_2) = #qty(P0 + μ * g * L + μ * U * U * (k1 + k2) / 2, "Pa", chiffres: 2) = #quan[3.0 bar] $
]
