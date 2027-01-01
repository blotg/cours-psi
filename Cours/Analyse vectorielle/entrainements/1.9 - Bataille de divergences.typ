#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.9",
    titre: "Bataille de divergences",
    durée: 1,
    lettres: false,
)

#question(réponse: [ⓑ])[
    Quel est le champ dont la divergence au point $"A"(-1, -1, 1)$ est maximale ?
    #choix[$x^2 ex + y^2 ey + z^2 ez$][$y^2 ex + x^2 ey + z^2 ez$][$z^2 ex + x^2 ey + y^2 ez$][$y^2 ex + x^2 ez + z^2 ey$]
][
    Réponse ⓑ. On calcule chaque divergence au point A :
    - cas ⓐ : $2 x + 2 y + 2 z$ vaut $-2 - 2 + 2 = -2$ ;
    - cas ⓑ : $0 + 0 + 2 z$ vaut $+2$ ;
    - cas ⓒ et ⓓ : aucune composante ne dépend de « sa » coordonnée, la divergence est nulle.
]
