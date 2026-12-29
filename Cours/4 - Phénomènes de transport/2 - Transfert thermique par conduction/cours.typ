#import "@local/prepa:0.1.1": *

#show: cours.with(infos: yaml("infos.yml"))

#let grandeurs = (
    "dd(E)": (signification: "$=dd(E_c) + dd(U)$ la variation d'énergie totale", unité: unit("J")),
    "dd(E_c)": (signification: "la variation d'énergie cinétique macroscopique", unité: unit("J")),
    "dd(U)": (signification: "la variation d'énergie interne", unité: unit("J")),
    "delta W": (signification: "le travail reçu", unité: unit("J")),
    "delta Q": (signification: "la chaleur reçue", unité: unit("J")),
    "cal(S)": (signification: "l'entropie", unité: unit("J/K")),
    "delta cal(S)_e": (signification: "$=(delta Q)/T_\"ext\"$ l'entropie échangée", unité: unit("J/K")),
    "delta cal(S)_c": (signification: "$>0$ l'entropie créée", unité: unit("J/K")),
    "T_\"ext\"": (signification: "la température extérieure", unité: unit("K")),
    "dd(S)": (signification: "la surface élémentaire", unité: unit("m^2")),
    "va(j_Q)": (signification: "le vecteur densité de courant thermique", unité: unit("J/m^2/s")),
    "delta Phi": (signification: "la puissance traversant une surface élémentaire", unité: unit("W")),
    "Phi": (signification: "la puissance traversant une surface", unité: unit("W")),
    "lambda": (signification: "la conductivité thermique", unité: unit("W/m/K")),
    "T": (signification: "la température", unité: unit("K")),
    "u": (signification: "l'énergie interne massique", unité: unit("J/kg")),
    "cal(P)_V": (signification: "la puissance volumique convertie en chaleur", unité: unit("W/m^3")),
    "D_\"th\"": (signification: "$=lambda/(mu c_V)$ la diffusivité thermique", unité: unit("m^2/s")),
    "mu": (signification: "la masse volumique", unité: unit("kg/m^3")),
    "c_V": (signification: "la capacité thermique massique à volume constant", unité: unit("J/kg/K")),
    "f": (signification: "une fonction de $x$ quelconque"),
    "F": (signification: "un ordre de grandeur des variations de $f$"),
    "l": (signification: "un ordre de grandeur de la distance", unité: unit("m")),
    "tau": (signification: "le temps caractéristique de diffusion thermique", unité: unit("s")),
    "cal(T)": (signification: "la durée caractéristique de variation de la température", unité: unit("s")),
    "R_\"th\"": (signification: "la résistance thermique", unité: unit("K/W")),
    "L": (signification: "la longueur du cylindre", unité: unit("m")),
    "S": (signification: "la section du cylindre", unité: unit("m^2")),
    "T_0": (signification: "la température initiale du système", unité: unit("K")),
    "C_V": (signification: "la capacité thermique à volume constant", unité: unit("J/K")),
)


L'objectif de ce chapitre est de comprendre le transport de chaleur dans la matière.

#application[
    Un œuf de poule de #quan[60 g] et de #quan[4.4 cm] de diamètre, plongé dans l'eau bouillante, est dur au bout de #quan[10 min]. Un œuf d'autruche pèse environ #quan[1.4 kg] et mesure #quan[13 cm] de diamètre.

    Combien de temps faut-il cuire un œuf d'autruche pour qu'il soit dur ?

    #lien("https://lemontdesautruches.fr/nos-recettes/")
]

= Formulation infinitésimale des principes de la thermodynamique
== La différentielle mathématique
La différentielle d'une fonction est définie en fonction des dérivées de la fonction.

#encadré(
    titre: "Différentielle d'une fonction d'une variable",
    connaitre: true,
    hypothèses: (
        [$f$ est une fonction de $x$ dérivable],
    ),
)[
    $ dd(f) = dv(f, x) dd(x) $
]

#application[
    Déterminer la différentielle de la fonction $sin$.
]

Lorsque la fonction dépend de plusieurs variables, la variation de chacune d'elles contribue à la variation de la fonction.

#encadré(
    titre: "Différentielle d'une fonction de deux variables",
    connaitre: true,
    hypothèses: (
        [$f$ est une fonction de $x$ et de $y$ dérivable par rapport à $x$ et à $y$],
    ),
)[
    $ dd(f)= pdv(f, x) dd(x) + pdv(f, y) dd(y) $
]

#application[
    Déterminer la différentielle de $(x,y) arrow.r.bar x/y$.
]

La formule de la différentielle d'une fonction de deux variables peut être généralisée pour un nombre quelconque de variables.

