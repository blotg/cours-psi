#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "28.13",
    titre: "Identifier un état standard de référence",
    durée: 1,
    lettres: false,
)

#question(réponse: [ⓐ, ⓒ, ⓔ et ⓕ])[
    Parmi les corps ci-dessous, quels sont les corps simples dans leur état standard de référence à #quan[298 K] ?
    #choix[#ce("O2(g)")][#ce("H2(l)")][#ce("N2(g)")][#ce("Fe(l)")][#ce("C(s)")][#ce("I2(s)")][#ce("CO2(g)")][#ce("H2O(g)")]
][
    Réponses ⓐ, ⓒ, ⓔ et ⓕ. Un corps simple n'est constitué que d'un type d'atome : c'est le cas de tous ces corps, sauf #ce("CO2(g)") et #ce("H2O(g)"). L'état standard de référence d'un élément est son corps simple dans l'état physique le plus stable à la température considérée et à la pression standard. À #quan[298 K], le dihydrogène est gazeux et le fer est solide, ce qui exclut #ce("H2(l)") et #ce("Fe(l)").
]
