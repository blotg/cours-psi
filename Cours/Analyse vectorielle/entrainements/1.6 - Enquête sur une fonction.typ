#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.6",
    titre: "Enquête sur une fonction",
    durée: 3,
)

On considère une fonction $f(x, y, z)$ inconnue telle que $grad (f) = 2 x y ex + x^2 ey + a^2 ez$.

#question(réponse: [ⓐ])[
    Quelle est l'unique relation valable ?
    #choix[$pdv(f(x, y, z), x) = 2 x y$][$pdv(f(x, y, z), z) = x^2$][$pdv(f(x, y, z), x) = y$]
][
    Réponse ⓐ. On identifie l'expression donnée à $grad (f) = pdv(f, x) ex + pdv(f, y) ey + pdv(f, z) ez$ : on trouve $pdv(f, x) = 2 x y$, $pdv(f, y) = x^2$ et $pdv(f, z) = a^2$.
]

#question(réponse: [ⓑ])[
    Quelle primitive est solution de la réponse précédente ?
    #choix[$f(x, y, z) = x y^2 + g(x, y)$][$f(x, y, z) = x^2 y + g(y, z)$][$f(x, y, z) = x^2 y + y x^2$]
][
    Réponse ⓑ. On intègre $pdv(f, x) = 2 x y$ par rapport à $x$. La « constante » d'intégration ne dépend pas de $x$, mais elle peut dépendre de $y$ et de $z$ : on la note $g(y, z)$.
]

#question(réponse: [ⓐ])[
    Que vérifie la dérivée partielle par rapport à $y$ de la réponse précédente ?
    #choix[$pdv(g, y) = 0$][$pdv(g, y) = x^2$][$pdv(g, y) = 1$]
][
    Réponse ⓐ. On dérive $f = x^2 y + g(y, z)$ : $pdv(f, y) = x^2 + pdv(g, y)$. Or $pdv(f, y) = x^2$ d'après l'énoncé, donc $pdv(g, y) = 0$.
]

#question(réponse: [ⓑ])[
    En s'appuyant sur les réponses précédentes, quelle est la bonne expression de $g$ ?
    #choix[$g = a^2 y + "cste"$][$g = a^2 z + "cste"$][$g = a^2 + "cste"$]
][
    Réponse ⓑ. Comme $pdv(g, y) = 0$, $g$ ne dépend que de $z$. De plus, $pdv(f, z) = pdv(g, z)$, et $pdv(f, z) = a^2$ d'après l'énoncé, donc $g = a^2 z + "cste"$.
]

#question(réponse: [ⓐ])[
    Quelle est l'expression de la fonction $f(x, y, z)$ telle que $f(0, 0, 0) = 0$ ?
    #choix[$f = x^2 y + a^2 z$][$f = y^2 z + a^2 x$][$f = x^2 z + a^2 y$]
][
    Réponse ⓐ. On a $f = x^2 y + a^2 z + "cste"$, et $f(0, 0, 0) = "cste" = 0$.
]