Une quantité $A dd(x)+B dd(y)$ est une *forme différentielle*. On note les formes différentielles avec un $delta$ : $delta f=A dd(x)+B dd(y)$. Une quantité $A dd(x)+B dd(y)$ est une différentielle ssi il existe $f$ telle que $dd(f)=A dd(x) + B dd(y)$.

#application[
    Les formes différentielles suivantes sont-elles des différentielles ?
    $ delta f = x dd(x) + y dd(y) $
    $ delta g = y dd(x) + x dd(y) $
]

L'intégrale d'une différentielle ne dépend pas du chemin suivi : $integral_((P Q)) dd(f) = f(Q)-f(P)$.

L'intégrale d'une forme différentielle $integral_((P Q)) delta f$ dépend du chemin suivi.

#exemple[
    On note $W=integral delta W$ : le travail dépend a priori du chemin suivi.

    On note $W=- integral dd(E_p)$ car pour une force conservative, le travail est indépendant du chemin suivi.
]

En physique, les grandeurs notées $dd(f)$ représentent des *variations* infinitésimales.

#exemple[
    Entre $t$ et $t+dd(t)$, la température augmente de $dd(T)$.
]

#flashcard(
    recto: [Signification physique de $dd(f)$.],
    verso: [Petite variation : $dd(f)=f(t+dd(t))-f(t)$.],
)

En physique, les grandeurs notées $delta f$ représentent des *quantités* infinitésimales.

#exemple[
    Entre $t$ et $t+dd(t)$, une chaleur $delta Q$ rentre dans le système.
]

#flashcard(
    recto: [Signification physique de $delta f$.],
    verso: [Petite quantité.],
)

#question-de-début-de-cours(
    "$cos(y) dd(x) + x sin(y) dd(y)$ est une forme différentielle.",
    ("Oui", "Non"),
)

#question-de-début-de-cours(
    "$cos(y) dd(x) - x sin(y) dd(y)$ est une différentielle.",
    ("Oui", "Non"),
)

#question-de-début-de-cours(
    "La variation de pression peut être notée $dd(P)$.",
    ("Oui", "Non"),
)

#question-de-début-de-cours(
    "La masse d'un système mésoscopique peut être notée $dd(m)$.",
    ("Non", "Oui"),
)

Exception : pour les variables d'intégration, cette règle est enfreinte. On note $dd(x)$, $dd(y)$, $dd(z)$ des dimensions, $dd(S)$ une surface, $dd(V)$ un volume, $dd(t)$ une durée alors que ce ne sont pas des variations.

#question-de-colle(
    [Définir mathématiquement la différentielle d'une fonction et une forme différentielle. En quoi le calcul de leur intégrale diffère-t-il ? Donner une interprétation physique d'une différentielle et d'une forme différentielle en donnant au moins deux exemples de chaque.],
)

== Premier principe
Pour suivre des transferts thermiques qui évoluent au cours du temps, on écrit les principes de la thermodynamique vus en première année entre les instants $t$ et $t+dd(t)$.

#encadré(
    titre: "Formulation infinitésimale du premier principe de la thermodynamique",
    connaitre: true,
    hypothèses: (
        "Le système est fermé.",
        "La transformation est infinitésimale.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("dd(E)", "dd(E_c)", "dd(U)", "delta W", "delta Q")),
)[
    $ dd(E)=delta W + delta Q $
]

#flashcard(
    recto: [Premier principe de la thermodynamique pour une transformation infinitésimale.],
    verso: [$dd(U)+dd(E_c)= delta W + delta Q$],
)

La variation d'énergie $dd(E)$ est une petite variation et s'écrit bien avec un d. La chaleur $delta Q$ et le travail $delta W$ sont des petites quantités et s'écrivent bien avec un $delta$.

== Second principe
Le second principe s'écrit de la même façon pour une transformation infinitésimale.

#encadré(
    titre: "Formulation infinitésimale du second principe de la thermodynamique",
    connaitre: true,
    hypothèses: (
        "Le système est fermé.",
        "La transformation est infinitésimale.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("cal(S)", "delta cal(S)_e", "delta cal(S)_c", "delta Q", "T_\"ext\"")),
)[
    $ dd(cal(S))=delta cal(S)_e + delta cal(S)_c $
]

#flashcard(
    recto: [Second principe de la thermodynamique pour une transformation infinitésimale.],
    verso: [$dd(cal(S))=delta cal(S)_e + delta cal(S)_c$ avec $delta cal(S)_e=(delta Q)/T_"ext"$ et $delta cal(S)_c >= 0$],
)

La variation d'entropie $dd(cal(S))$ est une petite variation et s'écrit bien avec un $d$. La chaleur $delta Q$, l'entropie échangée $delta cal(S)_e$ et l'entropie créée $delta cal(S)_c$ sont des petites quantités et s'écrivent bien avec un $delta$.

