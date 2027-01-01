#import "@local/prepa:0.1.1": *
#import "schémas.typ": cpl

#show: entrainement.with(
    numéro: "31.3",
    titre: "Demi-équations et équation de fonctionnement",
    durée: 1,
)

On considère une pile zinc-argent. Le compartiment de gauche correspond à une lame de zinc plongeant dans une solution de sulfate de zinc ($ce("Zn^2+(aq)") + ce("SO4^2-(aq)")$). Celui de droite correspond à une lame d'argent plongeant dans une solution de nitrate d'argent ($ce("Ag+(aq)") + ce("NO3^-(aq)")$).

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: auto)[Écrire la demi-équation électronique associée au couple #cpl("Zn^2+", "Zn").][
        #ce("Zn^2+ + 2 e^- = Zn")
    ],
    question(réponse: auto)[Écrire la demi-équation électronique associée au couple #cpl("Ag+", "Ag").][
        #ce("Ag+ + e^- = Ag")
    ],
)
#set par(justify: true)

#question(réponse: [$ce("Zn(s)") + 2 thin ce("Ag+(aq)") --> ce("Zn^2+(aq)") + 2 thin ce("Ag(s)")$])[
    Sachant que la réaction électrochimique se fait entre le zinc #ce("Zn(s)") et les ions argent #ce("Ag+(aq)"), écrire l'équation de la réaction d'oxydoréduction ayant lieu dans cette pile.
][
    Le couple #cpl("Zn^2+", "Zn") échange deux électrons, et #cpl("Ag+", "Ag") un seul : on multiplie par deux la seconde demi-équation. Les réactifs sont #ce("Zn") et #ce("Ag+"), donc
    $ ce("Zn(s)") + 2 thin ce("Ag+(aq)") --> ce("Zn^2+(aq)") + 2 thin ce("Ag(s)") $
]

#question(réponse: [ⓐ et ⓓ])[
    Quelles sont les propositions correctes ?
    #choix(colonnes: 2)[L'électrode d'argent s'épaissit.][L'électrode de zinc s'épaissit.][L'électrode d'argent s'amincit.][L'électrode de zinc s'amincit.]
][
    Réponses ⓐ et ⓓ. De l'argent solide se forme et du zinc solide est consommé.
]
