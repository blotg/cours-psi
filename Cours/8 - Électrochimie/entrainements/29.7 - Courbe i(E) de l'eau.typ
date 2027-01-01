#import "@local/prepa:0.1.1": *
#import "schémas.typ": branche, cpl, graphe-iE, repère-E, repérage, rond

#show: entrainement.with(
    numéro: "29.7",
    titre: "Courbe $i(E)$ de l'eau",
    durée: 3,
)

// Les murs du solvant : −0,25 V et 1,5 V. 0,2 V par carreau.
#let murs = (
    branche(-0.25, (-0.45, -5), pente: 0.2),
    branche(1.5, (1.7, 5), pente: 0.2),
)
#let courbe-eau = graphe-iE(
    E: (-0.6, 2),
    i: (-5, 5),
    échelle: (4.2, 0.2),
    pas: (0.2, 1),
    noms: ([$E$ (V)], [$i$ (A)]),
    courbes: ((branches: murs, de: -0.6, à: 1.9),),
    dessin: P => {
        import cetz.draw: *
        repère-E(P(-0.25, 0), quan[-0.25 V], côté: "north")
        repère-E(P(1.5, 0), quan[1.5 V])
        content((rel: (-0.1, -0.12), to: P(0, 0)), anchor: "north-east", text(8pt)[0])
        for (p, nom) in ((P(-0.47, -2.6), 1), (P(0.7, -0.8), 2), (P(1.56, 2.6), 3)) { repérage(p, nom) }
    },
)

// Un couple rapide qui coupe l'axe à 0,79 V, puis le palier et le mur de l'eau.
#let courbe-couple = graphe-iE(
    E: (-0.6, 1),
    i: (-5, 5),
    échelle: (4, 0.22),
    pas: (0.2, 1),
    noms: ([$E$ (V)], [$i$ (A)]),
    courbes: ((
        branches: (
            branche(0.79, (0.86, 5), pente: 0.35, exposant: 2.5),
            branche(0.79, (0.72, -5), pente: 0.35, exposant: 2.5, palier: 1.5),
            branche(-0.25, (-0.47, -3.5), exposant: 2.5),
        ),
        de: -0.6,
        à: 0.95,
    ),),
    dessin: P => {
        import cetz.draw: *
        repère-E(P(-0.2, 0), quan[-0.2 V], côté: "north")
        content((rel: (-0.1, -0.12), to: P(0, 0)), anchor: "north-east", text(8pt)[0])
    },
)

Le domaine d'électroactivité est le domaine de potentiel dans lequel il est possible d'étudier des couples rédox. Ce domaine est limité par les deux « murs du solvant » ou « fronts du solvant ». Voici la courbe $i$–$E$ de l'eau obtenue avec des électrodes de platine #ce("Pt").
#align(center, courbe-eau)

#question(réponse: [ⓐ])[
    Que doit-on écrire sur la partie #rond(1) ?
    #choix[$ce("H+") --> ce("H2")$][$ce("Pt") --> ce("Pt^2+")$][$ce("H2O") --> ce("O2")$][pas de réaction]
][
    Réponse ⓐ. Le courant n'est pas nul, donc une réaction a lieu. Il est négatif : c'est une réduction. La seule réduction proposée est celle de #ce("H+") en #ce("H2").
]

#question(réponse: [ⓓ])[
    Que doit-on écrire sur la partie #rond(2) ?
    #choix[$ce("H+") --> ce("H2")$][$ce("Pt") --> ce("Pt^2+")$][palier de diffusion][pas de réaction]
][
    Réponse ⓓ. Le courant est nul, donc il n'y a pas de réaction. Sur un palier de diffusion, une réaction a lieu : le courant est constant, mais non nul.
]

#question(réponse: [ⓒ])[
    Que doit-on écrire sur la partie #rond(3) ?
    #choix[$ce("H+") --> ce("H2")$][palier de diffusion][$ce("H2O") --> ce("O2")$][pas de réaction]
][
    // Cahier : « la seule réduction proposée est H₂O → O₂ ».
    Réponse ⓒ. Le courant est positif : c'est une oxydation. La seule oxydation proposée est celle de #ce("H2O") en #ce("O2").
]

// Cahier : couple « Ag²⁺/Ag, E° = 1,98 V ». Cette valeur est celle du couple Ag²⁺/Ag⁺ ;
// pour Ag²⁺/Ag, ce serait (1,98 + 0,80)/2 = 1,39 V, dans le domaine d'électroactivité.
#question(réponse: [ⓐ et ⓑ])[
    Quels sont les couples que l'on pourrait éventuellement observer dans l'eau dans les conditions de l'expérience ?
    #choix[#cpl("Ag+", "Ag"), $E^circ = #quan[0.80 V]$][#cpl("I2", "I^-"), $E^circ = #quan[0.54 V]$][#cpl("Mg^2+", "Mg"), $E^circ = #quan[-2.37 V]$][#cpl("Ag^2+", "Ag+"), $E^circ = #quan[1.98 V]$]
][
    Réponses ⓐ et ⓑ. On suppose les potentiels voisins des potentiels standard. On ne peut observer que les couples dont le potentiel se trouve entre les murs du solvant, donc entre #quan[-0.25 V] et #quan[1.5 V].
]

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On a placé un des couples précédents dans l'eau et on fait l'acquisition de la courbe ci-contre.

        #question(réponse: [ⓐ])[
            De quel couple s'agit-il ?
            #choix[#cpl("Ag+", "Ag")][#cpl("I2", "I^-")][#cpl("Mg^2+", "Mg")][#cpl("Ag^2+", "Ag+")]
        ][
            Réponse ⓐ. D'après la question précédente, on ne peut pas observer les couples ⓒ et ⓓ. La courbe coupe l'axe vers #quan[0.8 V]. De plus, il n'y a pas de palier de diffusion en oxydation : c'est donc un métal, l'électrode elle-même, qui s'oxyde.
        ]
    ],
    courbe-couple,
)
