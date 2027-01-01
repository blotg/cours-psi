#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.11",
    titre: "Propagation électrique dans un câble coaxial",
    durée: 2,
    sans-calculatrice: true,
)

Un câble coaxial idéal est modélisé par une ligne bifilaire de capacité linéique $Gamma$ et d'inductance linéique $Lambda$.

#question(réponse: [ⓔ])[
    // Cahier : ⓓ « ΛΓ » et ⓕ « ΓΛ » sont la même proposition ; ⓕ est remplacée
    // par 1/(ΓΛ), la seule combinaison qui manquait.
    Identifier l'expression de son impédance caractéristique $Z_c$ par analyse dimensionnelle :
    #choix(colonnes: 8)[$sqrt(Gamma Lambda)$][$Gamma/Lambda$][$sqrt(Gamma/Lambda)$][$Lambda Gamma$][$sqrt(Lambda/Gamma)$][$1/(Gamma Lambda)$][$Lambda/Gamma$][$1/sqrt(Gamma Lambda)$]
][
    Réponse ⓔ. Une impédance a la dimension d'une résistance. On peut par exemple utiliser le facteur de qualité, sans dimension, d'un circuit RLC série : $Q = 1/R sqrt(L/C)$, donc $R$ est homogène à $sqrt(L/C)$, et donc à $sqrt(Lambda/Gamma)$.
]

Le câble est refermé sur une charge d'impédance $underline(Z)$. On note $R = abs((underline(Z) - Z_c)/(underline(Z) + Z_c))^2$ le coefficient de réflexion en puissance d'une onde électrique au point de jonction.

#question(réponse: [$underline(Z) = 0$ ou $underline(Z) -> +infinity$])[
    Donner les expressions possibles de $underline(Z)$ si la charge est purement résistive et si la réflexion de l'onde est totale (auquel cas on a $R = 1$).
][
    $underline(Z)$ est réelle et $|underline(Z) - Z_c| = |underline(Z) + Z_c|$ : le câble est court-circuité ($underline(Z) = 0$) ou en circuit ouvert ($underline(Z) -> +infinity$).
]

#question(réponse: [$underline(Z) = Z_c$])[
    En cas d'adaptation d'impédances ($R = 0$), que vaut $underline(Z)$ ?
][
    $underline(Z) = Z_c$ : toute la puissance électrique est absorbée par la charge.
]

#question(réponse: [$R = 1$])[
    Lorsque la charge est purement réactive ($underline(Z)$ imaginaire pure), que vaut $R$ ?
][
    $R = 1$. En effet, si $underline(Z) = j X$, alors $|j X - Z_c| = |j X + Z_c| = sqrt(X^2 + Z_c^2)$. Un condensateur ou une bobine ne consomme pas de puissance moyenne : l'onde électrique est totalement réfléchie.
]

On note $T$ le coefficient de transmission en puissance.

#question(réponse: [$T = (4 Z Z_c)/(Z + Z_c)^2$])[
    Lorsque la charge est purement résistive ($underline(Z)$ réelle), que vaut $T$ ?
][
    La conservation de la puissance au point de jonction assure que $R + T = 1$, donc
    $ T = 1 - R = ((Z + Z_c)^2 - (Z - Z_c)^2)/(Z + Z_c)^2 = (4 Z Z_c)/(Z + Z_c)^2 $
]
