#import "@local/prepa:0.1.1": *

#show: cours.with(infos: yaml("infos.yml"))

#let grandeurs = (
    "I": (signification: "le courant électrique", unité: unit("A")),
    "Q": (signification: "la charge électrique", unité: unit("C")),
    "t": (signification: "le temps", unité: unit("s")),
    "n": (signification: "la densité particulaire", unité: unit("/m^3")),
    "delta N": (
        signification: "le nombre de particules dans un système mésoscopique autour de $M$",
        unité: "sans unité",
    ),
    "delta V": (signification: "le volume du système mésoscopique autour de $M$", unité: unit("m^3")),
    "rho": (signification: "la densité volumique de charge", unité: unit("C/m^3")),
    "delta Q": (signification: "la charge dans un système mésoscopique autour de $M$", unité: unit("C")),
    "q": (signification: "la charge d'un porteur de charge", unité: unit("C")),
    "va(j_\"élec\")": (signification: "le vecteur densité de courant électrique", unité: unit("A/m^2")),
    "va(dd(S))": (signification: "une surface infinitésimale", unité: unit("m^2")),
    "delta I": (signification: "le courant traversant une surface infinitésimale", unité: unit("A")),
    "n_\"libre\"": (signification: "la densité particulaire de porteurs de charge libres", unité: unit("/m^3")),
    "rho_\"libre\"": (
        signification: "la densité volumique de charge des porteurs de charge libres",
        unité: unit("C/m^3"),
    ),
    "v": (signification: "la vitesse *moyenne* des porteurs de charge libres", unité: unit("m/s")),
    "F": (
        signification: "la force modélisant les interactions entre les électrons et le métal dans le modèle de Drude",
        unité: unit("N"),
    ),
    "m_e": (signification: "la masse d'un électron", unité: unit("kg")),
    "tau": (
        signification: "la durée moyenne entre deux collisions entre un électron et un atome du réseau cristallin",
        unité: unit("s"),
    ),
    "va(E)": (signification: "le champ électrique", unité: unit("V/m")),
    "gamma": (signification: "la conductivité électrique", unité: unit("S/m")),
    "e": (signification: "la charge élémentaire", unité: unit("C")),
    "R": (signification: "la résistance électrique", unité: unit("O")),
    "L": (signification: "la longueur du conducteur", unité: unit("m")),
    "S": (signification: "la section du conducteur", unité: unit("m^2")),
    "p_\"vol\"": (signification: "la densité volumique de puissance dissipée par effet Joule", unité: unit("W/m^3")),
    "va(B)": (signification: "le champ magnétique", unité: unit("T")),
    "va(dd(F))": (signification: "la force de Laplace exercée sur l'élément de conducteur", unité: unit("N")),
    "dd(V)": (signification: "le volume de l'élément de conducteur", unité: unit("m^3")),
    "va(dd(l))": (signification: "l'élément de longueur du fil, orienté dans le sens du courant", unité: unit("m")),
    "va(j_S)": (signification: "le vecteur densité surfacique de courant électrique", unité: unit("A/m")),
    "dd(S)": (signification: "l'aire de l'élément de surface", unité: unit("m^2")),
)

// On appuie sur l'interrupteur : la lampe s'allume aussitôt. Pourtant, dans un fil de cuivre de section #quan[1 mm^2] parcouru par un courant de #quan[1 A], les électrons avancent en moyenne d'environ #quan[0.07 mm/s], quand un escargot fait #quan[1 mm/s]. À cette vitesse, un électron parti de l'interrupteur mettrait près de huit heures pour parcourir les deux mètres qui le séparent de la lampe.

// Comment la lampe peut-elle s'allumer instantanément ?

= Différentes descriptions de la charge électrique
== Description macroscopique (OdG : #unit("cm"))
Certains objets peuvent posséder une charge électrique. La charge électrique se mesure en coulomb (C).

#exemple[
    Les armatures des condensateurs possèdent une charge électrique.
]
Dans un milieu conducteur, un courant électrique peut apparaitre. Le courant électrique se mesure en ampère (A).

