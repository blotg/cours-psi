#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.4",
    titre: "Unité ?",
    durée: 1,
    lettres: false,
)

#let paroi = canvas(length: 0.8cm, {
    import cetz.draw: *
    let flèche = (mark: (end: "stealth", fill: black, scale: 0.6), stroke: 0.6pt)
    let h = 2.6
    rect((-0.2, 0), (0, h), fill: luma(69%), stroke: none)
    line((0, 0), (0, h), stroke: 0.6pt)
    line((0, h - 0.2), (0.3, h - 0.1), stroke: 0.5pt)
    content((0.3, h - 0.15), anchor: "west", padding: 0.08, $T_p$)
    // Le fluide en mouvement le long de la paroi.
    arc((0.65, 2.05), start: 100deg, stop: 260deg, radius: 0.55, ..flèche)
    content((0.95, 1.5), $T_f$)
    line((0, 0.4), (0.8, 0.4), ..flèche)
    content((0.8, 0.42), anchor: "west", padding: 0.08, $va(n)_(p -> f)$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère une paroi solide fixe de température $T_p$ en contact avec un fluide en mouvement de température différente $T_f$. Les transferts thermiques de la paroi vers le fluide peuvent être modélisés par la loi de Newton donnant le vecteur densité de courant thermique conducto-convectif :
        $ va(j)_"cc" = h (T_p - T_f) va(n)_(p -> f) $
        où $h$ est nommé _coefficient de transfert conducto-convectif_.

        #question(réponse: [#unit("W/K/m^2")])[
            En quelle unité s'exprime $h$ ?
        ][
            $j_"cc"$ s'exprime en #unit("W/m^2") et $T_p - T_f$ en #unit("K"), donc $h$ s'exprime en #unit("W/K/m^2").
        ]
    ],
    paroi,
)
