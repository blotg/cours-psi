#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "21.13",
    titre: "Analyse d'un énoncé (III)",
    durée: 1,
)

#let (Eem, Ecem, U, I) = ($underline(E_"em")$, $underline(E_"cem")$, $underline(U)$, $underline(I)$)

// Diagramme de Fresnel de la loi des mailles : `tension` + rI + jLωI = `somme`.
// `V` est le vecteur `tension`, (0, 0) quand elle est nulle ; rI est horizontal.
#let fresnel(V: (0, 0), tension: none, somme: Eem) = canvas(length: 0.8cm, {
    import cetz.draw: *
    let (RI, XI) = (0.9, 1.75)
    let vecteur(a, b) = line(a, b, stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.6))
    let A = (V.at(0) + RI, V.at(1))
    let B = (A.at(0), A.at(1) + XI)
    if tension != none {
        vecteur((0, 0), V)
        content((V.at(0) / 2 + if V.at(1) > 0 { 0.25 } else { 0 }, V.at(1) / 2 - 0.05), anchor: "north", padding: 0.1, tension)
    }
    vecteur(V, A)
    vecteur(A, B)
    vecteur((0, 0), B)
    line((rel: (-0.2, 0), to: A), (rel: (-0.2, 0.2), to: A), (rel: (0, 0.2), to: A), stroke: 0.5pt)
    content((V.at(0) + RI / 2 + 0.05, V.at(1) - 0.05), anchor: "north", padding: 0.08, $r underline(I)$)
    content((B.at(0) + 0.05, A.at(1) + XI / 2), anchor: "west", padding: 0.13, $j L omega underline(I)$)
    content((B.at(0) / 2 - 0.05, B.at(1) / 2 + 0.1), anchor: "south-east", padding: 0.02, somme)
})

// Courant nul : les deux tensions sont égales.
#let fresnel-ouvert = canvas(length: 0.8cm, {
    import cetz.draw: *
    let V = (1.9, 1.1)
    for d in (0.03, -0.03) {
        line((-d / 2, d), (V.at(0) - d / 2, V.at(1) + d), stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.6))
    }
    content((0.85, 0.7), anchor: "south-east", padding: 0.02, Eem)
    content((1.05, 0.45), anchor: "north-west", padding: 0.02, U)
})

La tension aux bornes de la machine synchrone est notée $underline(U)$ et l'intensité du courant dans l'induit $underline(I)$. On note également $r$ la résistance interne, $underline(E_"em")$ la force électromotrice, $underline(E_"cem")$ la force contre-électromotrice et $L$ l'inductance propre de la machine synchrone étudiée.

Associer chacun des énoncés suivants au diagramme de Fresnel correspondant.
#choix(colonnes: 1)[Un dipôle d'impédance quelconque est alimenté par une machine synchrone en fonctionnement générateur.][Une génératrice synchrone est reliée à une charge résistive $R$.][Un moteur synchrone est alimenté par un générateur idéal.][L'arbre d'une machine synchrone est entrainé, son induit étant laissé en circuit ouvert.][L'induit d'une machine synchrone en fonctionnement générateur est court-circuité.]

#set par(justify: false)
#let cas(schéma, réponse, corrigé) = question(réponse: réponse)[#box(baseline: 100% - 1em, schéma)][#corrigé]
#grid(
    columns: (0.8fr, 1.15fr, 1.05fr, 0.8fr, 1.05fr),
    column-gutter: 0.5em,
    cas(fresnel-ouvert)[ⓓ][
        Réponse ⓓ. La loi des mailles s'écrit $#Eem = #U + r #I + j L omega #I$, soit $#Eem = #U$ car $#I = 0$.
    ],
    cas(fresnel(V: (1.75, 0), tension: U))[ⓑ][
        Réponse ⓑ. $#Eem = #U + r #I + j L omega #I$. De plus $#U = R #I$, donc $#U$ et $#I$ sont colinéaires.
    ],
    cas(fresnel(V: (1.5, 0.87), tension: U))[ⓐ][
        Réponse ⓐ. $#Eem = #U + r #I + j L omega #I$, avec $#U$ et $#I$ déphasés.
    ],
    cas(fresnel())[ⓔ][
        Réponse ⓔ. $#U = 0$, donc $#Eem = r #I + j L omega #I$.
    ],
    cas(fresnel(V: (1.5, 0.87), tension: Ecem, somme: U))[ⓒ][
        // Cahier : E_em au lieu de E_cem dans les deux égalités.
        Réponse ⓒ. La loi des mailles s'écrit $#U = #Ecem + r #I + j L omega #I$.
    ],
)