Le courant électrique est le débit de charge passant à travers une section.

#encadré(
    titre: "Courant électrique",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("I", "Q", "t")),
)[
    $ I=dv(Q, t) $
]

== Description microscopique (OdG : #quan[1e-10 m])
Au niveau microscopique, la charge est portée par des particules chargées appelées "porteurs de charge".

#exemple[
    Électrons, protons, ions dans une solution, positons, noyaux d'atomes, trous dans les semi-conducteurs.
]
Ces particules peuvent être fixes (comme les noyaux d'atomes dans un cristal) ou libres (comme certains électrons dans les métaux).

Les charges libres sont toujours animées d'un mouvement d'agitation. Le mouvement d'agitation peut être accompagné d'un mouvement global.

#schéma(titre: "Agitation et mouvement global", hauteur: 3cm)

== Description mésoscopique
Une troisième échelle, intermédiaire, est nécessaire pour
- décrire des systèmes pour lesquels la charge et le courant ne sont pas les mêmes partout,
- passer des propriétés microscopiques des matériaux à leurs propriétés macroscopiques.

L'échelle mésoscopique est très petite devant l'échelle macroscopique.

L'échelle mésoscopique est très grande devant l'échelle microscopique. Un système mésoscopique contient un grand nombre de porteurs de charge.

#schéma(titre: "Système mésoscopique", hauteur: 3cm)
Il y a constamment des particules qui rentrent et qui sortent du système mésoscopique. Comme le système est très grand, les fluctuations dues à l'agitation sont négligeables.

L'animation ci-dessous compte les particules contenues dans un carré dont on règle la taille : trop petit, il donne un résultat qui fluctue sans cesse ; trop grand, il moyenne des régions de densités différentes ; entre les deux, il donne la densité particulaire au point où il est centré.

#lien("https://blotg.github.io/cours-psi/transport-1/animations/mesoscopique.html")

Le système mésoscopique permet de définir des grandeurs locales.

#encadré(
    titre: "Densité particulaire",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("n", "delta N", "delta V")),
)[
    $ n=dv(N, V, d: delta) $
]


#encadré(
    titre: "Densité volumique de charge",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("rho", "delta Q", "delta V")),
)[
    $ rho=dv(Q, V, d: delta) $
]

#question-de-début-de-cours(
    "Le vecteur densité surfacique de courant électrique se mesure en",
    (
        "$unit(\"A/m\")$",
        "$unit(\"A/m^2\")$",
        "$unit(\"A\") dot unit(\"m\")$",
        "$unit(\"A\")$",
    ),
)

#encadré(
    titre: "Densité volumique de charge et densité particulaire",
    connaitre: true,
    savoir-faire: true,
    grandeurs: sub-dictionary(grandeurs, ("rho", "n", "q")),
    hypothèses: (
        "Tous les porteurs de charge sont identiques",
    ),
)[
    $ rho=n q $
]

Lorsqu'il y a plusieurs types de porteurs de charge, il faut sommer les contributions de chacun : $rho=sum_"types de porteurs de charge" n_i q_i$.

#application[
    Le fer $isotope("Fe", z: 26)$ a pour masse volumique $mu=#quan[7.9 g/cm^3]$ et une masse molaire $M=#quan[56 g/mol]$. Calculer la densité particulaire de noyaux de fer, la densité particulaire d'électrons et enfin la densité volumique de charge.
]

#flashcard(
    recto: [Relation entre la densité volumique de charge $rho$ et la densité particulaire $n$.],
    verso: [$rho=n q$ ou $rho=sum_"porteurs de charge" n_i q_i$],
)

#question-de-début-de-cours(
    "Lequel n'est PAS un porteur de charge ?",
    (
        "un atome",
        "un positon",
        "un ion",
        "un noyau d'atome",
    ),
)

