#import "@local/prepa:0.1.1": *
#import "schémas.typ": tranche

#show: entrainement.with(
    numéro: "10.14",
    titre: "Diffusion en présence de source",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On note $n$ le nombre de particules par unité de volume et $va(j)$ le vecteur densité de courant de particules. On se place dans le cas d'une diffusion unidimensionnelle telle que $n = n(x, t)$ et $va(j)(x, t) = j(x, t) ex$. On étudie un élément de volume de section $S$ compris entre $x$ et $x+dd(x)$.

        Dans le cas étudié, outre le phénomène de diffusion, un phénomène physique supplémentaire crée (algébriquement) $sigma(x, t)$ particules par unité de volume et par unité de temps.

        #question(réponse: [$dd(N) = pdv(n, t) S dd(x) dd(t)$])[
            Exprimer la variation du nombre de particules diffusantes dans la tranche entre $t$ et $t+dd(t)$ en fonction de $n$.
        ][
            $dd(N) = (n(x, t+dd(t)) - n(x, t)) S dd(x) = pdv(n, t) S dd(x) dd(t)$
        ]
    ],
    tranche,
)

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
    #choix[$j(x) ell dd(x) dd(t)$][$-j(x) ell dd(x) dd(t)$][$0$][$j(x+dd(x)) ell dd(x) dd(t)$][$-j(x+dd(x)) ell dd(x) dd(t)$]
][
    Réponse ⓒ. $va(j)$ est orthogonal à $va(dd(S))$ en tout point de la paroi latérale.
]

#question(réponse: [$delta N = -pdv(j, x) S dd(x) dd(t) + sigma(x, t) S dd(x) dd(t)$])[
    En prenant en compte le phénomène de diffusion et la création de particules au sein de la tranche, en déduire le nombre total de particules algébriquement reçues par la tranche.
][
    La tranche a pour volume $S dd(x)$, donc
    $ delta N = -pdv(j, x) S dd(x) dd(t) + sigma(x, t) S dd(x) dd(t) $
]

#question(réponse: [$pdv(n, t) = -pdv(j, x) + sigma$])[
    Faire un bilan de particules diffusantes dans la tranche entre $t$ et $t+dd(t)$.
][
    $dd(N) = delta N$, donc $pdv(n, t) S dd(x) dd(t) = -pdv(j, x) S dd(x) dd(t) + sigma S dd(x) dd(t)$. On simplifie : $pdv(n, t) = -pdv(j, x) + sigma$.
]

#question(réponse: [$pdv(n, t) = D pdv(n, x, 2) + sigma$])[
    En utilisant la loi de Fick, en déduire l'équation aux dérivées partielles vérifiée par $n(x, t)$.
][
    $j = -D pdv(n, x)$, donc $pdv(n, t) = D pdv(n, x, 2) + sigma$.
]
