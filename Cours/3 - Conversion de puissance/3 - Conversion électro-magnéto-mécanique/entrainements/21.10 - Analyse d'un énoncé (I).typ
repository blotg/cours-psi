#import "@local/prepa:0.1.1": *
#import "schémas.typ": induit

// Cahier : « E_em et E_cem = −E_em ». C'est vrai pour une même orientation du
// courant ; sur les deux schémas du rappel, le courant change d'orientation et les
// tensions gardent la leur : on y a alors E_em = E_cem = Φ₀Ω, comme dans le cours.
#show: entrainement.with(
    numéro: "21.10",
    titre: "Analyse d'un énoncé (I)",
    durée: 1,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    // Cahier : « le courant est lié au couple par i = Φ₀Γ » ; c'est Γ = Φ₀ i, que
    // le corrigé de 21.12 utilise bien.
    [
        *Rappels.* Le modèle équivalent de l'induit d'une machine synchrone (_i.e._ un de ses circuits statoriques) et celui d'une machine à courant continu (_i.e._ son circuit rotorique) sont rappelés ci-contre.

        Pour une machine synchrone, $E_"em"$ et $E_"cem"$ sont sinusoïdaux tandis que, pour une machine à courant continu, ils sont continus. Pour une machine à courant continu, le couple est lié au courant par $Gamma = Phi_0 i$ et la tension à la vitesse angulaire par $E_"cem" = Phi_0 Omega$ où $Phi_0$ est une constante appelée _constante de couplage_.
    ],
    grid(
        columns: 2,
        column-gutter: 0.8em,
        row-gutter: 0.5em,
        align: center,
        induit(i: $i$, u: $u$), induit(source: none, u-gauche: $u$, charge: "source", i: $i$, u: $E_"cem"$),
        [Fonctionnement générateur], [Fonctionnement moteur],
    ),
)

Dans les schémas suivants, la tension aux bornes de la machine à courant continu est notée $U$ et l'intensité du courant dans l'induit $I$. On note également $r$ la résistance interne, $E_"em"$ la force électromotrice, $E_"cem"$ la force contre-électromotrice et $L$ l'inductance propre de la machine à courant continu étudiée.

Associer chacun des énoncés suivants au circuit électrique correspondant.
#choix(colonnes: 1)[Une lampe modélisée par une résistance $R$ est alimentée par une dynamo, c'est-à-dire une machine à courant continu en fonctionnement générateur.][Un moteur à courant continu est alimenté par un générateur idéal.][L'induit d'une machine à courant continu en fonctionnement générateur est laissé en circuit ouvert.][L'arbre d'une machine à courant continu est entrainé, son induit étant court-circuité.]

#set par(justify: false)
#let cas(schéma, réponse, corrigé) = question(réponse: réponse)[#box(baseline: 100% - 1em, schéma)][#corrigé]
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.6em,
    cas(induit(charge: "fil", u: $U = 0$))[ⓓ][
        Réponse ⓓ. La force électromotrice suggère un fonctionnement générateur. La machine est court-circuitée.
    ],
    cas(induit(i: $I = 0$))[ⓒ][
        Réponse ⓒ. La force électromotrice suggère un fonctionnement générateur. La machine est laissée en circuit ouvert.
    ],
    cas(induit(charge: $R$))[ⓐ][
        Réponse ⓐ. La force électromotrice suggère un fonctionnement générateur. La machine est connectée à un résistor de résistance $R$.
    ],
    cas(induit(source: $U$, charge: "source", u: $E_"cem"$, bobine-avant: true))[ⓑ][
        Réponse ⓑ. La force contre-électromotrice suggère un fonctionnement moteur. La machine est alimentée par une source de tension $U$.
    ],
)
