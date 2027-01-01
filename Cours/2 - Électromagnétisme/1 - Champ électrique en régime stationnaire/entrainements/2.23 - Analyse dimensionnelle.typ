#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.23",
    titre: "Analyse dimensionnelle",
    durée: 1,
    lettres: false,
)

#question(réponse: [ⓐ])[
    Laquelle de ces expressions n'est pas homogène à un potentiel électrique $V$ (ou une tension $U$) si $C$ est une capacité de condensateur, $q$ une charge électrique, $T$ une température, $R$ la constante des gaz parfaits, $Na$ la constante d'Avogadro, $E_z$ un champ électrique et $d$ une distance ?
    #choix[$U = C q$][$V = (R T)/(q Na)$][$U = E_z d$]
][
    Réponse ⓐ. La charge d'un condensateur est $q = C U$, donc c'est $q slash C$ qui est homogène à une tension. Dans ⓑ, $R T slash Na$ est une énergie : divisée par une charge, elle est bien homogène à un potentiel. Dans ⓒ, un champ électrique se mesure en #unit("V/m").
]
