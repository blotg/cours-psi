#import "@local/prepa:0.1.1": *

#show: cours.with(infos: yaml("infos.yml"))

#let grandeurs = (
    "va(j_N)": (signification: "le vecteur densité de courant de particules", unité: unit("/m^2/s")),
    "delta^2 N": (signification: "le nombre de particules traversant $dd(S)$ pendant $dd(t)$", unité: "sans unité"),
    "dd(S)": (signification: "la surface élémentaire", unité: unit("m^2")),
    "Phi": (signification: "le débit de particules", unité: unit("/s")),
    "n": (signification: "la densité particulaire", unité: unit("/m^3")),
    "D": (signification: "le coefficient de diffusion", unité: unit("m^2/s")),
    "a": (signification: "le nombre de particules créées par unité de temps et de volume", unité: unit("/m^3/s")),
    "va(v)": (signification: "la vitesse moyenne des particules", unité: unit("m/s")),
)

= Transfert de masse
== Particules
Une particule est un petit élément d'un système. Toutes les particules ont une masse, sauf quelques-unes, comme les photons.

#exemple[
    Neutron, électron, atome, molécule, ion, grain de pollen, grain de sable
]

Dans ce chapitre, on s'intéresse aux particules neutres. Les particules chargées sont traitées dans le chapitre « Transport de charge ».

#application[
    Dans l'exemple ci-dessus, quelles particules sont neutres ?
]

== Transfert de masse
Transférer de la masse implique transporter des particules massives#footnote[Une particule massive est une particule qui a une masse non nulle. Un photon, par exemple, n'est pas une particule massive.].

Deux phénomènes contribuent à transférer de la masse :

/ Transfert par convection:
    Le transfert par convection a lieu lorsqu'un mouvement macroscopique existe dans un fluide. Les particules présentes dans le fluide sont transportées avec lui.

    #exemple[
        Plancton transporté par les courants marins, particules fines transportées par les courants atmosphériques.]

/ Transfert par diffusion:
    Même en l'absence de mouvement macroscopique, les particules ont un mouvement d'agitation. L'agitation des particules fait migrer les particules des zones de plus forte concentration vers les zones de plus faible concentration.

    L'animation ci-dessous simule cette agitation : chaque particule se déplace au hasard, et pourtant plus de particules traversent une surface dans un sens que dans l'autre.

    #lien("https://blotg.github.io/cours-psi/transport-3/animations/loi-de-fick.html")

    #exemple[
        Encre dans de l'eau au repos, colorant dans un gel, dioxygène à travers la paroi des alvéoles pulmonaires.
    ]

= Vecteur densité de courant de particules $va(j_N)$ et densité particulaire
== Définition
La norme du vecteur densité de courant de particules $va(j_N)$ est le nombre de particules transportées par unité d'aire et de temps à travers une surface perpendiculaire à leur déplacement.

Le sens et la direction du vecteur densité de courant de particules $va(j_N)$ sont le sens et la direction de transport des particules.

#encadré(
    titre: "Nombre de particules traversant une surface élémentaire",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("va(j_N)", "delta^2 N", "dd(S)")),
)[
    $ delta^2 N = va(j_N) dot va(dd(S)) dd(t) $
]

#flashcard(
    recto: [Nombre de particules traversant une surface élémentaire.],
    verso: [$delta^2 N = va(j_N) dot va(dd(S)) dd(t)$],
)

#question-de-début-de-cours(
    "Le vecteur densité de courant de particules $va(j_N)$ se mesure en",
    (
        "$unit(\"/m^2/s\")$",
        "$unit(\"/m^3/s\")$",
        "$unit(\"/m^3\")$",
        "$unit(\"/s\")$",
    ),
)

== Débit de particules

Le débit de particules $Phi$ à travers une surface est le nombre de particules qui la traversent par unité de temps. C'est le flux du vecteur densité de courant de particules $va(j_N)$ à travers cette surface orientée.

#encadré(
    titre: "Débit de particules",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("Phi", "va(j_N)")),
)[
    $ Phi = integral.double_S va(j_N) dot va(dd(S)) $
]

#flashcard(
    recto: [Débit de particules à travers une surface.],
    verso: [$Phi = integral.double_S va(j_N) dot va(dd(S))$],
)

#question-de-début-de-cours(
    "Le débit de particules à travers une surface est",
    (
        "le flux de $va(j_N)$ à travers cette surface.",
        "la divergence de $va(j_N)$.",
        "la norme de $va(j_N)$.",
        "le gradient de la densité particulaire.",
    ),
)

== Densité particulaire
La densité particulaire (ou densité de particules) est le nombre de particules par unité de volume. La densité particulaire se mesure en #unit("/m^3").

La densité particulaire est une grandeur intensive.

La densité particulaire relie le vecteur densité de courant de particules à la vitesse moyenne des particules.

#encadré(
    titre: "Lien avec la vitesse moyenne",
    savoir-faire: true,
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("va(j_N)", "n", "va(v)")),
)[
    $ va(j_N) = n va(v) $
]

#flashcard(
    recto: [Lien entre le vecteur densité de courant de particules et la vitesse moyenne des particules.],
    verso: [$va(j_N) = n va(v)$],
)

== Loi de Fick
La loi de Fick relie la densité particulaire au vecteur densité de courant de particules diffusées.

#encadré(
    titre: "Loi de Fick",
    hypothèses: (
        "Le transport de particules se fait par diffusion.",
    ),
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("va(j_N)", "D", "n")),
)[
    $ va(j_N) = -D grad n $
]

