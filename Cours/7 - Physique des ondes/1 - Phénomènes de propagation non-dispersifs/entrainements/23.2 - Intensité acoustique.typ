#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.2",
    titre: "Intensité acoustique",
    durée: 2,
)

// Cahier : « intensité acoustique » pour la grandeur en décibels comme pour
// celle en W/m² ; la première est le « niveau sonore » du cours.
Le niveau sonore $I_"dB"$ s'exprime en décibels : $I_"dB" = 10 log(I/I_0)$, où $I$ est l'intensité acoustique (en #unit("W/m^2")) et où $I_0 = #quan[1e-12 W/m^2]$ est le seuil de détection de l'oreille humaine. Dans tous les exemples, on suppose les sources acoustiques incohérentes : les intensités acoustiques s'ajoutent.

#question(réponse: [#qty(calc.round(10 * calc.log(1e6 + 1e7), digits: 1), "dB")])[
    Une étudiante perçoit le son d'une guitare (#quan[60 dB]) et le son d'une trompette (#quan[70 dB]). Quel est le niveau sonore total ?
][
    Les intensités acoustiques sont $I_1 = I_0 times 10^(60\/10) = 10^6 I_0$ et $I_2 = I_0 times 10^(70\/10) = 10^7 I_0$, donc
    $ I_"dB" = 10 log((I_1 + I_2)/I_0) = 10 log(10^6 + 10^7) = #qty(calc.round(10 * calc.log(1e6 + 1e7), digits: 1), "dB") $
    On n'entend presque que la trompette.
]

#question(réponse: [#qty(10 * calc.log(5), "dB", chiffres: 1)])[
    Si l'intensité acoustique est multipliée par un facteur 5, de combien de décibels le niveau sonore augmente-t-il ?
][
    $10 log((5 I)/I_0) = 10 log(5) + 10 log(I/I_0)$ : le niveau sonore augmente de $10 log(5) = #qty(10 * calc.log(5), "dB", chiffres: 1)$.
]

#question(réponse: [$10^6$ percussions])[
    Combien faut-il de percussions jouant chacune avec un niveau sonore de #quan[60 dB] pour atteindre un niveau sonore total de #quan[120 dB] ?
][
    Avec $n$ percussions d'intensité acoustique $I$, le niveau sonore est $10 log((n I)/I_0) = 10 log(n) + #quan[60 dB]$. Il faut donc $10 log(n) = 60$, soit $n = 10^6$ percussions.
]
