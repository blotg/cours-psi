#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "26.9",
    titre: "Analyse du résultat",
    durée: 3,
)

Dans le modèle de l'atmosphère isotherme, la pression varie avec l'altitude $z$ selon la loi $p(z) = p_0 exp(-z/H)$, où #box($H = (R T_0)/(M g) approx #quan[8.4 km]$) et $p_0 = #quan[1e5 Pa]$.

#question(réponse: [$z_0 = #qty(8.4 * calc.ln(2), "km", chiffres: 2)$])[
    À quelle altitude $z_0$ exprimée en #unit("km") la pression est-elle diminuée de moitié par rapport à celle au niveau de la mer ?
][
    $p(z_0) = p_0/2 = p_0 exp(-z_0/H)$, donc $z_0 = H ln(2) = #qty(8.4 * calc.ln(2), "km", chiffres: 2)$.
]

#question(réponse: [$p(z) approx p_0 (1 - z/H)$])[
    Établir une expression approchée de $p(z)$ valable pour des altitudes vérifiant $z << H$.
][
    On fait un développement limité à l'ordre 1 en $z/H$ : $p(z) approx p_0 (1 - z/H)$.
]

#question(réponse: [$(Delta p)/p_0 approx #quan[2e-2 %]$])[
    Vous êtes sur la plage, les pieds dans l'eau. Vos pieds sont à la pression $p_0$. Estimer $(Delta p)/p_0$ entre vos pieds et votre tête, en pourcentage.
][
    La diminution de pression vérifie $Delta p = p_0 (Delta z)/H$, où $Delta z approx #quan[1.7 m]$ est la différence d'altitude entre les pieds et la tête. Donc $(Delta p)/p_0 = (Delta z)/H approx #quan[2e-2 %]$ : c'est négligeable.
]
