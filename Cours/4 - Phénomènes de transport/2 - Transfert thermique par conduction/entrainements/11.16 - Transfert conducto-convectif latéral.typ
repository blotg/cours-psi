#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "11.16",
    titre: "Transfert conducto-convectif latéral",
    durée: 1,
)

// Cahier : dérivée droite dT/dx, alors que T dépend de x et de t.
On se place dans le cas d'une diffusion unidimensionnelle telle que les isothermes sont des plans $x = "cste"$. On a alors #box($va(j_Q) = -lambda pdv(T, x) ex$). On étudie un élément de volume du conducteur thermique de section $S$, et compris entre $x$ et $x+dd(x)$.

La paroi latérale du volume de section $S$ est en contact avec un thermostat à la température $T_"ext"$. Le flux thermique surfacique au niveau de la surface latérale vérifie la loi de Newton, _i.e._ est proportionnel à $T(x, t) - T_"ext"$ (facteur de proportionnalité noté $h$). On note $p$ le périmètre de la tranche de section $S$.

#question(réponse: [$dd(U) = mu c pdv(T, t) S dd(x) dd(t)$])[
    Donner l'expression de $dd(U)$ en fonction de la variation de température.
][
    Comme dans l'entrainement précédent, $dd(U) = mu c pdv(T, t) S dd(x) dd(t)$.
]

#question(réponse: [$lambda pdv(T, x, 2) S dd(x) dd(t)$])[
    Exprimer le transfert thermique algébriquement reçu par la tranche dû aux transferts conductifs.
][
    Comme dans l'entrainement précédent, il vaut $lambda pdv(T, x, 2) S dd(x) dd(t)$.
]

// Cahier : les propositions b et d étaient identiques ; il manquait le signe
// moins de la d.
#question(réponse: [ⓒ])[
    Quelle est l'expression de l'énergie algébriquement reçue au niveau de la paroi latérale dans la tranche entre $t$ et $t+dd(t)$ ?
    #choix(colonnes: 3)[$h (T(x, t) - T_"ext") p dd(x) dd(t)$][$h (T(x, t) - T_"ext") S dd(x) dd(t)$][$-h (T(x, t) - T_"ext") p dd(x) dd(t)$][$-h (T(x, t) - T_"ext") S dd(x) dd(t)$][$0$][$-h (T(x, t) - T_"ext") p$]
][
    Réponse ⓒ. La surface latérale de la tranche vaut $p dd(x)$. Si $T > T_"ext"$, la tranche cède de la chaleur au thermostat : l'énergie reçue est négative.
]

#question(réponse: [$mu c pdv(T, t) = lambda pdv(T, x, 2) - (h p)/S (T(x, t) - T_"ext")$])[
    En déduire l'équation aux dérivées partielles vérifiée par $T$.
][
    La variation d'énergie interne est due aux transferts conductifs suivant $(O x)$ et conducto-convectifs à travers la paroi latérale :
    $ mu c pdv(T, t) S dd(x) dd(t) = lambda pdv(T, x, 2) S dd(x) dd(t) - h (T(x, t) - T_"ext") p dd(x) dd(t) $
    On divise par $S dd(x) dd(t)$ :
    $ mu c pdv(T, t) = lambda pdv(T, x, 2) - (h p)/S (T(x, t) - T_"ext") $
]