#question-de-début-de-cours(
    "La relation entre densité de porteurs et charge volumique s'écrit",
    (
        "$rho = n q$",
        "$n = q rho$",
        "$q = n rho$",
        "$q = 1/(n rho)$",
    ),
)

#question-de-colle(
    [Donner des ordres de grandeur de l'échelle microscopique et de l'échelle macroscopique. Définir l'échelle mésoscopique puis la densité volumique de charge, la densité particulaire et le vecteur densité de courant électrique.]
)

= Déplacement global de charge
== Le vecteur densité de courant électrique
Pour rendre compte du déplacement global des porteurs de charge, on définit le vecteur densité de courant électrique.

#encadré(
    titre: "Vecteur densité de courant électrique",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("va(j_\"élec\")", "delta I", "va(dd(S))")),
)[
    $ delta I = va(j_"élec") dot va(dd(S)) $
]
#flashcard(
    recto: [Courant traversant une surface infinitésimale],
    verso: [$delta I = va(j_"élec") dot va(dd(S))$],
)

#encadré(
    titre: "Vecteur densité de courant électrique",
    connaitre: true,
    savoir-faire: true,
    hypothèses: (
        "Tous les porteurs de charge libres sont identiques",
    ),
    grandeurs: sub-dictionary(grandeurs, ("va(j_\"élec\")", "n_\"libre\"", "q", "v", "rho_\"libre\"")),
)[
    $ va(j_"élec") = n_"libre" q va(v) = rho_"libre" va(v) $
]

Lorsqu'il y a plusieurs types de porteurs de charge, il faut sommer les contributions de chacun : $va(j_"élec")= sum_"types de porteurs de charge"n_i q_i va(v)_i= sum_"types de porteurs de charge" rho_i va(v)_i$.

L'animation ci-dessous compte, porteur par porteur, la charge qui traverse une surface $dd(S)$, avec un ou deux types de porteurs, et la compare à $va(j_"élec") dot va(dd(S))$.

#lien("https://blotg.github.io/cours-psi/transport-1/animations/densite-de-courant.html")

#flashcard(
    recto: [Vecteur densité de courant électrique.],
    verso: [$va(j_"élec") = rho_"libre" va(v) = n_"libre" q va(v)$],
)

#question-de-début-de-cours(
    "Le vecteur densité de courant électrique est défini comme",
    (
        "$va(j_\"élec\") = n q va(v)$",
        "$va(j_\"élec\") = n va(v)$",
        "$va(j_\"élec\") = q rho va(v)$",
        "$va(j_\"élec\") = va(v)$",
    ),
)

#question-de-début-de-cours(
    "Le vecteur densité de courant électrique se mesure en",
    (
        "$unit(\"C/s/m^2\")$",
        "$unit(\"A\") dot unit(\"m\")^2$",
        "$unit(\"C/s\")$",
        "$unit(\"A\")$",
    ),
)

== Grandeurs locales et globales
Le vecteur densité de courant électrique (propriété locale) peut être relié au courant électrique (propriété globale).

#encadré(
    titre: "Courant électrique",
    grandeurs: sub-dictionary(grandeurs, ("I", "va(j_\"élec\")")),
)[
    $ I=integral.double_S dd(I, d: delta) = integral.double_S va(j_"élec") dot va(dd(S)) $
]

#application[
    Un fil de cuivre de section #quan[1 mm^2] est parcouru par un courant de #quan[1 A]. Chaque atome de cuivre apporte un électron de conduction, ce qui donne $n_"libre" = #quan[8.5e28 /m^3]$. Calculer la vitesse moyenne des électrons de conduction.

    Pourquoi l'appui sur un interrupteur provoque-t-il l'allumage instantané d'une lampe, alors que la vitesse moyenne des électrons est très faible ?
]

