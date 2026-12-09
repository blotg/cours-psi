#import "@local/prepa:0.1.1": *

#show: TP.with(
    titre: "Relais et Modulation de Largeur d'Impulsion",
    // taille: 10.5pt,
    // compact: true,
)

// Broches de l'ESP32 reliées aux trois anodes de la LED.
#let broche-rouge = 25
#let broche-vert = 26
#let broche-bleu = 27

#matériel(
    groupe: (
        [Oscilloscope et GBF],
        [Relais],
        [Microcontrôleur ESP32 et câble USB],
        [LED RVB à cathode commune et platine de prototypage],
    ),
)

#préparatoire()[
    Lire l'énoncé du TP et ses annexes et effectuer l'@application-relais, l'@application-synthese-additive, l'@application-mli-main, l'@application-duty.
]

#compte-rendu()


= Introduction

Dans ce TP, on observe d'abord le fonctionnement d'un relais puis on expérimente la *modulation de largeur d'impulsion* (MLI, ou PWM pour _pulse width modulation_) sur une DEL (ou LED pour _light emitting diode_).

_*Les sorties de l'ESP32 délivrent au plus #quan[3.3 V] et quelques dizaines de milliampères. On ne branche rien d'autre que la LED sur la carte.*_

= Un interrupteur commandé : le relais

Un relais est un interrupteur commandé électriquement. Une bobine, parcourue par un courant, crée un champ magnétique qui attire une lame métallique : celle-ci bascule et ferme un contact. Lorsque le courant cesse, un ressort ramène la lame à sa position de repos.

Le relais sépare ainsi deux circuits, sans contact électrique entre eux :
- le *circuit de commande*, qui alimente la bobine ;
- le *circuit de puissance*, qui passe par le contact entre la borne commune (COM) et l'une des deux autres bornes : NO (_normally open_, ouvert au repos) ou NC (_normally closed_, fermé au repos).

#manipulation(titre: "Observation du relais")[
    Régler le GBF pour qu'il délivre un signal créneau entre #quan[0 V] et #quan[10 V], de fréquence #quan[0.5 Hz], et alimenter la bobine du relais avec ce signal. Qu'observe-t-on ?
]<manipulation-observation-relais>

#application(titre: "Schématisation du relais")[
    Schématiser le relais en identifiant la partie mobile, la partie fixe, la bobine, l'entrefer et la liaison pivot.
]<application-relais>

= Contrôle d'une LED RVB avec l'ESP32

Une LED RVB (rouge, vert, bleu) réunit dans un même boitier trois LED, une de chaque couleur. Dans une LED à cathode commune, les trois cathodes sont reliées entre elles, à la masse de la carte, et chaque anode est reliée à une sortie de la carte.

On se place dans la peau d'un concepteur d'objet lumineux (bougie de Noël, ...).

