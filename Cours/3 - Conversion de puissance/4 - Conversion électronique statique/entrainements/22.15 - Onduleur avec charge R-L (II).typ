#import "@local/prepa:0.1.1": *
#import "schémas.typ": chronogramme, onduleur-RL

#show: entrainement.with(
    numéro: "22.15",
    titre: "Onduleur avec charge R-L (II)",
    durée: 1,
)

// Les tensions calculées, avec E = 1, L/R = 1 et une demi-période de 2,5 L/R.
// Cahier : u_R y croît sur la première demi-période et |u_L| y augmente, alors
// que u = −E impose un courant décroissant et une tension u_L qui tend vers 0.
// Les deux courbes sont redessinées d'après le circuit ; les réponses ne changent
// pas.
#let demi = 2.5
#let U0 = calc.tanh(demi / 2)
#let instants = range(0, 26).map(k => k / 25 * demi)
#let signe(n) = if calc.even(n) { -1 } else { 1 }
#let u(n, t) = signe(n)
#let u-L(n, t) = signe(n) * (1 + U0) * calc.exp(-t)
#let u-R(n, t) = u(n, t) - u-L(n, t)
#let graphe(f) = box(baseline: 50%, chronogramme(
    none,
    // Trois demi-périodes, sans relier les morceaux.
    range(3).map(n => instants.map(t => ((n * demi + t) * 0.4, 0.75 * f(n, t)))),
    fin: 3.9, y: (-1.6, 1.6),
))

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On s'intéresse au circuit ci-contre. Les interrupteurs $K_1$ et $K_3$ (respectivement $K_2$ et $K_4$) sont fermés (respectivement ouverts) entre $0$ et $T/2$ et ouverts (respectivement fermés) entre $T/2$ et $T$. La tension $E$ est continue positive.

        Associer les tensions $u_R$, $u$ et $u_L$ aux courbes ci-dessous.
        #choix(graphe(u-R), graphe(u-L), graphe(u))
    ],
    onduleur-RL,
)

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [ⓐ])[$u_R$][
        Réponse ⓐ. Le courant traversant une bobine est continu, donc $u_R = R i$ l'est également.
    ],
    question(réponse: [ⓒ])[$u$][
        Réponse ⓒ. La tension $u$ est égale soit à $-E$ ($K_1$ et $K_3$ fermés), soit à $E$ ($K_2$ et $K_4$ fermés).
    ],
    question(réponse: [ⓑ])[$u_L$][
        Réponse ⓑ. $u_L = u - u_R$ est discontinue, comme $u$. Entre deux commutations, elle tend vers $0$.
    ],
)
