#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "31.14",
    titre: "Charge totale d'une pile",
    durée: 2,
)

Soit une pile Daniell cuivre-zinc, d'équation de fonctionnement $ce("Cu^2+(aq)") + ce("Zn(s)") --> ce("Zn^2+(aq)") + ce("Cu(s)")$ et constituée d'un volume $V_1 = #quan[100 mL]$ d'une solution de sulfate de zinc ($ce("Zn^2+(aq)") + ce("SO4^2-(aq)")$) à la concentration $C_1 = #quan[0.1 mol/L]$ et d'un volume $V_2 = #quan[100 mL]$ d'une solution de sulfate de cuivre ($ce("Cu^2+(aq)") + ce("SO4^2-(aq)")$) à la concentration $C_2 = #quan[0.25 mol/L]$. Les plaques de zinc et de cuivre ont toutes les deux une masse $m = #quan[30 g]$. On donne $M(ce("Zn")) = #quan[65.4 g/mol]$.

#question(réponse: [$n(ce("Cu^2+")) = #quan[2.5e-2 mol]$])[Calculer la quantité de matière d'ions #ce("Cu^2+") contenue dans la solution de sulfate de cuivre.][
    $n(ce("Cu^2+")) = C_2 V_2 = #num("0.25") times #num("100e-3") = #quan[2.5e-2 mol]$
]

#question(réponse: [$n(ce("Zn")) = #quan[0.46 mol]$])[Calculer la quantité de matière de zinc #ce("Zn") contenue dans la plaque métallique.][
    $n(ce("Zn")) = m/(M("Zn")) = 30/#num("65.4") = #quan[0.46 mol]$
]

#question(réponse: [#ce("Cu^2+")])[Identifier le réactif limitant de la transformation.][
    Les nombres stœchiométriques de #ce("Zn") et de #ce("Cu^2+") valent 1, et $n(ce("Cu^2+")) < n(ce("Zn"))$ : le réactif limitant est #ce("Cu^2+").
]

#question(réponse: [$n(ce("e^-")) = #quan[5.0e-2 mol]$])[Calculer la quantité maximale d'électrons circulant dans la pile durant son fonctionnement.][
    La réaction est quasi totale et chaque ion #ce("Cu^2+") consomme deux électrons (#ce("Cu^2+ + 2 e^- = Cu")), donc $n(ce("e^-")) = 2 n(ce("Cu^2+")) = #quan[5.0e-2 mol]$.
]

#question(réponse: [$Q = #quan[4.8e3 C] = #quan[1.3 A h]$])[Calculer en coulombs puis en ampères-heures la charge maximale que la pile peut débiter.][
    $Q = n(ce("e^-")) cal(F) = #num("5.0e-2") times #num("96500") = #quan[4.8e3 C]$, soit $Q = #num("4825")/3600 = #quan[1.3 A h]$.
]
