#import "@local/prepa:0.1.1": *

#show: TP.with(
    titre: "Machine à courant continu",
    // taille: 10.5pt,
    // compact: true,
)

#matériel(
    groupe: (
        [Alimentation stabilisée],
        [Deux machines à courant continu couplées (pour la moitié des binômes)],
        [Petit moteur à courant continu (pour la moitié des binômes)],
        [Rhéostat (pour la moitié des binômes)],
        [2 multimètres numériques],
        [Stroboscope (pour la moitié des binômes)],
    ),
)

#préparatoire()[
    Lire l'énoncé du TP et effectuer l'@application-mesure-couple et l'@application-stroboscope.
]

#compte-rendu()

= Introduction

L'objectif de ce TP est de vérifier expérimentalement les deux relations qui lient les grandeurs électriques et mécaniques d'une machine à courant continu :
$ Gamma_"ém" = Phi_0 I_r #h(3em) E_"cém" = Phi_0 Omega $
où $Gamma_"ém"$ est le couple électromagnétique, $I_r$ le courant dans l'induit (rotor), $E_"cém"$ la force contre-électromotrice, $Omega$ la vitesse angulaire du rotor et $Phi_0$ la constante de couplage de la machine.

Les deux parties de ce TP ont pour but de vérifier chacune une de ces relations et sont indépendantes. Elles seront traitées dans un ordre quelconque, selon le matériel disponible.

= Relation couple-courant

On cherche à établir la relation $Gamma_"ém" = Phi_0 I_1$ pour une machine à courant continu $M_1$, de constante de couplage $Phi_0$ inconnue. Pour mesurer le couple qu'elle exerce, on l'accouple (même arbre) à une seconde machine $M_2$, étalonnée, dont la constante de couplage vaut $Phi_0 ' = #quan[0.11+-0.01 Wb]$.

La machine $M_1$, alimentée par l'alimentation stabilisée, fonctionne en moteur et est traversée par le courant $I_1$. La machine $M_2$, entrainée par $M_1$, fonctionne en génératrice et débite un courant $I_2$ dans le rhéostat.

#application(titre: "Mesure du couple")[
    Faire un schéma du montage faisant apparaitre les deux machines, l'alimentation, le rhéostat et les deux ampèremètres.

    On néglige les frottements. En régime stationnaire, exprimer le couple électromagnétique exercé par $M_1$ en fonction de $Phi_0 '$ et $I_2$.

    Comment évolue le couple exercé par $M_1$ lorsqu'on diminue la résistance du rhéostat ?
]<application-mesure-couple>

#manipulation(titre: "Relation couple-courant")[
    Réaliser le montage.

    En faisant varier la résistance du rhéostat, mesurer $I_1$ et $I_2$ pour 10 points de fonctionnement.
]

#application(titre: "Constante de couplage")[
    Tracer la courbe de du couple exercé par le moteur $M_1$ en fonction du courant $I_1$ le parcourant, en faisant figurer les incertitudes. Réaliser une régression affine et en déduire la constante de couplage $Phi_0$ ainsi que son incertitude, déterminée par la méthode de Monte-Carlo.

    Que représente l'ordonnée à l'origine de la régression ?
]<application-constante-couple>

#évaluation(
    appel-prof: true,
    barème: (
        ([des incertitudes apparaissent sur la courbe], 2),
        ([les incertitudes sont correctement calculées], 2),
        ([une régression est calculée et tracée], 2),
        ([la méthode de Monte-Carlo est correctement implémentée], 2),
        ([le programme affiche « constante de couplage : … ± … » et son unité], 2),
    ),
)[
    Le binôme présente son code Python et la courbe obtenue.
]

= Relation tension-vitesse angulaire

On étudie maintenant un petit moteur à courant continu, alimenté par l'alimentation stabilisée et fonctionnant à vide (son arbre n'entraine aucune charge). On cherche à vérifier la relation $E_"cém" = Phi_0 Omega$ et à mesurer sa constante de couplage $Phi_0$. La vitesse angulaire est mesurée au stroboscope. Aucun couple résistant n'est appliqué sur l'arbre du moteur.

Un stroboscope émet des éclairs brefs à une fréquence $f_s$ réglable, affichée en flashs par minute selon le modèle. On place un disque de papier sur l'arbre du moteur et on y trace un repère afin d'observer sa rotation.

#application(titre: "Mesure de la vitesse angulaire")[
    Pour quelle#underline[s] fréquences $f_s$ du stroboscope le disque solidaire de l'arbre du moteur semble-t-il immobile ? On donnera la réponse en fonction de la vitesse angulaire $Omega$ du moteur.

    En déduire un protocole permettant de mesurer $Omega$ sans ambigüité.
]<application-stroboscope>

#manipulation(titre: "Relation tension-vitesse angulaire")[
    Mesurer la vitesse angulaire du moteur pour 5 tensions d'alimentation comprises entre #quan[0 V] et #quan[5 V]. La tension $U$ sera mesurée avec un voltmètre et la vitesse angulaire grâce au stroboscope.
]

#application(titre: "Constante de couplage")[
    Tracer la vitesse angulaire en fonction de la tension, en faisant figurer les incertitudes. Réaliser une régression linéaire et en déduire la constante de couplage $Phi_0$. La méthode de Monte-Carlo sera utilisée pour calculer l'incertitude sur $Phi_0$.
]<application-constante-vitesse>

#évaluation(
    appel-prof: true,
    barème: (
        ([des incertitudes apparaissent sur la courbe], 2),
        ([les incertitudes sont correctement calculées], 2),
        ([une régression est calculée et tracée], 2),
        ([la méthode de Monte-Carlo est correctement implémentée], 2),
        ([le programme affiche « constante de couplage : … ± … » et son unité], 2),
    ),
)[
    Le binôme présente son code Python et la courbe obtenue.
]

