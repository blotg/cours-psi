#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "3.1",
    titre: "Dimension de densités de courant",
    durée: 1,
)

La dimension d'une intensité électrique est notée I, celle d'un temps T, et celle d'une longueur L.

#question(réponse: [ⓐ et ⓓ])[
    On note $va(j)$ une densité volumique de courant, $va(j_"s")$ une densité surfacique de courant et $I$ l'intensité d'un courant. Quelles sont les relations correctes ?
    #choix[$I = integral.double va(j) dot va(dd(S))$][$va(j) = integral.double I va(dd(S))$][$I = integral.triple va(j) dot va(dd(V))$][$I = integral va(j_"s") dot va(dd(ell))$]
][
    Réponses ⓐ et ⓓ. L'intensité est le flux de $va(j)$ à travers une surface, ou celui de $va(j_"s")$ à travers une ligne tracée sur la nappe de courant.
]

#question(réponse: [ⓓ])[
    Comment s'écrit la dimension de la norme d'une densité volumique de courant $va(j)$ ?
    #choix[$upright("I" dot "L"^(-3))$][$upright("I" dot "T" dot "L"^(-2))$][$upright("I" dot "T" dot "L"^(-3))$][$upright("I" dot "L"^(-2))$]
][
    Réponse ⓓ. On note $j$ la norme de $va(j)$. Comme $I = integral.double va(j) dot va(dd(S))$, on a $upright("I") = [j] times upright("L"^2)$, donc $[j] = upright("I" dot "L"^(-2))$.
]

#question(réponse: [ⓐ])[
    Comment s'écrit la dimension de la norme d'une densité surfacique de courant $va(j_"s")$ ?
    #choix[$upright("I" dot "L"^(-1))$][$upright("I" dot "T" dot "L"^(-1))$][$upright("I" dot "L"^2)$][$upright("I" dot "L"^(-2))$]
][
    Réponse ⓐ. On note $j_"s"$ la norme de $va(j_"s")$. Comme $I = integral va(j_"s") dot va(dd(ell))$, on a $upright("I") = [j_"s"] times upright("L")$, donc $[j_"s"] = upright("I" dot "L"^(-1))$.
]
