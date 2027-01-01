#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "18.6",
    titre: "Chaine de rétroaction",
    durée: 1,
)

// A va de u_e vers u_s, B de u_s vers u_e.
#let boucle = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (a, b) = (0.85, 0.4)
    for (y, nom) in ((0.65, $underline(A)$), (-0.65, $underline(B)$)) {
        rect((-a, y - b), (a, y + b), radius: 0.08, stroke: 0.6pt, name: "bloc")
        content((0, y), nom)
    }
    let flèche = (mark: (end: ">", fill: black, scale: 0.8), stroke: 0.6pt)
    line((-a, -0.65), (-1.7, -0.65), (-1.7, 0.65), (-a, 0.65), ..flèche)
    line((a, 0.65), (1.7, 0.65), (1.7, -0.65), (a, -0.65), ..flèche)
    content((-1.8, 0), anchor: "east", $underline(u_"e")$)
    content((1.8, 0), anchor: "west", $underline(u_"s")$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère le montage ci-contre. Pour chaque affirmation, répondre par « vrai » ou « faux ».

        #grid(
            columns: (1fr, 1fr),
            column-gutter: 1em,
            question(réponse: [Vrai])[$underline(u_"s") = underline(A) thin underline(u_"e")$ et $underline(u_"e") = underline(B) thin underline(u_"s")$][
                Vrai : $underline(A)$ a pour entrée $underline(u_"e")$ et pour sortie $underline(u_"s")$, et inversement pour $underline(B)$.
            ],
            question(réponse: [Faux])[$underline(u_"e") = underline(A) thin underline(u_"s")$ et $underline(u_"s") = underline(B) thin underline(u_"e")$][
                Faux : les entrées et les sorties sont échangées.
            ],
        )

        Le critère de Barkhausen correspond à la limite de la convergence et de la divergence des oscillations. On en déduit un gain de boucle $underline(A) thin underline(B)$ qui doit alors être égal à l'unité.
    ],
    boucle,
)

#question(réponse: [ⓑ])[
    Parmi les propositions suivantes, indiquer celle qui est correcte.
    #choix(colonnes: 2)[$abs(underline(A)) abs(underline(B)) = 0$ et $arg(underline(A)) + arg(underline(B)) equiv 0 med [2 pi]$][$abs(underline(A)) abs(underline(B)) = 1$ et $arg(underline(A)) + arg(underline(B)) equiv 0 med [2 pi]$][$abs(underline(A)) abs(underline(B)) = 1$ et $arg(underline(A)) times arg(underline(B)) equiv 0 med [2 pi]$][$abs(underline(A)) abs(underline(B)) = 0$ et $arg(underline(A)) times arg(underline(B)) equiv 0 med [2 pi]$]
][
    Réponse ⓑ. Si le complexe $underline(A) thin underline(B)$ vaut 1, son module vaut 1 et son argument est nul à $2 pi$ près. Le module d'un produit est le produit des modules, et son argument la somme des arguments.
]
