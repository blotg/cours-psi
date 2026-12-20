#import "@local/prepa:0.1.1": *

#show: TP.with(
    titre: "Hacheur série",
    taille: 10.5pt,
    compact: true,
)

// Broche de l'ESP32 reliée à la grille du transistor.
#let broche-grille = 25

#matériel(
    groupe: (
        [Moteur à courant continu ("gros" ou "petit")],
        [Alimentation stabilisée],
        [Microcontrôleur ESP32 et câble USB],
        [Transistor IRLZ34N et diode BYW80-200],
        [Platine de prototypage et fils de connexion],
        [Oscilloscope et sonde différentielle],
        [Multimètre de poche],
        [Résistance de #quan[1 Ω]],
    ),
)

#préparatoire()[
    Lire l'énoncé du TP et ses annexes et effectuer l'@application-variation-cours, l'@application-mli-main, l'@application-valeur-moyenne, l'@application-duty, l'@application-rampe et l'@application-mesure-courant.
]

#compte-rendu()


= Introduction

L'objectif de ce TP est de contrôler par programmation la vitesse de rotation d'un moteur à courant continu à l'aide d'un microcontrôleur ESP32.

Le transistor utilisé est un MOSFET#footnote[Metal Oxide Semiconductor Field Effect Transistor.] IRLZ34N. Il est contrôlé en tension :
- il se comporte comme un interrupteur fermé lorsque la tension entre sa grille G (_gate_) et sa source S est supérieure à #quan[2 V] ;
- et comme un interrupteur ouvert lorsque cette tension est inférieure à #quan[1 V].

Il est commandé par la broche #broche-grille du microcontrôleur ESP32.

La diode utilisée est une diode rapide#footnote[Elle est capable de commuter rapidement.] BYW80-200.

_*Les sorties de l'ESP32 délivrent au plus #quan[3.3 V] et quelques milliampères : le moteur est alimenté par l'alimentation stabilisée, jamais par la carte. La tension $E$ de l'alimentation est réglée sur la tension maximale admissible par le moteur.*_

= Montage

Le montage du hacheur est représenté ci-dessous. Le circuit de commande (microcontrôleur) n'est pas représenté entièrement.

#figure(
    circuit({
        import zap: *
        import cetz.draw: *
        set-style(padding: .3em)
        vsource("E", (-1.2, 0), (-1.2, 4), u: $E$)
        wire((-1.2, 4), (5, 4))
        diode("D", (3, 0), (3, 4))
        content((2.55, 2), $D$, anchor: "east")
        dcmotor("M", (5, 4), (5, 0))
        // Transistor horizontal, du drain (à droite) vers la source (à gauche)
        thyristor("T", (3, 0), (0.6, 0))
        wire((3, 0), (5, 0))
        wire((-1.2, 0), (0.6, 0))
        let borne(nom) = text(size: .8em, nom)
        content((rel: (0.55, 0.08), to: "T.center"), borne[D], anchor: "south-west")
        content((rel: (-0.55, 0.08), to: "T.center"), borne[S], anchor: "south-east")
        content((rel: (0, 0.3), to: "T.center"), $T$, anchor: "south")
        // Gâchette du symbole, c'est-à-dire la grille G
        let g = (rel: (-0.442, -0.322), to: "T.center")
        wire(g, (rel: (0, -0.7), to: g))
        content((rel: (0.1, -0.1), to: g), borne[G], anchor: "north-west")
        content((rel: (0, -0.7), to: g), [broche #broche-grille], anchor: "north", padding: .2em)
        frame("G", (-0.5, 0))
        // Tension aux bornes du moteur, en convention récepteur
        line((5.8, 0.6), (5.8, 3.4), mark: (end: "stealth"), stroke: 0.6pt)
        content((5.8, 2), $u_s$, anchor: "west", padding: .2em)
    }),
)

#application(titre: "Différence avec le cours")[
    Dans le cours, le transistor est positionné en haut. Pourquoi le placer en bas dans ce TP ?
]<application-variation-cours>

#manipulation(titre: "Montage")[
    Repérer les bornes du transistor et de la diode grâce à leur documentation (cf. @annexe-documentation), puis réaliser le montage.

    _*Faire vérifier le montage par l'enseignant avant d'allumer l'alimentation et de brancher le câble USB.*_
]