#flashcard(
    recto: [Courant traversant une surface finie],
    verso: [$I = integral.double_S va(j_"élec") dot va(dd(S))$],
)
#question-de-colle(
    [Relier le courant traversant une surface infinitésimale, puis finie, au vecteur densité de courant.],
)

== Conservation de la charge
La charge est une grandeur conservative. La variation de charge est uniquement due à un transfert de charge, c'est-à-dire un courant électrique.

#encadré(
    titre: "Équation locale de conservation de la charge",
    connaitre: true,
    savoir-faire: true,
    hypothèses: (
        "L'équation, démontrée en coordonnées cartésiennes dans un cadre unidimensionnel, est généralisable en trois dimensions.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("rho", "va(j_\"élec\")")),
)[
    $ pdv(rho, t) = -div(va(j_"élec")) $
]

#application[
    On se place en coordonnées cylindriques et on suppose que $va(j_"élec") = j_"élec"(r) er$. Montrer que l'équation locale de conservation de la charge s'écrit : $ pdv(rho,t) = -1/r pdv(r j_"élec", r) $
]

#application[
    On se place en coordonnées sphériques et on suppose que $va(j_"élec") = j_"élec"(r) er$. Montrer que l'équation locale de conservation de la charge s'écrit : $ pdv(rho,t) = -1/r^2 pdv(r^2 j_"élec", r) $
]

L'équation locale de conservation de la charge peut également s'obtenir à partir des équations de Maxwell.

#application[
    Démontrer l'équation locale de conservation de la charge en utilisant les équations de Maxwell-Gauss et de Maxwell-Ampère.
]

#flashcard(
    recto: [Équation locale de conservation de la charge.],
    verso: [$ pdv(rho,t) = -div(va(j_"élec")) $],
)

#question-de-début-de-cours(
    "La charge est une grandeur conservative",
    (
        "toujours.",
        "jamais.",
        "en régime stationnaire uniquement.",
        "en régime variable uniquement.",
    ),
)

#question-de-début-de-cours(
    "L'équation locale de conservation de la charge s'écrit",
    (
        "$pdv(rho, t) = - div va(j_\"élec\")$",
        "$pdv(rho, t) = div va(j_\"élec\")$",
        "$pdv(va(j_\"élec\"), t) = - div rho$",
        "$pdv(va(j_\"élec\"), t) = div rho$",
    ),
)
#question-de-colle(
    [Établir l'équation locale de conservation de la charge grâce à un bilan à 1D en coordonnées cartésiennes et généraliser à 3D. Retrouver cette équation à partir des équations de Maxwell.],
)

== Équation de conservation de la charge en régime stationnaire
En régime stationnaire, l'équation de conservation de la charge s'écrit $div va(j_"élec")=0$, le vecteur densité de courant électrique est donc à flux conservatif en régime stationnaire.

#application[
    Démontrer que le vecteur densité de courant électrique est à flux conservatif en régime stationnaire.
]
#flashcard(
    recto: [Que peut-on dire de $va(j_"élec")$ en régime stationnaire ?],
    verso: [Il est à flux conservatif : $div va(j_"élec")=0$],
)

#question-de-début-de-cours(
    "Le vecteur densité de courant électrique est à flux conservatif",
    (
        "en régime stationnaire uniquement.",
        "toujours.",
        "jamais.",
        "en régime variable uniquement.",
    ),
)
#question-de-colle(
    [Montrer que $va(j_"élec")$ est à flux conservatif en régime stationnaire.],
)

#application[
    Démontrer la loi des nœuds en régime stationnaire.
]

== Forces de Laplace
Un porteur de charge $q$ de vitesse $va(v)$ plongé dans un champ électromagnétique subit la force de Lorentz $q va(E) + q va(v) and va(B)$. Sommée sur tous les porteurs de charge d'un conducteur parcouru par un courant, sa partie magnétique $q va(v) and va(B)$ donne la force de Laplace. Son expression dépend de la description du courant.

