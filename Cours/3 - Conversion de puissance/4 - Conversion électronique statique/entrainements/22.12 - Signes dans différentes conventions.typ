#import "@local/prepa:0.1.1": *
#import "schémas.typ": interrupteur

#show: entrainement.with(
    numéro: "22.12",
    titre: "Signes dans différentes conventions",
    durée: 2,
)

Dans chacun des cas, indiquer l'ensemble des valeurs que peuvent prendre $u$ et $i$.

#set par(justify: false)
#let cas(schéma, réponse, corrigé, légende: none) = question(réponse: réponse)[
    #légende

    #align(center, schéma)
][#corrigé]
#grid(
    columns: (1fr,) * 4,
    column-gutter: 0.8em,
    cas(interrupteur("diode", u: "droite"))[$i in RR_+$ et $u in RR_+$][
        On pose $u' = -u$ pour avoir une diode en convention directe. On a $i >= 0$ et #box($u' <= 0$), donc $i in RR_+$ et $u in RR_+$.
    ],
    cas(interrupteur("bidirectionnel", u: "droite"))[$i in RR$ et $u in RR_-$][
        On pose $u' = -u$ pour avoir un interrupteur bidirectionnel en convention directe. On a $u' >= 0$ et $i$ de signe quelconque, donc $i in RR$ et $u in RR_-$.
    ],
    cas(interrupteur("transistor", u: "droite", i: "gauche"), légende: [transistor bloqué])[$i in {0}$ et $u in RR_-$][
        On pose $u' = -u$ et $i' = -i$ pour avoir un transistor en convention directe. Il est bloqué : $i' = 0$ et $u' >= 0$, donc $i in {0}$ et $u in RR_-$.
    ],
    cas(interrupteur("bidirectionnel", u: "droite"), légende: [transistor passant])[$i in RR$ et $u in {0}$][
        Le transistor est passant, donc $u' = -u = 0$. Le courant peut passer dans les deux sens : $i in RR$ et $u in {0}$.
    ],
)