#figure(
    circuit({
        import zap: *
        import cetz.draw: *
        set-style(padding: .3em)
        // Boitier de la LED, vu de côté, pattes vers la droite : la plus
        // longue est la cathode commune, la deuxième en partant du haut.
        let xc = -4.9
        let (yh, yb) = (-0.5, -2.9)
        merge-path(fill: gray.lighten(80%), {
            line((xc, yh), (xc - 1, yh))
            arc((xc - 1, yh), start: 90deg, stop: 270deg, radius: (yh - yb) / 2, anchor: "start")
            line((xc - 1, yb), (xc, yb), (xc, yh))
        })
        rect((xc, yh - .15 + .3), (xc + .2, yb + .15 - .3), fill: gray.lighten(60%))
        for (i, (longueur, texte)) in (
            (1.0, [anode rouge]),
            (1.6, [cathode commune]),
            (1.0, [anode verte]),
            (1.0, [anode bleue]),
        ).enumerate() {
            let y = yh - .3 - .6 * i
            line((xc + .2, y), (xc + .2 + longueur, y), stroke: 1.2pt + gray.darken(30%))
            content((xc + .2 + longueur, y), texte, anchor: "west", padding: .15em)
        }
        for (i, (couleur, broche)) in (
            ("rouge", broche-rouge),
            ("vert", broche-vert),
            ("bleu", broche-bleu),
        ).enumerate() {
            let y = -1.6 * i
            content((2.5, y), [broche #broche], anchor: "east", padding: .3em)
            led("d" + str(i), (2.6, y), (5, y), label: (content: couleur, anchor: "south"), scale: .8)
            wire((5, y), (6, y))
        }
        wire((6, 0), (6, -3.9))
        frame("G", (6, -3.9))
    }),
    caption: [LED RVB à cathode commune branchée sur l'ESP32.],
)

== Couleurs individuelles

Une sortie de l'ESP32 se comporte comme un interrupteur électronique : à l'état haut, elle impose #quan[3.3 V] ; à l'état bas, #quan[0 V].

#manipulation(titre: "Prise en main")[
    Brancher la carte à l'ordinateur et la connecter à Thonny (cf. @annexe-thonny).

    Écrire un programme qui allume la LED en rouge pendant #quan[1 s], puis en vert pendant #quan[1 s], puis en bleu pendant #quan[1 s], et enfin l'éteint.
]

== Synthèse additive

L'œil possède trois sortes de cônes, sensibles respectivement au rouge, au vert et au bleu. En superposant des lumières rouge, verte et bleue d'intensités choisies, on crée donc l'illusion d'autres couleurs : c'est la *synthèse additive*, qu'utilisent aussi les écrans.

#application(titre: "Couleurs accessibles en tout ou rien")[
    Combien de couleurs peut-on obtenir en allumant ou éteignant complètement chaque broche de la LED ? Quelles sont-elles ?
]<application-synthese-additive>

#manipulation(titre: "Arc-en-ciel en tout ou rien")[
    Écrire un programme qui parcourt les différentes couleurs et les affiche dans la console. La LED doit rester allumée dans la couleur correspondante pendant #quan[1 s] avant de passer à la suivante.

    On pourra définir un dictionnaire `couleurs` dont les clés sont les noms des couleurs et les valeurs le triplet de l'état des broches correspondant :
    ```python
    couleurs = {
        "rouge": (1, 0, 0),
        "violet": (1, 0, 1),
        ...
    }
    ```
]

== Modulation de largeur d'impulsion programmée

Pour obtenir davantage de couleurs, il faut allumer certaines broches à une intensité intermédiaire, en utilisant la MLI.

#application(titre: "MLI à la main")[
    Pour une période $T = #quan[10 ms]$ et un rapport cyclique $alpha = #num[0.2]$, combien de temps la sortie reste-t-elle à l'état haut ? à l'état bas ?

    Écrire une boucle infinie qui réalise cette MLI sur la LED rouge : chaque tour de boucle dure une période.
]<application-mli-main>

#manipulation(titre: "MLI à la main")[
    Allumer la LED rouge à #quan[20 %] de sa luminosité maximale en programmant la MLI à la main, avec $T = #quan[10 ms]$.

    Observer la tension de la broche #broche-rouge à l'oscilloscope (masse de l'oscilloscope sur une broche GND de la carte), et mesurer la période et le rapport cyclique.

    Augmenter progressivement la période. À partir de quelle période le clignotement devient-il visible ?
]<manipulation-mli-main>

#manipulation(titre: "Orange")[
    Afficher de l'orange (rouge à #quan[100 %] et vert à #quan[50 %]) en programmant la MLI à la main.
]

== Modulation de largeur d'impulsion intégrée à la carte

L'ESP32 sait produire lui-même des signaux MLI : une fois réglés, ils sont produits par un circuit de la carte, indépendamment du programme. Ils se règlent avec la classe `PWM` (cf. @annexe-fonctions-python).

#application(titre: "Rapport cyclique")[
    Quel entier faut-il passer à `duty` pour un rapport cyclique de #quan[20 %] ?
]<application-duty>

#manipulation(titre: "MLI intégrée")[
    Reprendre la @manipulation-mli-main avec la MLI intégrée à la carte, à #quan[1 kHz].
]<manipulation-mli-intégrée>

Les bougies électroniques reproduisent le scintillement d'une flamme en variant aléatoirement l'intensité de la lumière.