Les porteurs de charge ne peuvent pas quitter le conducteur : la force qu'ils subissent est transmise au réseau cristallin, par les chocs et par le champ électrique qui apparait sur les bords du conducteur (effet Hall). C'est donc le conducteur tout entier qui subit la force de Laplace.

=== Description volumique
#encadré(
    titre: "Force de Laplace volumique",
    connaitre: true,
    savoir-faire: true,
    grandeurs: sub-dictionary(grandeurs, ("va(dd(F))", "va(j_\"élec\")", "dd(V)", "va(B)")),
)[
    $ va(dd(F)) = (va(j_"élec") dd(V)) and va(B) $
]

La relation reste vraie lorsqu'il y a plusieurs types de porteurs de charge : leurs contributions s'ajoutent, comme dans $va(j_"élec")$.

#flashcard(
    recto: [Force de Laplace volumique],
    verso: [$ va(dd(F)) = (va(j_"élec") dd(V)) and va(B) $],
)

=== Description linéique
Lorsque la section d'un fil est petite devant l'échelle de description, le fil est décrit par une courbe et le courant par son intensité $I$.

#encadré(
    titre: "Force de Laplace sur un élément de fil",
    connaitre: true,
    savoir-faire: true,
    hypothèses: (
        "La section du fil est petite devant l'échelle de description.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("va(dd(F))", "I", "va(dd(l))", "va(B)")),
)[
    $ va(dd(F)) = I va(dd(l)) and va(B) $
]

#flashcard(
    recto: [Force de Laplace exercée sur un élément de fil],
    verso: [$ va(dd(F)) = I va(dd(l)) and va(B) $],
)

=== Description surfacique
Lorsque le courant circule dans une couche d'épaisseur négligeable devant l'échelle de description (plaque mince, surface d'un conducteur), on le décrit par le vecteur densité surfacique de courant $va(j_S)$ : le courant qui traverse un segment de longueur $dd(l)$ tracé sur la surface, orthogonal au courant, vaut $j_S dd(l)$. $va(j_S)$ se mesure en #unit("A/m").

#encadré(
    titre: "Force de Laplace surfacique",
    connaitre: true,
    savoir-faire: true,
    hypothèses: (
        "Le champ magnétique est créé par des sources extérieures à la nappe de courant.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("va(dd(F))", "va(j_S)", "dd(S)", "va(B)")),
)[
    $ va(dd(F)) = (va(j_S) dd(S)) and va(B) $
]

#flashcard(
    recto: [Force de Laplace exercée sur un élément de surface parcouru par un courant surfacique],
    verso: [$ va(dd(F)) = (va(j_S) dd(S)) and va(B) $],
)

#question-de-colle(
    [Citer l'expression de la partie magnétique de la force de Lorentz. En déduire la force de Laplace volumique, puis la force de Laplace exercée sur un élément de fil.],
)

= Courant dans un métal : le modèle de Drude
== Description microscopique d'un métal
Les matériaux conducteurs d'électricité sont nombreux.
#exemple[
    Les solutions ioniques, les plasmas, les semi-conducteurs, les métaux (cuivre, or, acier, bronze, ...) sont des milieux conducteurs.
]
On s'intéressera dans la suite uniquement aux corps simples#footnote[Un corps simple est une substance chimique constituée d'un seul type d'atome.] cristallins, métaux et semi-conducteurs. Les résultats pourront être généralisés à tout métal mais *pas* à tout conducteur, semi-conducteur ou solution ionique.

Un métal est un cristal métallique dans lequel certains électrons de valence sont libres de se déplacer. Les électrons libres de se déplacer sont appelés électrons de conduction et forment la "mer d'électrons" qui transporte la charge macroscopiquement.

Le modèle de Drude est un modèle classique du déplacement des électrons dans un cristal. Dans le modèle de Drude, les électrons de conduction ont des mouvements désordonnés dans le réseau cristallin du fait des collisions avec les atomes du réseau. La vitesse de l'électron est aléatoire après la collision et toutes les directions sont équiprobables.