== Équilibre thermodynamique local
=== Les 3 échelles
/ Échelle microscopique ($tilde #qty(1e-10, "m", chiffres: 1, omit-unity-mantissa: true)$): C'est l'échelle des molécules du système. Ces molécules sont animées d'un mouvement erratique. Les grandeurs thermodynamiques n'ont pas de sens pour une molécule.

/ Échelle macroscopique ($tilde #qty(1e-2, "m", chiffres: 1, omit-unity-mantissa: true)$): C'est l'échelle des systèmes étudiés dans leur ensemble.\ Si le système est à l'équilibre thermodynamique, on peut définir ses grandeurs thermodynamiques (température, pression, ...) et les étudier comme vu en première année. \ Lorsqu'il y a des transferts thermiques à l'intérieur d'un système, ce système n'est pas à l'équilibre thermodynamique. Certaines des grandeurs thermodynamiques de ce système (température, pression, ...) ne sont donc pas définies.

/ Échelle mésoscopique ($>> #qty(1e-10, "m", chiffres: 1, omit-unity-mantissa: true)$ et $<< #qty(1e-2, "m", chiffres: 1, omit-unity-mantissa: true)$): L'échelle mésoscopique est une échelle intermédiaire entre l'échelle microscopique et l'échelle macroscopique.\ Comme l'échelle mésoscopique est très grande devant l'échelle microscopique, les fluctuations dues à l'agitation des molécules sont faibles.\ Comme l'échelle mésoscopique est très petite devant l'échelle macroscopique, les grandeurs y sont uniformes (ce sont les mêmes en un point ou un autre du système mésoscopique).

L'échelle mésoscopique sert
- pour décrire les systèmes qui ne sont pas à l'équilibre thermodynamique
- pour passer des propriétés microscopiques aux propriétés macroscopiques

Les grandeurs extensives associées à un système mésoscopique sont notées avec un $delta$ car ce sont des quantités infinitésimales : $delta U$, $delta S$, $delta m$ ...

=== Équilibre thermodynamique local
Si un système macroscopique peut être découpé en systèmes mésoscopiques qui sont tous à l'équilibre thermodynamique, on dit qu'il y a équilibre thermodynamique local. À l'équilibre thermodynamique local, les grandeurs thermodynamiques sont définies pour les systèmes mésoscopiques.

À l'équilibre thermodynamique local, les grandeurs thermodynamiques sont des champs#footnote[Un champ est une fonction définie sur tous les points de l'espace.]. Par exemple, la température au point $M$ $T(M)$ est définie comme la température d'un système mésoscopique centré sur le point $M$. Cette température existe car à l'équilibre thermodynamique local, tous les systèmes mésoscopiques sont à l'équilibre thermodynamique. De plus, cette température ne dépend pas du choix, arbitraire, du système mésoscopique.

Ces champs n'ont un sens que pour les grandeurs intensives : pour une grandeur extensive, ils dépendraient du choix, arbitraire, du volume mésoscopique. On transforme donc les grandeurs extensives en grandeurs intensives en divisant soit par la masse soit par le volume.

#figure(
    table(
        columns: 3,
        stroke: none,
        table.header([grandeur extensive], table.vline(), [grandeur massique], table.vline(), [grandeur volumique]),
        table.hline(),
        [énergie interne $U$ (#unit("J"))],
        [énergie interne massique $u$ (#unit("J/kg"))],
        [énergie interne volumique $u_V$ (#unit("J/m^3"))],

        [masse $m$ (#unit("kg"))], [], [masse volumique $mu$ (#unit("kg/m^3"))],
        [entropie $cal(S)$ (#unit("J/K"))],
        [entropie massique $s$ (#unit("J/K/kg"))],
        [entropie volumique $s_V$ (#unit("J/K/m^3"))],
    ),
)

= Transport de chaleur
== Les 3 modes de transport de chaleur
La chaleur peut se transporter d'un système à un autre de 3 façons :
/ Par diffusion (= par conduction): L'énergie se transmet de proche en proche. Le milieu est macroscopiquement immobile.
#exemple[
    La queue d'un ustensile de cuisine devient chaude.
]

/ Par conducto-convection (= par convection): Un fluide est en mouvement. En se déplaçant, le fluide transporte de l'énergie avec lui.\ Le fluide peut se mettre en mouvement spontanément si certaines zones sont plus chaudes que d'autres. Ça s'appelle la convection naturelle. #exemple[L'eau qui chauffe dans la casserole, les courants marins.] Le fluide peut être mis en mouvement par autre chose. Ça s'appelle la convection forcée. #exemple[L'air du sèche-cheveux.]

/ Par rayonnement: Tous les matériaux émettent un rayonnement électromagnétique. La fréquence et l'intensité du rayonnement électromagnétique dépendent de la température du matériau. Le rayonnement électromagnétique transporte de l'énergie. Le rayonnement électromagnétique peut se propager dans le vide ou dans les milieux transparents. Le rayonnement électromagnétique peut être absorbé par un matériau, il lui apporte alors de la chaleur. #exemple[La chaleur du Soleil, les plaques vitro-céramiques.]

#flashcard(
    recto: [Trois façons de transférer de la chaleur (avec exemples).],
    verso: [Par conduction (la queue d'une casserole devient chaude) ; par conducto-convection (le fond de la casserole chauffe l'eau qu'elle contient) ; par rayonnement (la chaleur du Soleil nous parvient).],
)

#question-de-début-de-cours(
    "La chaleur qui vous vient d'un sèche-cheveux est transmise par",
    (
        "conducto-convection.",
        "conduction.",
        "rayonnement.",
        "aération.",
    ),
)

#question-de-colle(
    [Lister et expliquer les trois modes de transport de chaleur en donnant au moins un exemple pour chacun. Citer la loi de Fourier.],
)

== Le vecteur densité de courant thermique
Le vecteur densité de courant thermique $va(j_Q)$ est la chaleur transitant par unité de surface et de temps.
#encadré(
    titre: "Chaleur traversant une surface infinitésimale",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("va(j_Q)", "dd(S)", "delta Q")),
)[
    $ delta Q = va(j_Q) dot va(dd(S)) dd(t) $

]

En divisant la chaleur par la durée $dd(t)$, on obtient la puissance qui traverse la surface.

#encadré(
    titre: "Puissance traversant une surface infinitésimale",
    connaitre: true,
    savoir-faire: true,
    grandeurs: sub-dictionary(grandeurs, ("va(j_Q)", "dd(S)", "delta Phi")),
)[
    $ delta Phi = va(j_Q) dot va(dd(S)) $
]

#flashcard(
    recto: [Lien entre la chaleur $delta Q$, le flux thermique $delta Phi$ et le vecteur densité de courant thermique $va(j_Q)$.],
    verso: [$delta Q = delta Phi dd(t) = va(j_Q) dot va(dd(S)) dd(t)$.],
)

#question-de-début-de-cours(
    "Le vecteur densité de courant thermique se mesure en",
    (
        "$unit(\"J/m^2/s\")$",
        "$unit(\"W/m/s^2\")$",
        "$unit(\"J/m^3/s\")$",
        "$unit(\"W/m^2/s\")$",
    ),
)

La puissance (aussi appelée flux thermique#footnote[En physique, les intégrales doubles sur des surfaces s'appellent des flux.]) qui traverse une surface finie est l'intégrale du flux sur une surface infinitésimale.

#encadré(
    titre: "Puissance traversant une surface finie",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("Phi", "delta Phi")),
)[
    $ Phi = integral.double_S delta Phi $
]

#application[
    Déterminer le flux thermique du vecteur densité de courant $va(j_Q)= h (T-T_"ext") er$ sur un cylindre de rayon $R$, de longueur $L$ centré sur l'axe $(O,ez)$ du repère.
]

== Loi de Fourier
La loi de Fourier est une loi phénoménologique#footnote[Phénoménologique veut dire qui vient de l'expérience.]. La loi de Fourier relie le vecteur densité de courant de chaleur $va(j_Q)$ et la température $T$ dans le cas du transfert thermique par *conduction*.

#encadré(
    titre: "Loi de Fourier",
    connaitre: true,
    hypothèses: (
        "Le système est à l'équilibre thermodynamique local.",
        "Le transport de chaleur se fait par conduction.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("va(j_Q)", "lambda", "T")),
)[
    $ va(j_Q) = - lambda grad T $
]

#flashcard(
    recto: [Loi de Fourier.],
    verso: [$ va(j_Q)=-lambda grad T $],
)

La conductivité thermique $lambda$ permet de mesurer la facilité avec laquelle un matériau transporte la chaleur.

#encadré(
    titre: "Ordres de grandeur de la conductivité thermique",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("lambda",)),
)[
    $ lambda_"air" tilde #qty(1e-2, "W/m/K", chiffres: 1, omit-unity-mantissa: true) $
    $ lambda_"eau" tilde #qty(1e-1, "W/m/K", chiffres: 1, omit-unity-mantissa: true) $
    $ lambda_"béton" tilde #qty(1, "W/m/K", chiffres: 1, omit-unity-mantissa: true) $
    $ lambda_"acier" tilde #qty(1e1, "W/m/K", chiffres: 1, omit-unity-mantissa: true) $
]

#question-de-colle(
    [Donner la loi de Fourier en définissant chaque terme et en donnant son unité. Donner un ordre de grandeur des conductivités thermiques de l'air, de l'eau, du béton et de l'acier.],
)

#flashcard(
    recto: [Conductivité thermique de l'acier, de l'air, du béton et de l'eau (ordres de grandeur)],
    verso: [$ lambda_"air" tilde #qty(1e-2, "J/s/m/K", chiffres: 1, omit-unity-mantissa: true) $
        $ lambda_"eau" tilde #qty(1e-1, "J/s/m/K", chiffres: 1, omit-unity-mantissa: true) $
        $ lambda_"béton" tilde #qty(1, "J/s/m/K", chiffres: 1, omit-unity-mantissa: true) $
        $ lambda_"acier" tilde #qty(1e1, "J/s/m/K", chiffres: 1, omit-unity-mantissa: true) $],
)

#question-de-début-de-cours(
    "Quelle affirmation est FAUSSE ?",
    (
        "Le béton est un meilleur isolant thermique que l'air.",
        "Le flux thermique et la puissance sont synonymes.",
        "La chaleur est conduite du chaud vers le froid.",
        "$va(j_Q) = - lambda grad T$",
    ),
)

Le signe "$-$" dans la loi de Fourier traduit le sens de déplacement de la chaleur : toujours du chaud vers le froid.

#application[
    Déterminer le vecteur densité de courant thermique pour le champ de température $ T(x,y,z)=(x y)/z T_0/l $
]

