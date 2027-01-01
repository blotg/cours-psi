#import "@local/prepa:0.1.1": *
#import "schémas.typ": angle, axe, vecteur

#show: entrainement.with(
    numéro: "19.8",
    titre: "Diagramme de Fresnel d'un dipôle inconnu",
    durée: 3,
)

// Quadrillage de 4 carreaux sur 2 ; U se termine en (3,5 ; 2).
#let (Ux, Uy) = (3.5, 2)
#let diagramme = canvas(length: 0.9cm, {
    import cetz.draw: *
    grid((0, 0), (4, 2), step: 0.5, stroke: 0.3pt + luma(80%))
    grid((0, 0), (4, 2), step: 1, stroke: 0.5pt + luma(60%))
    axe((0, 0), longueur: 4.5)
    vecteur((0, 0), (Ux, Uy), $va(U)$, ancre: "south-east", écart: 0.03)
    angle((0, 0), 1.75, 0deg, calc.atan2(Ux, Uy), $phi$, (2, 0.5))
})

#let Z = 100 / 2
#let facteur = Ux / calc.norm(Ux, Uy)
#let R = Z * facteur
#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    [
        On cherche à caractériser une installation industrielle. Parmi les informations dont on dispose, se trouve le diagramme de Fresnel ci-contre décrivant la tension aux bornes de cette installation modélisée par un dipôle d'impédance $underline(Z)$. On l'alimente avec une tension de valeur efficace #quan[100 V] et on mesure une pulsation $omega = #quan[1.0e4 rad/s]$ ainsi qu'une intensité de valeur efficace #quan[2.0 A].

        #question(réponse: [ⓑ])[
            Quelle association le diagramme ci-contre décrit-il ?
            #choix[$R$ et $C$ en série][$R$ et $L$ en série][$L$ et $C$ en série][$R$ et $C$ en parallèle]
        ][
            Réponse ⓑ. L'angle $phi$, de l'intensité vers la tension, est positif : le dipôle est inductif, ce qui élimine ⓐ et ⓓ. Il n'est pas purement réactif, ce qui élimine ⓒ.
        ]
    ],
    diagramme,
)

#set par(justify: false)
#grid(
    columns: (0.9fr, 1.1fr, 1fr, 1.1fr),
    column-gutter: 1.2em,
    question(réponse: [$abs(underline(Z)) = #quan[50 Ω]$])[Calculer le module de l'impédance $underline(Z)$.][
        $abs(underline(Z)) = U_"eff"/I_"eff" = #quan[100 V]/#quan[2.0 A] = #quan[50 Ω]$
    ],
    question(réponse: [$cos(phi) = #num(calc.round(facteur, digits: 2))$])[Mesurer le facteur de puissance du dipôle inconnu en exploitant le diagramme donné ci-dessus.][
        On projette $va(U)$ sur l'horizontale : $cos(phi) = #num(Ux)/sqrt(#num(Ux)^2 + #Uy^2) = #num(calc.round(facteur, digits: 2))$.
    ],
    question(réponse: [$R = #qty(calc.round(R), "Ω")$])[Calculer la résistance de l'association identifiée plus tôt.][
        // Cahier : « cos(φ) = 43 Ω ».
        $cos(phi) = R/abs(underline(Z))$, donc $R = abs(underline(Z)) cos(phi) = #qty(calc.round(R), "Ω")$.
    ],
    question(réponse: [$L = #qty(calc.sqrt(Z * Z - R * R) / 1e4 * 1e3, "mH", chiffres: 2)$])[Calculer l'inductance de la bobine de l'association identifiée plus tôt.][
        $abs(underline(Z)) = sqrt(R^2 + L^2 omega^2)$, donc $L = sqrt(abs(underline(Z))^2 - R^2)/omega = #qty(calc.sqrt(Z * Z - R * R) / 1e4 * 1e3, "mH", chiffres: 2)$.
    ],
)
