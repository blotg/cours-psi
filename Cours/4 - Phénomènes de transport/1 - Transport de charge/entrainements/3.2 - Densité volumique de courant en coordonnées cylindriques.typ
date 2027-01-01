#import "@local/prepa:0.1.1": *
#import "schémas.typ": conducteur

#show: entrainement.with(
    numéro: "3.2",
    titre: "Densité volumique de courant en coordonnées cylindriques",
    durée: 1,
    lettres: false,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Soit un conducteur cylindrique (rayon $a$ et longueur $ell$) d'axe $(O z)$ parcouru par un courant d'intensité $I = integral.double va(j) dot va(dd(S))$, où $va(j) = j_0 b/r ez$ est le vecteur densité volumique de courant, avec $j_0$ et $b$ constants, et $va(dd(S)) = dd(S) ez$ un élément de section orientée.

        // Cahier : le facteur b/r manque dans la deuxième intégrale du corrigé.
        #question(réponse: [$I = 2 j_0 S b/a$])[
            Exprimer $I$ en fonction de la section $S$ du conducteur, du rayon $a$ et des constantes $j_0$ et $b$.
        ][
            La couronne comprise entre $r$ et $r + dd(r)$ a pour surface $2 pi r dd(r)$, donc
            $ I = integral.double j_0 b/r dd(S) = integral_0^a j_0 b/r 2 pi r dd(r) = 2 pi j_0 b a $
            Or $S = pi a^2$, donc $I = 2 j_0 S b/a$.
        ]
    ],
    conducteur({
        import cetz.draw: *
        line((-0.55, 0), (0.4, 0), mark: (end: ">", fill: black, scale: 0.7), stroke: 0.9pt)
        content((0.5, 0.05), anchor: "west", $va(j)$)
    }),
)