= Équation de la diffusion thermique
== Bilan d'énergie
Le premier principe de la thermodynamique traduit la conservation de l'énergie, c'est-à-dire que l'énergie ne peut pas être créée ou détruite, elle ne peut que se transformer d'une forme à l'autre.

#exemple[
    Quand un vélo freine, son énergie mécanique se transforme en énergie thermique.
]

Quand une grandeur se conserve, on peut en faire le bilan.

Faire le bilan d'une grandeur dans un système veut dire compter combien de cette grandeur rentre dans ce système et combien y est créée. On ne s'intéresse qu'au flux rentrant car un flux sortant est un flux entrant de sens opposé.

En faisant un bilan sur un volume infinitésimal entre $t$ et $t+dd(t)$, on aboutit à l'équation locale de conservation de l'énergie.

#encadré(
    titre: "Équation locale de conservation de l'énergie",
    connaitre: true,
    savoir-faire: true,
    hypothèses: (
        "Le système est à l'équilibre thermodynamique local.",
        "Le système est incompressible et macroscopiquement immobile.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("u", "va(j_Q)", "cal(P)_V")),
)[
    $ mu pdv(u, t)=-div va(j_Q) + cal(P)_V $
]

#flashcard(
    recto: [Équation locale de conservation de l'énergie.],
    verso: [$ mu pdv(u, t)=-div va(j_Q) + cal(P)_V $],
)

