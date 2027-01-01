#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "1.4",
    titre: "La bonne formule",
    durée: 1,
    lettres: false,
)

On introduit deux systèmes de coordonnées pour décrire un plan : des coordonnées cartésiennes $(x_1, x_2)$ et des coordonnées polaires $(rho, alpha)$.

#question(réponse: [ⓐ])[
    Parmi les formules suivantes de gradient à deux dimensions d'une fonction scalaire $g$ du plan, identifier la seule écriture valable :
    #let (e1, e2, eρ, eα) = ($va(e_x_1)$, $va(e_x_2)$, $va(e_rho)$, $va(e_alpha)$)
    #set par(leading: 0.1em)
    #choix(colonnes: 2)[$grad (g(x_1, x_2)) = pdv(g, x_1) e1 + pdv(g, x_2) e2$][$va(nabla) g(x_1, x_2) = pdv(g, x_2) e1 + pdv(g, x_1) e1$][$grad (g(r, alpha)) = pdv(g, rho) eρ + 1/r pdv(g, rho) eα$][$va(nabla) dot g(r, rho) = pdv(g, rho) eρ + 1/rho pdv(g, alpha) eα$]
][
    Réponse ⓐ. Le gradient d'une fonction scalaire ne fait pas intervenir de produit scalaire, ce qui exclut ⓓ. Le couple de variables $(r, alpha)$ de ⓒ ne correspond à aucun des deux systèmes de coordonnées. Dans ⓑ, chaque dérivée partielle doit multiplier le vecteur de base de sa propre variable.
]