En l'absence de champ électrique, la vitesse moyenne des électrons est nulle. En présence d'un champ électrique, les électrons se déplacent globalement dans le sens opposé au champ électrique.

#schéma(titre: "Mouvement désordonné des électrons de conduction à l'échelle microscopique", hauteur: 3cm)

== Conducteur soumis à un champ électrique
Les interactions entre électrons et atomes du réseau cristallin sont modélisées par une force de frottement fluide.

#encadré(
    titre: "Force modélisant les interactions entre les électrons et le métal dans le modèle de Drude",
    connaitre: true,
    hypothèses: (
        "Le conducteur est un métal ou un semi-conducteur cristallin.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("F", "m_e", "tau", "v")),
)[
    $ va(F)= -m_e/tau va(v) $
]
#application[
    On s'intéresse à un électron d'un métal dans un champ électrique. Démontrer que la vitesse moyenne d'un électron soumis uniquement à la force de Lorentz et subissant des chocs avec le réseau cristallin est la même que celle d'un électron soumis à la force de Lorentz et à la force de frottement fluide ci-dessus.
]

#application[
    Déterminer la vitesse limite atteinte par un électron dans un métal plongé dans un champ électrique.
]

La durée du régime transitoire est très courte. On considère que les électrons se déplacent toujours à leur vitesse limite.

L'animation ci-dessous simule les chocs d'un grand nombre d'électrons : la moyenne de leurs vitesses tend vers la même vitesse limite que celle d'un électron soumis à la force de frottement fluide.

#lien("https://blotg.github.io/cours-psi/transport-1/animations/drude.html")

#flashcard(
    recto: [Force modélisant les interactions entre les électrons et le métal dans le modèle de Drude],
    verso: [$ va(F)=-m_e/tau va(v) $],
)

#question-de-début-de-cours(
    "Dans le modèle de Drude",
    (
        "les électrons subissent des chocs avec le réseau cristallin.",
        "les électrons ont un mouvement d'agitation, mais pas de mouvement global.",
        "les électrons n'interagissent pas avec le réseau cristallin.",
        "les électrons se déplacent en ligne droite.",
    ),
)

#question-de-début-de-cours(
    "Les interactions entre le réseau cristallin et les électrons peuvent être modélisées par une force",
    (
        "$- m_e/tau va(v)$",
        "$m_e/tau va(v)^2$",
        "$tau/m_e va(v)$",
        "$tau/m_e va(v)^2$",
    ),
)

#encadré(
    titre: "Loi d'Ohm locale",
    connaitre: true,
    savoir-faire: true,
    hypothèses: (
        "Le conducteur est un métal ou un semi-conducteur cristallin.",
        "La durée moyenne entre deux chocs est négligeable devant la durée caractéristique de variation du champ électrique.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("va(j_\"élec\")", "va(E)", "gamma", "n_\"libre\"", "e", "m_e", "tau")),
)[
    $ va(j_"élec")=gamma va(E) $
    avec $gamma=(n_"libre" e^2)/m_e tau$
]

La résistivité est l'inverse de la conductivité. La résistivité se mesure en #unit("O m").

#exemple[La conductivité du cuivre pur est de #quan[6e7 S/m].]

#application[
    Chaque atome de cuivre apporte un électron de conduction. On donne $e=#quan[1.6e-19 C]$, $m_e=#quan[9.1e-31 kg]$, $mu_#ce("Cu")=#quan[8.96 g/cm^3]$, $M_#ce("Cu")=#quan[63.5 g/mol]$.

    Calculer la durée moyenne entre deux chocs pour le cuivre pur. Justifier de l'hypothèse selon laquelle le régime permanent est très rapidement atteint.
]

#question-de-colle(
    [Établir la loi d'Ohm locale dans le cadre du modèle de Drude.],
)
#flashcard(
    recto: [Loi d'Ohm locale],
    verso: [$va(j_"élec")= gamma va(E)$],
)