== Équation de la diffusion thermique
Lorsqu'on remplace le vecteur densité de courant thermique $va(j_Q)$ grâce à la loi de Fourier dans l'équation locale de conservation de l'énergie, on aboutit à l'équation de la diffusion thermique.

#encadré(
    titre: "Équation de la diffusion thermique",
    connaitre: true,
    savoir-faire: true,
    hypothèses: (
        "Le système est à l'équilibre thermodynamique local.",
        "Le système est incompressible et macroscopiquement immobile.",
        "La capacité thermique massique à volume constant $c_V$ est constante.",
        "La conductivité thermique $lambda$ est uniforme.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("T", "D_\"th\"", "cal(P)_V", "mu", "c_V", "lambda")),
)[
    $ pdv(T, t) - D_"th" Delta T = cal(P)_V/(mu c_V) $
]

Le coefficient $D_"th"$ est appelé diffusivité thermique ou coefficient de diffusion thermique.

L'animation ci-dessous résout l'équation de la diffusion thermique dans un barreau dont on règle la diffusivité et la température des extrémités : le profil de température tend vers celui du régime stationnaire.

#lien("https://blotg.github.io/cours-psi/transport-2/animations/diffusion.html")

#flashcard(
    recto: [Équation de diffusion thermique.],
    verso: [$ pdv(T, t) - D_"th" Delta T = cal(P)_V/(mu c_V) $],
)

#question-de-début-de-cours(
    "Le coefficient de diffusion thermique est égal à",
    (
        "$lambda/(mu c_V)$",
        "$mu/(lambda c_V)$",
        "$c_V/(mu lambda)$",
        "$(mu c_V)/lambda$",
    ),
)

#question-de-début-de-cours(
    "L'équation de diffusion sans terme source est une équation aux dérivées partielles",
    (
        "d'ordre 2.",
        "non linéaire.",
        "réversible.",
        "sans solutions.",
    ),
)

