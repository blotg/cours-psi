#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.13",
    titre: "Forces de pression",
    durée: 3,
)

// Le piston dans la conduite, et les vecteurs surface sortants de ses deux faces.
#let piston = canvas(length: 0.8cm, {
    import cetz.draw: *
    let flèche = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.8pt)
    rect((-0.11, 0), (0.11, 2), fill: luma(50%), stroke: none)
    line((-2, 0), (2, 0), stroke: 0.8pt)
    line((-2, 2), (2, 2), stroke: 0.8pt)
    line((0.11, 1.5), (0.6, 1.5), ..flèche)
    content((0.7, 1.5), anchor: "west", $va(dd(S)_d)$)
    line((-0.11, 0.5), (-0.6, 0.5), ..flèche)
    content((-0.7, 0.5), anchor: "east", $va(dd(S)_g)$)
    line((-2, -0.5), (2, -0.5), ..flèche)
    line((0, -0.6), (0, -0.4), stroke: 0.8pt)
    content((2.25, -0.5), $x$)
    content((0, -0.9), $x = 0$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère un piston de section $S$, d'épaisseur négligeable et de masse $m$ se trouvant en $x = 0$. Il sépare deux fluides de même impédance $Z$. Une onde acoustique se propage selon les $x$ croissants. Elle est partiellement réfléchie et partiellement transmise par le piston. La surpression associée à l'onde acoustique s'exprime :
        $
            p(x, t) = cases(
                p_(i 0) cos(omega t - k x) + p_(r 0) cos(omega t + k x + phi_r) quad & "si" x <= 0,
                p_(t 0) cos(omega t - k x + phi_t) & "si" x >= 0,
            )
        $
        Elle est uniforme sur la section du piston.
    ],
    piston,
)

La force de pression $va(F_P)$ s'exerçant sur une surface $cal(S)$ à la frontière d'un volume $cal(V)$ s'exprime $va(F_P) = -integral.double_cal(S) P va(dd(S))$, où $P$ est la pression et $va(dd(S))$ un vecteur surface dirigé de l'intérieur du volume vers l'extérieur. On rappelle que la pression en un point M s'exprime $P("M", t) = P_0 + p("M", t)$ où $P_0$ est la pression du fluide au repos.

#question(réponse: [ⓐ])[
    Comment s'exprime la force de pression s'exerçant à gauche du piston ?
    #choix(colonnes: 2)[$(P_0 + p_(i 0) cos(omega t) + p_(r 0) cos(omega t + phi_r)) S ex$][$-(P_0 + p_(i 0) cos(omega t) + p_(r 0) cos(omega t + phi_r)) S ex$][$(P_0 + p_(i 0) cos(omega t) - p_(r 0) cos(omega t + phi_r)) S ex$][$-(P_0 + p_(i 0) cos(omega t) - p_(r 0) cos(omega t + phi_r)) S ex$]
][
    Réponse ⓐ. À gauche, le vecteur surface sortant est $va(dd(S)_g) = -dd(S) ex$ :
    $ va(F)_(P, g) = -integral.double_cal(S) P(0^-, t) va(dd(S)_g) = integral.double_cal(S) P(0^-, t) dd(S) ex = (P_0 + p_(i 0) cos(omega t) + p_(r 0) cos(omega t + phi_r)) S ex $
]

#question(réponse: [ⓑ])[
    Comment s'exprime la force de pression à droite du piston ?
    #choix(colonnes: 2)[$(P_0 + p_(t 0) cos(omega t + phi_t)) S ex$][$-(P_0 + p_(t 0) cos(omega t + phi_t)) S ex$]
][
    Réponse ⓑ. À droite, $va(dd(S)_d) = dd(S) ex$ :
    $ va(F)_(P, d) = -integral.double_cal(S) P(0^+, t) va(dd(S)_d) = -integral.double_cal(S) P(0^+, t) dd(S) ex = -(P_0 + p_(t 0) cos(omega t + phi_t)) S ex $
]
