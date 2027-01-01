#import "@local/prepa:0.1.1": *
#import "schémas.typ": barre

#show: entrainement.with(
    numéro: "11.2",
    titre: "Équation de la chaleur",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie une barre homogène de section $S$, de longueur $L$, dont la surface latérale est calorifugée et dont les extrémités gauche et droite sont mises en contact thermique parfait avec des thermostats de températures respectives $T_1$ et $T_2$. On se place en coordonnées cartésiennes. Initialement, l'ensemble de la barre est à la température $T_0$.

        #question(réponse: [ⓐ])[
            Le champ de température est de la forme :
            #choix(colonnes: 3)[$T = T(x, t)$][$T = T(x, y, t)$][$T = T(x)$][$T = T(x, y)$][$T = T(y, t)$][$T = T(x, y, z, t)$]
        ][
            Réponse ⓐ. La surface latérale est calorifugée, donc la situation est unidimensionnelle : la température ne dépend spatialement que de $x$. Elle évolue dans le temps à partir de $T_0$.
        ]
    ],
    barre,
)

// Cahier : « vecteur de densité volumique de courant thermique » ; c'est une
// densité surfacique.
#question(réponse: [ⓐ])[
    Le vecteur densité de courant thermique $va(j_Q)$ est de la forme :
    #choix(colonnes: 3)[$va(j_Q) = j_Q (x, t) ex$][$va(j_Q) = j_Q (x, y, t) ex$][$va(j_Q) = j_(Q x) (x, y) ex + j_(Q y) (x, y) ey$][$va(j_Q) = j_Q (x) ex$][$va(j_Q) = j_Q (y, t) ey$][$va(j_Q) = j_Q (x, y, z, t) ex$]
][
    Réponse ⓐ. $va(j_Q) = -lambda grad T = -lambda pdv(T, x) ex$ est dirigé selon $ex$ et dépend des mêmes variables que $T$.
]

#question(réponse: [ⓑ])[
    L'équation de la chaleur $pdv(T, t) = D Delta T$ s'écrit ici :
    #choix[$pdv(T, t) = D pdv(T, y, 2)$][$pdv(T, t) = D pdv(T, x, 2)$][$pdv(T, t) = D (pdv(T, x, 2) + pdv(T, y, 2))$][$0 = D dv(T, x, 2)$]
][
    Réponse ⓑ. On peut la retrouver par un bilan sur une tranche. La variation d'énergie interne pendant $dd(t)$ est $dd(U) = mu c S dd(x) pdv(T, t) dd(t)$. Elle est due au transfert thermique
    $ delta Q = (j_Q (x, t) - j_Q (x+dd(x), t)) S dd(t) = -pdv(j_Q, x) S dd(x) dd(t) = lambda pdv(T, x, 2) S dd(x) dd(t) $
    $dd(U) = delta Q$ se simplifie en $pdv(T, t) = D pdv(T, x, 2)$ avec $D = lambda/(mu c)$.
]
