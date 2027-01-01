#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "25.4",
    titre: "Débit dans une gaine rectangulaire",
    durée: 1,
)

#let D = 4700 / 3600
#let (S1, S2) = (0.3 * 0.5, 0.2 * 0.3)

// Cahier : « Le débit volumique d'eau mesuré », alors que c'est de l'air ;
// et « vitesse moyenne », que le cours appelle vitesse débitante.
Considérons de l'air circulant de manière incompressible dans une gaine rectangulaire de largeur $l_1 = #quan[30 cm]$ et de hauteur $h_1 = #quan[50 cm]$. Le débit volumique d'air mesuré est de #quan[4700 m^3/h].

#question(réponse: [$v_1 = #qty(D / S1, "m/s", chiffres: 2)$])[
    Calculer la vitesse débitante de l'air dans la conduite.
][
    La section vaut $S_1 = l_1 h_1 = #quan[0.15 m^2]$ et le débit volumique $D_V = #qty(D, "m^3/s", chiffres: 3)$, donc
    $ v_1 = D_V/S_1 = #qty(D / S1, "m/s", chiffres: 2) $
]

En sortie, la gaine rectangulaire se réduit : ses dimensions sont alors $l_2 = #quan[20 cm]$ et $h_2 = #quan[30 cm]$.

#question(réponse: [$v_2 = #qty(calc.round(D / S2), "m/s")$])[
    Calculer la nouvelle vitesse débitante de l'air.
][
    L'écoulement est incompressible, donc le débit volumique se conserve : $v_1 S_1 = v_2 S_2$, avec $S_2 = l_2 h_2 = #quan[0.060 m^2]$. Ainsi
    $ v_2 = v_1 S_1/S_2 = #qty(calc.round(D / S2), "m/s") $
]
