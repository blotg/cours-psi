#import "@local/prepa:0.1.1": *
#import "schémas.typ": induit

#show: entrainement.with(
    numéro: "21.11",
    titre: "Analyse d'un énoncé (II)",
    durée: 1,
)

#let (Eem, Ecem, U, I, Z) = (
    $underline(E_"em")$, $underline(E_"cem")$, $underline(U)$, $underline(I)$, $underline(Z)$,
)

La tension aux bornes de la machine synchrone est notée $underline(U)$ et l'intensité du courant dans l'induit $underline(I)$. On note également $r$ la résistance interne, $underline(E_"em")$ la force électromotrice, $underline(E_"cem")$ la force contre-électromotrice et $L$ l'inductance propre de la machine synchrone étudiée.

Associer chacun des énoncés suivants au circuit électrique correspondant.
#choix(colonnes: 1)[Un dipôle d'impédance $underline(Z)$ est alimenté par une machine synchrone en fonctionnement générateur.][Une génératrice synchrone est reliée à une charge résistive $R$.][Un moteur synchrone est alimenté par un générateur idéal.][L'arbre d'une machine synchrone est entrainé, son induit étant laissé en circuit ouvert.][L'induit d'une machine synchrone en fonctionnement générateur est court-circuité.]

#set par(justify: false)
#let cas(schéma, réponse, corrigé) = question(réponse: réponse)[#box(baseline: 100% - 1em, schéma)][#corrigé]
#grid(
    columns: (1fr,) * 3,
    column-gutter: 0.5em,
    row-gutter: 0.75em,
    cas(induit(source: Eem, charge: Z, i: I, u: U))[ⓐ][
        Réponse ⓐ. La force électromotrice suggère un fonctionnement générateur. La machine est connectée à une impédance $underline(Z)$.
    ],
    cas(induit(source: Eem, i: $underline(I) = 0$, u: U))[ⓓ][
        Réponse ⓓ. La force électromotrice suggère un fonctionnement générateur. La machine n'est connectée à rien (circuit ouvert) et le courant est nul.
    ],
    cas(induit(source: U, charge: "source", i: I, u: Ecem, bobine-avant: true))[ⓒ][
        Réponse ⓒ. La force contre-électromotrice suggère un fonctionnement moteur. La machine est connectée à une source de tension $underline(U)$.
    ],
    cas(induit(source: Eem, charge: "fil", i: I, u: $underline(U) = 0$))[ⓔ][
        Réponse ⓔ. La force électromotrice suggère un fonctionnement générateur. La machine est court-circuitée.
    ],
    cas(induit(source: Eem, charge: $R$, i: I, u: U))[ⓑ][
        Réponse ⓑ. La force électromotrice suggère un fonctionnement générateur. La machine est connectée à une résistance $R$.
    ],
)