#manipulation(titre: "Bougie électronique")[
    Réaliser une bougie électronique avec l'algorithme suivant :
    - tirer un rapport cyclique aléatoire entre #quan[20 %] et #quan[100 %]
    - faire évoluer le rapport cyclique vers la valeur tirée, en augmentant ou diminuant de #quan[1 %] toutes les #quan[10 ms].
]<manipulation-mli-bougie>

#manipulation(titre: "Arc-en-ciel")[
    Faire parcourir à la LED les couleurs de l'arc-en-ciel. Le parcours total doit durer une dizaine de secondes, comme sur la vidéo ci-dessous.

    #lien("https://www.youtube.com/watch?v=RtC3EvTxwsg")

    #let composante(θ) = calc.clamp(calc.abs(calc.rem-euclid(θ, 360) - 180) / 60 - 1, 0, 1)

    #figure(
        canvas(length: 1cm, {
            import cetz.draw: *
            let ex = 1 / 36 // cm par degré
            let hauteur = 0.9
            let écart = 1.5
            // Bande des teintes
            rect(
                (0, 0.5),
                (360 * ex, 0.9),
                stroke: none,
                fill: gradient.linear(
                    rgb(255, 0, 0),
                    rgb(255, 255, 0),
                    rgb(0, 255, 0),
                    rgb(0, 255, 255),
                    rgb(0, 0, 255),
                    rgb(255, 0, 255),
                    rgb(255, 0, 0),
                    space: rgb,
                ),
            )
            for (i, (nom, décalage, teinte)) in (
                ($r$, 0, rgb("#c0392b")),
                ($v$, 120, rgb("#27ae60")),
                ($b$, 240, rgb("#2471a3")),
            ).enumerate() {
                let y0 = -écart * (i + 1)
                line((0, y0), (360 * ex + 0.4, y0), mark: (end: "stealth"), stroke: 0.5pt)
                line((0, y0), (0, y0 + hauteur + 0.3), mark: (end: "stealth"), stroke: 0.5pt)
                content((0, y0 + hauteur), $1$, anchor: "east", padding: .15)
                content((0, y0), $0$, anchor: "east", padding: .15)
                content((-0.6, y0 + hauteur / 2), nom, anchor: "east")
                line(
                    ..range(0, 361, step: 30).map(θ => (θ * ex, y0 + hauteur * composante(θ - décalage))),
                    stroke: 1.5pt + teinte,
                )
                for θ in range(60, 360, step: 60) {
                    line((θ * ex, y0), (θ * ex, y0 + hauteur), stroke: (
                        paint: luma(60%),
                        thickness: 0.4pt,
                        dash: "dotted",
                    ))
                }
            }
        }),
    )
]

#show: appendix

= Utilisation de Thonny avec l'ESP32<annexe-thonny>

Thonny est un environnement de développement intégré (IDE) pour le langage Python. On peut l'utiliser pour écrire et exécuter du code Python sur l'ordinateur sur lequel il est installé (comme Spyder par exemple) mais aussi sur un microcontrôleur sur lequel MicroPython est installé.

Pour utiliser Thonny avec l'ESP32, il faut d'abord connecter le microcontrôleur à l'ordinateur via un câble USB. Ensuite, dans Thonny, ouvrir Tools #sym.arrow Options #sym.arrow Interpreter et sélectionner "MicroPython (ESP32)" comme interpréteur. Il faut également choisir le port série correspondant à l'ESP32 ("UART Bridge Controller"). Après validation, la console affiche la version de MicroPython installée sur le microcontrôleur.

Le bouton "Stop" de Thonny (ou Ctrl+C dans la console) interrompt un programme en cours, en particulier une boucle infinie.

Un programme enregistré sur la carte sous le nom `main.py` s'exécute seul à chaque mise sous tension : la bougie peut alors fonctionner sur une batterie USB, sans ordinateur.

= Fonctions MicroPython utiles dans ce TP<annexe-fonctions-python>

#cheatsheet-python(
    colonnes: 1,
    (
        "Pin",
        "PWM",
        "time.sleep",
        "time.sleep_ms",
        "time.sleep_us",
        "random.randint",
        "random.uniform",
    ),
)