#évaluation(
    appel-prof: true,
    barème: (
        ([Le circuit de puissance est correct], 2),
        ([Le microcontrôleur est correctement connecté], 2),
        ([Broches du transistor], 2),
        ([Broches de la diode], 2),
        ([Masse], 2),
    ),
)[
    Vérification du montage.
]

= Allumage du moteur

Le microcontrôleur est programmé en MicroPython, avec le logiciel Thonny (cf. @annexe-thonny).

#manipulation(titre: "Allumage et extinction")[
    Écrire un programme qui fait tourner le moteur pendant #quan[3 s] puis l'arrête.
]

= Modulation de largeur d'impulsion programmée

Dans un premier temps, on programme la MLI à la main, c'est-à-dire en écrivant explicitement les boucles avec les allumages, les extinctions et les temporisations.

#application(titre: "MLI à la main")[
    Pour une période $T = #quan[10 ms]$ et un rapport cyclique $alpha = #num[0.5]$, combien de temps la broche #broche-grille reste-t-elle à l'état haut ? à l'état bas ? Combien de périodes faut-il enchainer pour faire tourner le moteur pendant #quan[5 s] ?

    Écrire une fonction `mli(alpha, duree)` qui réalise une MLI de période #quan[10 ms] et de rapport cyclique `alpha` sur la broche #broche-grille pendant `duree` secondes.
]<application-mli-main>

#manipulation(titre: "Vitesse réduite")[
    Faire tourner le moteur avec un rapport cyclique de #quan[50 %] pendant #quan[5 s] puis l'arrêter.
]

#manipulation(titre: "Accélération par paliers")[
    Faire tourner le moteur avec un rapport cyclique de #quan[25 %] pendant #quan[3 s], puis #quan[50 %] pendant #quan[3 s], puis #quan[75 %] pendant #quan[3 s] et enfin #quan[100 %] pendant #quan[3 s] avant de l'arrêter, toujours avec une période de #quan[10 ms].
]<manipulation-acceleration>


= Valeur moyenne de la tension aux bornes du moteur

#application(titre: "Valeur moyenne")[
    On suppose les interrupteurs idéaux. Exprimer la valeur moyenne $mean(u_s)$ en fonction de $alpha$ et $E$.

    En négligeant la résistance du moteur, comment sa vitesse angulaire dépend-elle de $alpha$ ?
]<application-valeur-moyenne>

#manipulation(titre: "Observation à l'oscilloscope")[
    Faire tourner le moteur avec un rapport cyclique de #quan[50 %].

    Observer simultanément à l'oscilloscope la tension de la broche #broche-grille et la tension $u_"DS"$ aux bornes du transistor. Avec l'oscilloscope, mesurer le rapport cyclique.

    Avec le multimètre, mesurer $E$ et la valeur moyenne de $u_s$. Comparer à la valeur prévue par l'@application-valeur-moyenne.
]<manipulation-oscilloscope>

// #évaluation(
//     appel-prof: true,
//     barème: (
//         ([les deux signaux sont stables et visibles simultanément], 2),
//         ([rapport cyclique mesuré sur l'oscilloscope], 2),
//         ([valeur moyenne de $u_"DS"$ mesurée], 2),
//         ([$mean(u_s)$ déduit et comparé à $alpha E$], 2),
//         ([tension aux bornes du transistor ouvert interprétée], 2),
//     ),
// )[
//     L'enseignant dérègle l'oscilloscope et le binôme le re-règle sans utiliser le bouton auto-scale, puis présente ses mesures de la @manipulation-oscilloscope.
// ]

= Modulation de largeur d'impulsion intégrée à la carte

L'ESP32 sait produire lui-même des signaux MLI : une fois réglés, ils sont produits par un circuit de la carte, indépendamment du programme. Ils se règlent avec la classe `PWM` (cf. @annexe-fonctions-python).

#application(titre: "Rapport cyclique")[
    Quels entiers faut-il passer à `duty` pour des rapports cycliques de #quan[25 %], #quan[50 %], #quan[75 %] et #quan[100 %] ?
]<application-duty>

#manipulation(titre: "Accélération avec la MLI intégrée")[
    Reprendre la @manipulation-acceleration en utilisant la MLI intégrée à la carte, à #quan[1 kHz].
]<manipulation-acceleration-mli>

#manipulation(titre: "Démarrage")[
    Augmenter progressivement le rapport cyclique à partir de 0. À partir de quel rapport cyclique le moteur démarre-t-il ? Pourquoi ne démarre-t-il pas dès que $alpha > 0$ ?
]<manipulation-démarrage>

