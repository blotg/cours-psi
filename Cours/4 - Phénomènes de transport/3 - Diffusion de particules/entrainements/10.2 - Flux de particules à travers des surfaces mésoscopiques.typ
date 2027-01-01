#import "@local/prepa:0.1.1": *
#import "schémas.typ": tranche

#show: entrainement.with(
    numéro: "10.2",
    titre: "Flux de particules à travers des surfaces mésoscopiques",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On note $n("M", t)$ le nombre de particules par unité de volume en M à l'instant $t$ et $va(j)("M", t)$ le vecteur densité de courant de particules en M à l'instant $t$.

        On se place dans le cas d'une diffusion unidimensionnelle le long de l'axe cartésien $(O x)$, pour laquelle on a $n = n(x, t)$. La loi de Fick s'écrit donc :
        $ va(j)(x, t) = -D grad n = -D pdv(n, x) ex = j(x, t) ex $
        On souhaite évaluer les transferts de particules entre la tranche de section $S$ comprise entre $x$ et $x+dd(x)$ et l'extérieur.
    ],
    tranche,
)

#question(réponse: [ⓐ])[
    Exprimer le transfert de particules algébriquement reçu par la tranche en $x$ entre $t$ et $t+dd(t)$.
    #choix[$j(x, t) S dd(t)$][$-j(x, t) S dd(t)$][$0$]
][
    Réponse ⓐ. La durée $dd(t)$ est assez courte pour considérer $va(j)$ constant entre $t$ et $t+dd(t)$. Des particules qui vont dans le sens de $ex$ entrent dans la tranche en $x$ : elles sont comptées positivement.
]

#question(réponse: [ⓑ])[
    Exprimer le transfert de particules algébriquement reçu par la tranche en $x+dd(x)$ entre $t$ et $t+dd(t)$.
    #choix[$j(x+dd(x), t) S dd(t)$][$-j(x+dd(x), t) S dd(t)$][$0$]
][
    Réponse ⓑ. On compte positivement les particules entrant dans le système et négativement celles qui en sortent.
]

#question(réponse: [ⓒ])[
    Exprimer le transfert de particules algébriquement reçu par la tranche au niveau de la paroi latérale entre $t$ et $t+dd(t)$. On notera $ell$ le périmètre de la section.
    #choix[$j(x) ell dd(x) dd(t)$][$-j(x) ell dd(x) dd(t)$][$0$][$j(x+dd(x)) ell dd(x) dd(t)$][$-j(x+dd(x)) ell dd(x) dd(t)$]
][
    Réponse ⓒ. La diffusion a lieu suivant l'axe $(O x)$ : en tout point de la paroi latérale, $va(j)$ est orthogonal à $va(dd(S))$, donc aucune particule ne la traverse.
]

#question(réponse: [$delta N = -pdv(j, x) S dd(x) dd(t)$])[
    En déduire le transfert de particules total algébriquement reçu par la tranche.
][
    $ delta N = (j(x, t) - j(x+dd(x), t)) S dd(t) = -pdv(j, x) S dd(x) dd(t) $
]