#question-de-colle(
    [Présenter les deux modes de transfert de particules en donnant des exemples. Énoncer la loi de Fick en précisant les unités de chacun des termes. Interpréter physiquement le signe "moins" présent dans la loi.]
)

#flashcard(
    recto: [Loi de Fick.],
    verso: [$ va(j_N) = -D grad n $],
)

Le signe "$-$" dans la loi de Fick correspond à un sens de diffusion des zones où la densité particulaire est la plus grande vers les zones où elle est la plus petite.

#question-de-début-de-cours(
    "La loi de Fick s'écrit",
    (
        "$va(j_N) = -D grad n$",
        "$va(j_N) = D grad n$",
        "$va(j_N) = -D Delta n$",
        "$n = -D div va(j_N)$",
    ),
)

#question-de-début-de-cours(
    "Le coefficient de diffusion $D$ se mesure en",
    (
        "$unit(\"m^2/s\")$",
        "$unit(\"m/s\")$",
        "$unit(\"/m^2/s\")$",
        "$unit(\"m^2\")$",
    ),
)

= Équation de diffusion
== Bilan de particules
On peut faire le bilan du nombre de particules dans un système : la variation du nombre de particules dans un système est égale au nombre de particules rentrant dans le système plus le nombre de particules créées#footnote[Souvent, les particules ne sont pas créées de rien mais sont le résultat de réactions chimiques ou nucléaires.] dans le système#footnote[On compte négativement les particules qui sortent du système ou qui y sont détruites.].

#exemple[
    Dans un hôpital, en une journée, 253 personnes sont rentrées, 243 sont sorties, 5 sont nées et 2 sont décédées. Le nombre de personnes dans l’hôpital a varié de $253-243+5-2=#(253 - 243 + 5 - 2)$.
]

Faire le bilan de particules sur un système infinitésimal permet de démontrer l'équation locale de conservation du nombre de particules.


#encadré(
    titre: "Équation locale de conservation du nombre de particules",
    connaitre: true,
    savoir-faire: true,
    grandeurs: sub-dictionary(grandeurs, ("n", "va(j_N)", "a")),
)[
    $ pdv(n, t) = - div va(j_N) + a $
]

#flashcard(
    recto: [Équation locale de conservation du nombre de particules.],
    verso: [$pdv(n,t) = - div va(j_N) + a$],
)

#question-de-début-de-cours(
    "Dans l'équation locale de conservation du nombre de particules, le terme source $a$ est négatif lorsque",
    (
        "des particules sont consommées.",
        "des particules sont créées.",
        "la densité particulaire est uniforme.",
        "le régime est stationnaire.",
    ),
)

== Équation de diffusion
Si on remplace le vecteur densité de courant de particules $va(j_N)$ grâce à la loi de Fick dans l'équation locale de conservation du nombre de particules, on obtient l'équation de diffusion.

#encadré(
    titre: "Équation de diffusion",
    hypothèses: (
        [Les particules sont transportées par diffusion.],
        [Le coefficient de diffusion $D$ est uniforme.],
    ),
    connaitre: true,
    savoir-faire: true,
    grandeurs: sub-dictionary(grandeurs, ("n", "D", "a")),
)[
    $ pdv(n, t) - D Delta n = a $
]

#flashcard(
    recto: [Équation de diffusion de particules.],
    verso: [$pdv(n,t) - D Delta n=a$],
)

#question-de-début-de-cours(
    "L'équation de diffusion de particules sans terme source s'écrit",
    (
        "$pdv(n, t) - D Delta n = 0$",
        "$pdv(n, t) + D Delta n = 0$",
        "$pdv(n, t, 2) - D Delta n = 0$",
        "$D pdv(n, t) - Delta n = 0$",
    ),
)

L'animation ci-dessous montre une solution de l'équation de diffusion : une tache qui s'étale dans un gaz, dans l'eau ou dans un gel. Pour que la tache s'étale deux fois plus, il faut attendre quatre fois plus longtemps.

#lien("https://blotg.github.io/cours-psi/transport-3/animations/etalement.html")

== Irréversibilité
Si on remplace $t$ par $-t$ dans l'équation de diffusion sans terme source, le terme $pdv(n, t)$ change de signe mais pas le terme $D Delta n$ : on obtient une équation différente. L'équation de diffusion est donc irréversible.

#question-de-début-de-cours(
    "L'équation de diffusion est irréversible car, lorsqu'on remplace $t$ par $-t$,",
    (
        "la dérivée temporelle change de signe mais pas le laplacien.",
        "le laplacien change de signe mais pas la dérivée temporelle.",
        "la dérivée temporelle et le laplacien changent de signe.",
        "ni la dérivée temporelle ni le laplacien ne changent de signe.",
    ),
)

#question-de-colle(
    [Établir l'équation de diffusion particulaire en coordonnées cartésiennes dans le cas unidimensionnel sans terme source. Montrer que l'équation obtenue est irréversible.]
)

#question-de-colle(
    [Établir l'équation de diffusion particulaire en coordonnées cartésiennes dans le cas unidimensionnel avec terme source. Donner des exemples de phénomènes pouvant être modélisés par un terme source.]
)

#question-de-colle(
    [Établir l'équation de diffusion particulaire en coordonnées cylindriques dans le cas unidimensionnel avec terme source.]
)

#question-de-colle(
    [Établir l'équation de diffusion particulaire en coordonnées sphériques dans le cas unidimensionnel avec terme source.]
)