#question-de-début-de-cours(
    "L'équation de diffusion thermique sans terme source s'écrit",
    (
        "$pdv(T, t) - D_\"th\" Delta T = 0$",
        "$pdv(T, t, 2) + D_\"th\" Delta T = 0$",
        "$pdv(T, t) + D_\"th\" Delta T = 0$",
        "$D_\"th\" pdv(T, t, 2) + Delta T = 0$",
    ),
)

#question-de-début-de-cours(
    "Dans l'équation de diffusion thermique",
    (
        "la dérivée spatiale est seconde et la dérivée temporelle première.",
        "la dérivée spatiale est première et la dérivée temporelle première.",
        "la dérivée spatiale est première et la dérivée temporelle seconde.",
        "la dérivée spatiale est seconde et la dérivée temporelle seconde.",
    ),
)

== Analyse en ordres de grandeurs
Résoudre l'équation de la diffusion thermique est souvent difficile. Pour estimer une durée sans la résoudre, on remplace chaque dérivée par l'ordre de grandeur de ses variations.

#encadré(
    titre: "Approximation d'une dérivée par le taux d'accroissement",
    connaitre: true,
    grandeurs: sub-dictionary(grandeurs, ("f", "F", "l")),
)[
    $ pdv(f, x) tilde F/l $
]

Si on analyse en ordres de grandeurs l'équation de diffusion thermique, on peut trouver la durée que met une variation de température à parcourir une certaine distance.

#encadré(
    titre: "Durée caractéristique de propagation d'une variation de température",
    savoir-faire: true,
    hypothèses: (
        "Le système est à l'équilibre thermodynamique local.",
        "Le système est incompressible et macroscopiquement immobile.",
        "La capacité thermique massique à volume constant $c_V$ est constante.",
        "La conductivité thermique $lambda$ est uniforme.",
        "Il n'y a pas de terme source.",
    ),
    grandeurs: sub-dictionary(grandeurs, ("tau", "l", "D_\"th\"")),
)[
    $ tau = (l^2)/(D_"th") $
]

Comme la durée caractéristique dépend de $l^2$, le front de température progresse de moins en moins vite : il met 4 fois plus de temps pour parcourir une distance 2 fois plus grande.

#application[
    Si je plonge une cuillère de #quan[20 cm] en acier ($lambda=#quan[50 W/m/K]$, $mu=#quan[8e3 kg/m^3]$, $c_V=#quan[4e2 J/K/kg]$) dans une casserole d'eau bouillante, quel est l'ordre de grandeur de la durée au bout de laquelle la queue de la cuillère devient chaude ?
]

On peut maintenant répondre à la question posée en introduction.

#application[
    Un œuf de poule de #quan[60 g] et de #quan[4.4 cm] de diamètre est dur après #quan[10 min] dans l'eau bouillante. L'œuf d'autruche pèse #quan[1.4 kg] et mesure #quan[13 cm] de diamètre. On suppose que les deux œufs ont la même composition. Combien de temps faut-il le cuire pour qu'il soit dur ?

    #lien("https://lemontdesautruches.fr/nos-recettes/")
]

L'animation ci-dessous plonge un œuf dans l'eau bouillante : la durée de cuisson est proportionnelle au carré de son diamètre.

#lien("https://blotg.github.io/cours-psi/transport-2/animations/diffusion.html#oeufs")


#question-de-début-de-cours(
    "L'ARQS est valable lorsque",
    (
        "$L^2 << D_\"th\" cal(T)$",
        "$cal(T) >> D_\"th\" L^2$",
        "$cal(T)^2 >> D_\"th\" L$",
        "$L << D_\"th\" cal(T)^2$",
    ),
)
== Irréversibilité
La vidéo du lien ci-dessous illustre l'irréversibilité de différents phénomènes.
#lien("https://youtu.be/i6rVHr6OwjI")
Si, quand on remplace $t$ par $-t$ dans l'équation on obtient une équation différente, l'équation est irréversible.

Si une vidéo d'un phénomène irréversible est passée à l'envers, on s'en rend compte.

#application[
    L'équation de diffusion thermique sans terme source est-elle irréversible ?
]

#application[
    L'équation de d'Alembert $pdv(f, x, 2)-1/c^2 pdv(f, t, 2) =0$ est-elle irréversible ?
]

L'équation de la diffusion thermique est irréversible.


#question-de-début-de-cours(
    "Quelle affirmation est FAUSSE ?",
    (
        "L'équation de diffusion thermique sans terme source est réversible.",
        "Le vecteur densité de courant thermique est à flux conservatif en régime stationnaire sans terme source.",
        "$R_\"th\" = L/(lambda S)$ pour un barreau cylindrique.",
        "$R_\"th\"$ se mesure en $unit(\"K/W\")$.",
    ),
)
== Conditions aux limites
Le flux thermique est toujours continu.
#encadré(
    titre: "Continuité du flux thermique",
    connaitre: true,
    savoir-faire: true,
    grandeurs: sub-dictionary(grandeurs, ("Phi",)),
)[
    $ Phi(x^+)= Phi(x^-) $
]

