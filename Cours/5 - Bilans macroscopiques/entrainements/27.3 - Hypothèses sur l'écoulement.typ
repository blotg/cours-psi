#import "@local/prepa:0.1.1": *
#import "schémas.typ": réservoir

#show: entrainement.with(
    numéro: "27.3",
    titre: "Hypothèses sur l'écoulement",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Étudions la vidange d'un réservoir rempli d'eau. Le liquide s'écoule par un orifice de section $s$ très inférieure à la section $S$ du réservoir. La hauteur de fluide, comptée à partir de l'orifice de sortie, est notée $h(t)$ à l'instant $t$. À l'instant initial, elle vaut $h_0$. On négligera toute perte de charge.

        Indiquer si les caractéristiques ci-dessous conviennent à la situation.

        #set par(justify: false)
        #grid(
            columns: (1fr, 1fr),
            column-gutter: 1em,
            question(réponse: [Oui])[Écoulement incompressible][
                Oui. Le fluide est un liquide, donc quasiment incompressible : l'écoulement l'est aussi.
            ],
            question(réponse: [Oui])[Écoulement quasi stationnaire][
                Oui. Comme $s << S$, la conservation du débit volumique impose à la surface libre une vitesse très faible devant la vitesse de sortie : le niveau $h(t)$ varie lentement.
            ],
        )
        #grid(
            columns: (1fr, 1fr),
            column-gutter: 1em,
            question(réponse: [Oui])[Écoulement parfait][
                Oui. On néglige toute perte de charge, ce qui revient à dire que l'écoulement est parfait.
            ],
            question(réponse: [Oui])[Fluide homogène][
                Oui. L'eau liquide est une phase condensée, que l'on peut considérer comme incompressible et indilatable : sa masse volumique est uniforme.
            ],
        )
    ],
    réservoir(),
)
