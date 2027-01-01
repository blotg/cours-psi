#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "18.3",
    titre: "Type de filtre",
    durée: 1,
)

// Cahier : « Seul le filtre passe-bande peut être utilisé », ce qui est faux :
// un oscillateur à déphasage utilise un filtre passe-haut ou passe-bas d'ordre 3.
#question(réponse: [ⓒ])[
    Pour réaliser un oscillateur quasi sinusoïdal, quel filtre faut-il utiliser préférentiellement ?
    #choix(colonnes: 3)[passe-haut][passe-bas][passe-bande][coupe-bande][peu importe][aucun ne convient]
][
    Réponse ⓒ. Le filtre passe-bande sélectionne les fréquences proches de sa fréquence caractéristique : il atténue les harmoniques, et le signal est presque sinusoïdal.
]

#question(réponse: [ⓔ])[
    Avec l'aide de quel autre montage ce filtre doit-il être bouclé ?
    #choix(colonnes: 3)[comparateur à hystérésis][passe-bas][passe-bande][filtre passe-haut][amplificateur][aucun ne convient]
][
    Réponse ⓔ. Le filtre passe-bande atténue, donc il faut amplifier le signal pour compenser.
]