Lorsque la température est continue à une interface, on dit qu'il y a *contact thermique parfait*.


#question-de-colle(
    [Établir l'équation de la diffusion thermique en coordonnées cartésiennes dans le cas unidimensionnel puis en généralisant au cas tridimensionnel.],
)

#question-de-colle(
    [Donner l'équation de la diffusion thermique puis montrer son irréversibilité. En raisonnant en ordres de grandeur, relier le temps caractéristique de diffusion thermique à la longueur caractéristique du système.],
)

= ARQS et résistance thermique
== Approximation du régime quasi-stationnaire (ARQS)
Dans l'ARQS, les grandeurs ne varient pas très vite avec le temps. Dans l'ARQS, on peut négliger les dérivées partielles par rapport au temps ($pdv(, t)$). Dans l'ARQS, la durée que met une variation de température à parcourir le système est très courte devant la durée caractéristique de variation de la température.

#encadré(
    titre: "Condition de l'ARQS",
    connaitre: true,
    savoir-faire: true,
    grandeurs: sub-dictionary(grandeurs, ("l", "D_\"th\"", "cal(T)")),
)[
    $ l^2 << D_"th" cal(T) $
]

== Conservation du flux de $va(j_Q)$
Dans l'ARQS, le terme $mu pdv(u, t)$ de l'équation locale de conservation de l'énergie est négligeable.

#encadré(
    titre: "Équation locale de conservation de l'énergie en régime stationnaire",
    savoir-faire: true,
    hypothèses: (
        [Le système est à l'équilibre thermodynamique local.],
        [Le système est incompressible et macroscopiquement immobile.],
        [En l'absence de terme source#footnote[Sans terme source veut dire $cal(P)_V=0$.].],
        [Dans l'ARQS.],
    ),
    grandeurs: sub-dictionary(grandeurs, ("va(j_Q)",)),
)[
    $ div va(j_Q) = 0 $
]

En régime stationnaire et sans terme source, le flux de chaleur est conservatif.

== Résistance thermique
Dans l'ARQS, la différence de température entre les extrémités d'un système est proportionnelle au flux thermique. Le facteur de proportionnalité s'appelle la *résistance thermique*.

#schéma(titre: "Convention récepteur pour une résistance thermique", hauteur: 3cm)

#encadré(
    titre: "Résistance thermique d'un cylindre",
    connaitre: true,
    savoir-faire: true,
    hypothèses: (
        [Le système est à l'équilibre thermodynamique local.],
        [Le système est incompressible et macroscopiquement immobile.],
        [En l'absence de terme source.],
        [Dans l'ARQS.],
        [Le cylindre est calorifugé latéralement.],
    ),
    grandeurs: sub-dictionary(grandeurs, ("T", "R_\"th\"", "Phi", "lambda", "L", "S")),
)[
    $ T_1-T_2 = R_"th" Phi $
    avec $ R_"th" = L/(S lambda) $
]

#flashcard(
    recto: [Résistance thermique d'un barreau cylindrique.],
    verso: [$T_1-T_2=R_"th" Phi$ avec $R_"th"=L/(S lambda)$],
)

#question-de-début-de-cours(
    "La résistance thermique d'un barreau cylindrique est",
    (
        "$L/(lambda S)$",
        "$lambda/(L S)$",
        "$S/(lambda L)$",
        "$(L lambda)/S$",
    ),
)

#question-de-colle(
    [Donner la condition de validité de l'ARQS thermique puis établir l'expression de la résistance thermique d'un barreau cylindrique.],
)

== Association de résistances thermiques
Si deux résistances thermiques sont en série, elles sont traversées par le même flux thermique.
#schéma(titre: "Résistances thermiques en série", hauteur: 3cm)

#exemple[
    Double vitrage, isolation d'un mur, ...
]

#encadré(
    titre: "Association en série de résistances thermiques",
    connaitre: true,
    hypothèses: (
        [Le système est à l'équilibre thermodynamique local.],
        [Le système est incompressible et macroscopiquement immobile.],
        [En l'absence de terme source.],
        [Dans l'ARQS.],
        [Le problème est unidimensionnel, les grandeurs dépendent de la seule coordonnée $x$.],
    ),
    grandeurs: sub-dictionary(grandeurs, ("R_\"th\"",)),
)[
    $ R_"th, éq" = R_"th, 1" + R_"th, 2" $
]

#application[
    Déterminer la résistance thermique équivalente d'un double vitrage. Chaque vitre a une épaisseur #quan[1 cm], de même que l'air entre les deux. La surface de la fenêtre est #quan[1 m^2]. $lambda_"verre"=#quan[1 W/m/K]$.
]

Si deux résistances thermiques sont en parallèle, elles sont soumises à la même différence de température.
#schéma(titre: "Résistances thermiques en parallèle", hauteur: 3cm)
#exemple[
    Fenêtre dans un mur, ...
]

#encadré(
    titre: "Association en parallèle de deux résistances thermiques",
    connaitre: true,
    hypothèses: (
        [Le système est à l'équilibre thermodynamique local.],
        [Le système est incompressible et macroscopiquement immobile.],
        [En l'absence de terme source.],
        [Dans l'ARQS.],
    ),
    grandeurs: sub-dictionary(grandeurs, ("R_\"th\"",)),
)[
    $ 1/R_"th, éq" = 1/R_"th, 1" + 1/R_"th, 2" $
]

#application[
    Déterminer la résistance thermique équivalente d'une gigoteuse de surface #quan[0.5 m^2] et de #quan[2 tog]#footnote[Le #unit("tog") est une unité de résistance thermique surfacique. Un tog correspond à #quan[0.1 m^2 K/W].] et d'un bonnet de surface #quan[400 cm^2] et de #quan[1 tog].
]


#question-de-début-de-cours(
    "Des résistances thermiques en parallèle",
    (
        "sont soumises à la même différence de température.",
        "sont égales.",
        "s'ajoutent.",
        "sont traversées par le même flux thermique.",
    ),
)
== Circuit RC thermique
Le circuit RC thermique correspond à une capacité thermique en contact avec un thermostat à travers une résistance thermique.

#exemple[
    Le circuit RC thermique peut modéliser le refroidissement du contenu d'une tasse ou le réchauffement d'un petit pois dans une casserole d'eau.
]

Le bilan d'énergie du système conduit à une équation différentielle du premier ordre, comme pour la charge d'un condensateur.

#encadré(
    titre: "Évolution de la température dans un circuit RC thermique",
    savoir-faire: true,
    hypothèses: (
        "En l'absence de terme source.",
        "Dans l'ARQS.",
        "Le système est à l'équilibre thermodynamique local.",
        "Le système est incompressible et macroscopiquement immobile.",
        "La température est uniforme dans le système.",
        [La capacité thermique à volume constant $C_V$ est constante.],
    ),
    grandeurs: sub-dictionary(grandeurs, ("T", "T_0", "T_\"ext\"", "R_\"th\"", "C_V")),
)[
    $ T(t) = (T_0 -T_"ext") exp(-t/(R_"th" C_V)) + T_"ext" $
]

