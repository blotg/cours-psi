#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.11",
    titre: "Déphasage",
    durée: 1,
)

// Cahier : « le retard de phase ». Avec la convention exp(jωt) de la fiche,
// a = jb est en avance de π/2 sur b.
Dans chaque cas, déterminer l'avance de phase de $underline(a)$ par rapport à $underline(b)$.
#choix[$0$][$pi$][$pi/2$][$pi/4$]

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [ⓐ])[$underline(a) = 2 underline(b)$][
        Réponse ⓐ. Le coefficient de proportionnalité est un réel positif : #box[$2 = 2 e^(0 j)$].
    ],
    question(réponse: [ⓒ])[$underline(a) = j underline(b)$][
        Réponse ⓒ. Le coefficient est un imaginaire pur : #box[$j = e^(j pi\/2)$].
    ],
    question(réponse: [ⓓ])[$underline(a) = (1 + j) underline(b)$][
        Réponse ⓓ, car #box[$1 + j = sqrt(2) e^(j pi\/4)$].
    ],
    question(réponse: [ⓑ])[$underline(a) = -5 underline(b)$][
        Réponse ⓑ. Le coefficient est un réel négatif : #box[$-5 = 5 e^(j pi)$].
    ],
)