#question-de-début-de-cours(
    "La loi d'Ohm locale s'écrit",
    (
        "$va(j_\"élec\") = gamma va(E)$",
        "$va(E) = gamma va(j_\"élec\")$",
        "$U = gamma I$",
    ),
)
#flashcard(
    recto: [Ordre de grandeur de la conductivité électrique du cuivre.],
    verso: [$#quan[6e7 S/m]$],
)

== Lien avec la loi d'Ohm intégrale
La loi d'Ohm est une conséquence de la loi d'Ohm locale.

#encadré(
    titre: "Résistance d'un barreau cylindrique",
    connaitre: true,
    savoir-faire: true,
    grandeurs: sub-dictionary(grandeurs, ("R", "L", "gamma", "S")),
    hypothèses: (
        "Le conducteur est un métal ou un semi-conducteur cristallin.",
        "La durée moyenne entre deux chocs est négligeable devant la durée caractéristique de variation du champ électrique.",
        "Le conducteur est cylindrique.",
        "Le champ électrique est uniforme le long du conducteur.",
    ),
)[
    $ R = L/(gamma S) $
]

#application[
    Calculer la résistance d'un conducteur en cuivre utilisé en TP (#quan[1 m] de long et #quan[1 mm] de diamètre).
]


#question-de-colle([Établir la résistance d'un barreau cylindrique à partir de la loi d'Ohm locale.])

#flashcard(
    recto: [Résistance électrique d'un barreau cylindrique],
    verso: [$R=L/(gamma S)$],
)

#question-de-début-de-cours(
    "La résistance d'un barreau cylindrique s'écrit",
    (
        "$L/(gamma S)$",
        "$S/(gamma L)$",
        "$gamma/(L S)$",
        "$(gamma S)/L$",
    ),
)

== Aspect énergétique
La puissance reçue par l'électron de la part du champ électrique est dissipée sous forme de chaleur à chaque choc avec le réseau cristallin. C'est la source de l'effet Joule.

#encadré(
    titre: "Densité volumique de puissance dissipée par effet Joule",
    connaitre: true,
    savoir-faire: true,
    grandeurs: sub-dictionary(grandeurs, ("p_\"vol\"", "va(j_\"élec\")", "va(E)"))
)[
    $ p_"vol"= va(j_"élec") dot va(E) $
]

#question-de-colle(
    [Établir l'expression de la densité volumique de puissance cédée aux porteurs de charge par le champ électrique.]
)
#flashcard(
    recto: [Densité volumique de puissance cédée aux porteurs de charge par le champ électrique],
    verso: [$ p_"vol"= va(j_"élec") dot va(E) $]
)

#question-de-début-de-cours(
    "La densité volumique de puissance dissipée par effet Joule est",
    (
        "$p_\"vol\" = va(j_\"élec\") dot va(E)$",
        "$p_\"vol\" = va(j_\"élec\") and va(E)$",
        "$p_\"vol\" = va(E) and va(j_\"élec\")$",
        "$p_\"vol\" = U I$",
    ),
)

#application[
    Retrouver l'expression de la puissance dissipée par effet Joule dans un barreau cylindrique de section $S$ et de longueur $L$ à partir de la formule ci-avant.
]

== Discussion de la validité du modèle
#application[
    La vitesse typique des électrons dans un métal est de #quan[1e6 m/s]. Calculer le libre parcours moyen d'un électron. Le comparer à la distance interatomique dans un cristal.
]

Il semble peu probable qu'un électron puisse voyager aussi longtemps dans le cristal sans subir de choc.

Le modèle de Drude explique bien la conduction électrique dans les métaux dans les conditions usuelles. Toutefois, le modèle de Drude possède des limites.

Un modèle plus précis devrait prendre en compte l'interaction entre l'électron et le réseau cristallin de façon quantique.