== Analogie avec l'électrocinétique

#question-de-début-de-cours(
    "L'analogue électrocinétique de la température est",
    (
        "la tension.",
        "le courant.",
        "la résistance.",
        "la capacité.",
    ),
)

#question-de-début-de-cours(
    "L'analogue électrocinétique du flux thermique est",
    (
        "le courant.",
        "la tension.",
        "la résistance.",
        "la capacité.",
    ),
)
On peut faire une analogie entre l'électrocinétique et la thermique.

#figure(
    table(
        columns: 3,
        stroke: none,
        table.header([], table.vline(), [Thermique], table.vline(), [Électrocinétique]),
        table.hline(),
        [Flux],
        [$Phi=integral.double_S va(j_Q) dot va(dd(S))$ #h(1em) (#unit("W"))],
        [$I = integral.double_S va(j_"élec") dot va(dd(S))$ #h(1em) (#unit("A"))],

        [Vecteur densité de courant],
        [$va(j_Q) = -lambda grad T$ #h(1em) (#unit("W/m^2"))],
        [$va(j_"élec") = -gamma grad V$ #h(1em) (#unit("A/m^2"))],

        [Conservation],
        [$div va(j_Q) = 0$],
        [$div va(j_"élec") = 0$],

        [Résistance],
        [$R_"th" = L/(lambda S)$ #h(1em) (#unit("K/W"))],
        [$R = L/(gamma S)$ #h(1em) (#unit("O"))],

        [Loi d'Ohm],
        [$T_1 - T_2 = R_"th" Phi$ #h(1em) (#unit("K"))],
        [$V_1 - V_2 = R I$ #h(1em) (#unit("V"))],

        [Capacité],
        [$C_V$ #h(1em) (#unit("J/K"))],
        [$C$ #h(1em) (#unit("F"))],

        [Équation différentielle pour un RC],
        [$R_"th" C_V dv(T, t) + T = T_"ext"$],
        [$R C dv(u, t) + u = E$],
    ),
)

#question-de-colle(
    [Dans un tableau, présenter l'analogie entre les grandeurs thermiques et électrocinétiques en précisant les unités. En déduire l'expression des résistances thermiques équivalentes en série et en parallèle en donnant un exemple d'application pour chaque cas.],
)