Un démarrage brutal provoque un fort appel de courant et sollicite la mécanique entrainée par le moteur : les variateurs augmentent donc progressivement le rapport cyclique.

#application(titre: "Rampe")[
    On augmente le rapport cyclique de #quan[0] à #quan[100 %] en #quan[3 s], la valeur passée à `duty` étant incrémentée de #quan[1] à chaque fois. Combien de temps faut-il attendre entre deux incrémentations ?
]<application-rampe>

#manipulation(titre: "Démarrage en douceur")[
    Écrire un programme qui accélère progressivement le moteur jusqu'à sa vitesse maximale en #quan[3 s], maintient cette vitesse pendant #quan[3 s] puis le décélère jusqu'à l'arrêt en #quan[3 s].
]<manipulation-rampe>

#évaluation(
    appel-prof: true,
    barème: (
        ([@application-duty], 3),
        ([Programmation de la MLI intégrée], 3),
        ([Interprétation du seuil de démarrage], 2),
        ([Programmation de la rampe], 2),
    ),
)[
    Présentation des manipulations avec MLI intégrée.
]

// #évaluation(
//     appel-prof: true,
//     barème: (
//         ([MLI intégrée à la carte utilisée], 2),
//         ([incrément et période de mise à jour cohérents], 2),
//         ([durées des trois phases respectées], 2),
//         ([`duty` reste entre 0 et 1023], 2),
//         ([la MLI est arrêtée à la fin (`deinit`)], 2),
//     ),
// )[
//     Le binôme exécute son programme de la @manipulation-rampe et le commente.
// ]

= Ondulation du courant

#application(titre: "Mesure du courant")[
    Proposer un montage permettant de mesurer le courant dans le moteur avec l'oscilloscope.
]<application-mesure-courant>

#manipulation(titre: "Fréquence de la MLI")[
    Mesurer l'ondulation du courant dans le moteur avec un rapport cyclique restant fixé à #quan[50 %] et en faisant varier la fréquence de la MLI intégrée à la carte entre #quan[50 Hz] et #quan[20 kHz]. Qu'observe-t-on ? Qu'entend-on ?
]

#évaluation(
    appel-prof: true,
    barème: (
        ([Montage correct], 2),
        ([Masse prise en compte], 2),
        ([Mesure de l'ondulation], 2),
        ([Incertitude sur l'ondulation], 2),
        ([Interprétation du son], 2),
    ),
)[
    Présentation de la mesure de l'ondulation du courant.
]

#show: appendix

= Utilisation de Thonny avec l'ESP32<annexe-thonny>

Thonny est un environnement de développement intégré (IDE) pour le langage Python. On peut l'utiliser pour écrire et exécuter du code Python sur l'ordinateur sur lequel il est installé (comme Spyder par exemple) mais aussi sur un microcontrôleur sur lequel MicroPython est installé.

Pour utiliser Thonny avec l'ESP32, il faut d'abord connecter le microcontrôleur à l'ordinateur via un câble USB. Ensuite, dans Thonny, ouvrir Tools #sym.arrow Options #sym.arrow Interpreter et sélectionner "MicroPython (ESP32)" comme interpréteur. Il faut également choisir le port série correspondant à l'ESP32 ("UART Bridge Controller"). Après validation, la console affiche la version de MicroPython installée sur le microcontrôleur.

Le bouton "Stop" de Thonny (ou Ctrl+C dans la console) interrompt un programme en cours, en particulier une boucle infinie. La MLI intégrée à la carte continue cependant jusqu'à l'appel de `pwm.deinit()` : le moteur peut donc continuer à tourner après l'arrêt du programme.

= Documentation des composants<annexe-documentation>

#grid(
    columns: 2,
    [
        Documentation du transistor IRLZ34N :
        #lien("https://www.infineon.com/dgdl/irlz34npbf.pdf?fileId=5546d462533600a40153567206892720")
    ],
    [
        Documentation de la diode BYW80-200 :
        #lien("https://www.onsemi.com/pdf/datasheet/byw80-d.pdf")
    ],
)

= Fonctions MicroPython utiles dans ce TP<annexe-fonctions-python>

#cheatsheet-python(
    colonnes: 1,
    (
        "Pin",
        "PWM",
        "time.sleep",
        "time.sleep_ms",
    ),
)
