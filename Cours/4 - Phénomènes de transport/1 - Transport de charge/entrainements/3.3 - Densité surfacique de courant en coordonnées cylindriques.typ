#import "@local/prepa:0.1.1": *
#import "schémas.typ": conducteur

#show: entrainement.with(
    numéro: "3.3",
    titre: "Densité surfacique de courant en coordonnées cylindriques",
    durée: 1,
    lettres: false,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        // Cahier : « un vecteur densité surfacique de courant constant », alors que la
        // direction de eθ dépend du point : c'est la norme qui est constante.
        Soit un conducteur cylindrique (rayon $a$ et longueur $ell$) d'axe $(O z)$ parcouru par un courant d'intensité $I = integral va(j_"s") dot va(dd(ell))$, où $va(j_"s") = j_"s,0" etheta$ est un vecteur densité surfacique de courant de norme constante et où $va(dd(ell)) = dd(z) etheta$ est un élément de longueur orientée.

        #question(réponse: [$I = j_"s,0" ell$])[
            Exprimer $I$ en fonction de la longueur $ell$ du conducteur et de la constante $j_"s,0"$.
        ][
            $ I = integral va(j_"s") dot va(dd(ell)) = integral_0^ell j_"s,0" etheta dot dd(z) etheta = integral_0^ell j_"s,0" dd(z) = j_"s,0" ell $
        ]
    ],
    // L'axe z va vers la droite : sur la face visible, eθ = ez ∧ er descend.
    // Cahier : la flèche monte, ce qui est le sens de −eθ.
    conducteur({
        import cetz.draw: *
        arc((0.03, 0.36), start: 31deg, stop: -31deg, radius: (0.42, 0.7), mark: (end: ">", fill: black, scale: 0.7), stroke: 0.9pt)
        content((0.3, 0.05), anchor: "west", $va(j_"s")$)
    }),
)
