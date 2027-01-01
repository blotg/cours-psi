#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "6.7",
    titre: "Susceptibilité magnétique et MLHI",
    durée: 2,
)

Pour un milieu linéaire, homogène et isotrope (MLHI), l'aimantation est proportionnelle à l'excitation magnétique : $va(M) = chi_m va(H)$, avec $chi_m$ la *susceptibilité magnétique* du matériau (sans dimension).

On rappelle que $va(B) = mu_0 (va(H) + va(M))$ et que l'énergie potentielle volumique d'interaction $e_p$ entre le MLHI caractérisé par son aimantation $va(M)$ (que l'on peut considérer comme un moment magnétique volumique) et le champ $va(B)$ vaut $e_p = -va(M) dot va(B)$.

#question(réponse: [ⓑ])[
    Quelle est la relation entre $va(B)$ et $va(H)$ ?
    #choix[$va(H) = mu_0 (1 + chi_m) va(B)$][$va(B) = mu_0 (1 + chi_m) va(H)$][$va(B) = chi_m (1 + mu_0) va(H)$][$va(B) = mu_0 chi_m va(H)$]
][
    Réponse ⓑ. $va(B) = mu_0 (va(H) + va(M)) = mu_0 (va(H) + chi_m va(H)) = mu_0 (1 + chi_m) va(H)$.
]

#question(réponse: [$e_p = -chi_m B^2/(mu_0 (1 + chi_m))$])[
    Exprimer $e_p$ en fonction de $chi_m$, $mu_0$ et $B$.
][
    $e_p = -va(M) dot va(B) = -chi_m va(H) dot va(B)$, avec $va(H) = va(B)/(mu_0 (1 + chi_m))$, donc $e_p = -chi_m B^2/(mu_0 (1 + chi_m))$.
]

#question(réponse: [ⓑ])[
    Pour un milieu diamagnétique, on a $chi_m < 0$ et $abs(chi_m) << 1$. Un tel matériau est-il attiré vers les zones :
    #choix[de fort champ magnétique ?][de faible champ magnétique ?]
][
    Réponse ⓑ. Comme $abs(chi_m) << 1$, on a $e_p approx -chi_m B^2/mu_0$. Or $chi_m < 0$, donc l'énergie potentielle d'interaction décroit quand le champ magnétique décroit : les milieux diamagnétiques sont attirés vers les zones de faible champ magnétique.
]
