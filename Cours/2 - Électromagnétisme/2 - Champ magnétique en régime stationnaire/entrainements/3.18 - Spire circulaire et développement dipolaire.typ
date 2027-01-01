#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "3.18",
    titre: "Spire circulaire et développement dipolaire",
    durée: 1,
)

Le champ magnétostatique créé en un point $"M"(0, 0, z)$ par un courant d'intensité $I$ parcourant une spire de rayon $R$ et d'axe $(O z)$ est
$ va(B)("M") = (mu_0 I R^2)/(2 (R^2 + z^2)^(3 slash 2)) ez $

#question(réponse: [ⓒ])[
    Quel est le moment magnétique associé à cette source de champ magnétostatique ?
    #choix[$va(cal(M)) = pi R^2 I$][$va(cal(M)) = mu_0 pi R^2 I ez$][$va(cal(M)) = pi R^2 I ez$]
][
    Réponse ⓒ. Une boucle de courant plane, de vecteur surface $va(S)$ et parcourue par un courant d'intensité $I$, a pour moment magnétique $va(cal(M)) = I va(S)$. Ici, $va(S) = pi R^2 ez$.
]

#question(réponse: [$va(B)("M") approx (mu_0 va(cal(M)))/(2 pi z^3)$])[
    Simplifier l'expression du champ magnétostatique dans l'approximation dipolaire $z >> R$.
][
    $R^2 + z^2 approx z^2$, donc
    $ va(B)("M") approx (mu_0 I R^2)/(2 z^3) ez = (mu_0 va(cal(M)))/(2 pi z^3) $
]
