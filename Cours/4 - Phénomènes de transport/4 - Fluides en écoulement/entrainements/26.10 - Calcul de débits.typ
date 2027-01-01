#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.10",
    titre: "Calcul de débits",
    durée: 3,
)

On considère un écoulement laminaire d'un fluide dans une conduite cylindrique de rayon $R$. La conduite est immobile et d'axe $(O z)$. La vitesse vaut $va(v) = v(r) ez$. L'expression générale du débit volumique, à travers une section droite de cette conduite, est :
$ Q_v = integral.double va(v) dot va(dd(S)) $
Nous souhaitons évaluer le débit dans le sens des $z$ croissants.

#question(réponse: [$va(v) dot va(dd(S)) = v(r) dd(S)$])[
    Exprimer $va(v) dot va(dd(S))$ en fonction de $v(r)$ et $dd(S)$.
][
    $va(v) = v(r) ez$ et $va(dd(S)) = dd(S) ez$ sont colinéaires et de même sens, donc $va(v) dot va(dd(S)) = v(r) dd(S)$.
]

Lorsque la situation est invariante par rotation autour de l'axe $(O z)$, il est souvent très efficace de raisonner sur une surface élémentaire qui respecte cette invariance. On choisit donc une surface $dd(S)$ qui correspond à la portion de section droite située entre $r$ et $r + dd(r)$.

#set par(justify: false)
#grid(
    columns: (0.8fr, 1.1fr, 1.25fr),
    column-gutter: 1em,
    question(réponse: [$dd(S) = 2 pi r dd(r)$])[Exprimer $dd(S)$ en fonction de $r$ et de $dd(r)$.][
        C'est une couronne de périmètre $2 pi r$ et d'épaisseur $dd(r)$ : $dd(S) = 2 pi r dd(r)$.
    ],
    question(réponse: [$Q_v = pi R^2 U$])[On suppose que l'écoulement est uniforme : $v(r) = "constante" = U$. Exprimer alors le débit volumique $Q_v$.][
        $ Q_v = integral_0^R U times 2 pi r dd(r) = pi R^2 U $
    ],
    question(réponse: [$Q_v = (pi R^2)/2 v_0$])[On suppose maintenant que l'écoulement vérifie : $v(r) = v_0/R^2 (R^2 - r^2)$. Déterminer alors le débit volumique $Q_v$.][
        $ Q_v & = integral_0^R v_0/R^2 (R^2 - r^2) 2 pi r dd(r) \ & = (2 pi v_0)/R^2 [R^2 r^2/2 - r^4/4]_0^R = (pi R^2)/2 v_0 $
    ],
)
