#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.1",
    titre: "Quelle écriture pour le gradient ?",
    durée: 1,
    lettres: false,
)

Le gradient est un opérateur vectoriel qui s'applique à des fonctions scalaires. Pour un système de coordonnées cartésiennes $(x, y, z)$ décrivant l'espace, la définition du gradient d'une fonction $f(x, y, z)$ est :
$ grad (f) = va(nabla)(f) = vec(gap: #0.5em, pdv(f, x), pdv(f, y), pdv(f, z)) = pdv(f, x) ex + pdv(f, y) ey + pdv(f, z) ez $

#question(réponse: [ⓓ])[
    On considère la fonction $V(x, y, z) = x y z$. Quelle est la bonne expression du gradient de $V$ ?
    #set math.vec(gap: 0.3em)
    #set par(leading: 0.2em)
    #choix[$nabla (V) = z y ex + z x ey + y x ez$][$upright("grad")(va(V)) = vec(y z, x z, y z)$][$grad (V) = z y ey + z x ex + y x ez$][$va(nabla)(V) = vec(y z, x z, x y)$]
][
    // Cahier : le membre de droite de ⓑ est dit correct ; sa troisième composante est yz au lieu de xy.
    Réponse ⓓ. On calcule $pdv(V, x) = y z$, $pdv(V, y) = x z$ et $pdv(V, z) = x y$ : cela exclut ⓑ, dont la troisième composante est fausse, et ⓒ, où deux composantes sont échangées.

    Le gradient est un vecteur : l'opérateur doit porter une flèche, ce qui exclut ⓐ et ⓑ. Il s'applique à un champ scalaire, qui n'en porte pas : c'est une autre raison d'exclure ⓑ.
]
