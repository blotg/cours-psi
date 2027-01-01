#import "@local/prepa:0.1.1": *

// Cahier : « débit de volume » ; le cours dit « débit volumique ».
#show: entrainement.with(
    numéro: "23.9",
    titre: "Autour du débit volumique",
    durée: 4,
)

Le volume de fluide $dd(V)$ traversant une surface $S$ durant un intervalle de temps $dd(t)$ s'exprime grâce au débit volumique $D_v$ : on a $dd(V) = D_v dd(t) = integral.double_S va(v)("M", t) dot va(dd(S)) dd(t)$, où $va(dd(S))$ correspond au vecteur surface en M et $va(v)$ à la vitesse du fluide.

#question(réponse: [ⓑ])[
    En quelle unité s'exprime le débit volumique ?
    #choix[#unit("m/s")][#unit("m^3/s")][#unit("m^3 s")]
][
    Réponse ⓑ. C'est un volume par unité de temps.
]

// Cahier : v = 10,0 m/s, soit 190 L/min dans un tuyau de 2 cm de diamètre, le
// débit d'une lance à incendie (réponses du cahier : 3,14×10⁻³ m³/s et 106 min).
#let (R, v, V) = (1e-2, 1, 10 * 2 * 1)
#let D = calc.pi * R * R * v
#question(réponse: [$D_v = #qty(D, "m^3/s", chiffres: 3)$])[
    De l'eau s'écoule à travers un tuyau cylindrique de rayon $R = #quan[1.00 cm]$ à une vitesse $v = #quan[1.00 m/s]$ uniforme et stationnaire. Calculer le débit volumique du fluide.
][
    $D_v = pi R^2 v = pi times (#quan[1.00e-2 m])^2 times #quan[1.00 m/s] = #qty(D, "m^3/s", chiffres: 3)$, soit environ #calc.round(D * 6e4) litres par minute.
]

#question(réponse: [$tau = #qty(V / D, "s", chiffres: 3)$, soit environ #calc.round(V / D / 3600) heures])[
    En déduire le temps nécessaire en minutes pour remplir une piscine de $L = #quan[10.0 m]$ de long, $ell = #quan[2.00 m]$ de large et #box[$h = #quan[1.00 m]$] de fond.
][
    Le volume d'eau dans la piscine est $V = h L ell$, donc $tau = V/D_v = (h L ell)/D_v = #quan[20.0 m^3]/#qty(D, "m^3/s", chiffres: 3) = #qty(V / D, "s", chiffres: 3) = #num(V / D / 60, chiffres: 3) "minutes"$, soit environ #calc.round(V / D / 3600) heures.
]
