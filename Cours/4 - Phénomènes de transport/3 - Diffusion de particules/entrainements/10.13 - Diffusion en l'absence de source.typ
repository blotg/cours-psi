#import "@local/prepa:0.1.1": *
#import "schémas.typ": tranche

#show: entrainement.with(
    numéro: "10.13",
    titre: "Diffusion en l'absence de source",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On note $n$ le nombre de particules par unité de volume et $va(j)$ le vecteur densité de courant de particules. On se place dans le cas d'une diffusion unidimensionnelle telle que $n = n(x, t)$ et $va(j)(x, t) = j(x, t) ex$. On étudie un élément de volume de section $S$, compris entre $x$ et $x+dd(x)$.

        #question(réponse: [$N(t) = n(x, t) S dd(x)$])[
            Exprimer le nombre $N(t)$ de particules diffusantes présentes dans la tranche, à l'instant $t$, en fonction de $n(x, t)$, $S$ et $dd(x)$.
        ][
            La tranche est assez fine pour considérer la densité particulaire uniforme : $N(t) = n(x, t) S dd(x)$.
        ]
    ],
    tranche,
)

#question(réponse: [$dd(N) = pdv(n, t) S dd(x) dd(t)$])[
    En déduire la variation du nombre de particules diffusantes dans la tranche entre $t$ et $t+dd(t)$.
][
    $ dd(N) = N(t+dd(t)) - N(t) = (n(x, t+dd(t)) - n(x, t)) S dd(x) = pdv(n, t) S dd(x) dd(t) $
]

On souhaite maintenant évaluer les transferts de particules entre la tranche et l'extérieur.

#question(réponse: [ⓐ])[
    En $x$, le transfert de particules algébriquement reçu par la tranche entre $t$ et $t+dd(t)$ s'écrit :
    #choix[$j(x, t) S dd(t)$][$-j(x, t) S dd(t)$][$0$]
][
    Réponse ⓐ. La durée $dd(t)$ est assez courte pour considérer $va(j)$ constant entre $t$ et $t+dd(t)$.
]

#question(réponse: [ⓑ])[
    En $x+dd(x)$, le transfert de particules algébriquement reçu par la tranche entre $t$ et $t+dd(t)$ s'écrit :
    #choix[$j(x+dd(x), t) S dd(t)$][$-j(x+dd(x), t) S dd(t)$][$0$]
][
    Réponse ⓑ. On compte positivement les particules entrant dans le système et négativement celles qui en sortent.
]

#question(réponse: [ⓒ])[
    Au niveau de la paroi latérale, le transfert de particules algébriquement reçu par la tranche entre $t$ et $t+dd(t)$ s'écrit, en notant $ell$ le périmètre de la section :
    #choix[$j(x, t) ell dd(x) dd(t)$][$-j(x, t) ell dd(x) dd(t)$][$0$][$j(x+dd(x), t) ell dd(x) dd(t)$][$-j(x+dd(x), t) ell dd(x) dd(t)$]
][
    Réponse ⓒ. $va(j)$ est orthogonal à $va(dd(S))$ en tout point de la paroi latérale.
]

#question(réponse: [$delta N = -pdv(j, x) S dd(x) dd(t)$])[
    En déduire le transfert de particules total algébriquement reçu par la tranche.
][
    $ delta N = (j(x, t) - j(x+dd(x), t)) S dd(t) = -pdv(j, x) S dd(x) dd(t) $
]

#question(réponse: [$pdv(n, t) = -pdv(j, x)$])[
    Faire un bilan de particules diffusantes dans la tranche entre $t$ et $t+dd(t)$.
][
    Il n'y a pas de source, donc $dd(N) = delta N$, soit $pdv(n, t) S dd(x) dd(t) = -pdv(j, x) S dd(x) dd(t)$. On simplifie : $pdv(n, t) = -pdv(j, x)$.
]

#question(réponse: [$pdv(n, t) = D pdv(n, x, 2)$])[
    En utilisant la loi de Fick, qui affirme que $va(j) = -D grad n$, en déduire l'équation aux dérivées partielles vérifiée par $n(x, t)$.
][
    $j = -D pdv(n, x)$, donc $pdv(n, t) = D pdv(n, x, 2)$.
]
