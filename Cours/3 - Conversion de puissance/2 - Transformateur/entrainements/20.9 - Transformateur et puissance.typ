#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "20.9",
    titre: "Transformateur et puissance",
    durée: 2,
)

Un transformateur que l'on considère idéal comporte #num(1000) spires au primaire. Le rapport de transformation est égal à $m = #num("0.10")$. Le primaire est alimenté par une tension de fréquence $f = #quan[50 Hz]$ et de valeur efficace $E = #quan[500 V]$. Un moteur de puissance $cal(P) = #quan[500 W]$ et de facteur de puissance $cos(phi) = #num("0.50")$ est branché au secondaire.

On rappelle que la puissance moyenne se calcule à l'aide de la formule suivante : $P_"moy" = U_"eff" I_"eff" cos(phi)$.

#set par(justify: false)
#grid(
    columns: (0.85fr, 1fr, 1.15fr, 1.15fr),
    column-gutter: 1.2em,
    question(réponse: [$N_2 = 100$ spires])[Quel est le nombre de spires au secondaire ?][
        $N_2 = m N_1 = #num("0.10") times 1000 = 100$ spires.
    ],
    question(réponse: [$U_2 = #quan[50 V]$])[Calculer la valeur de la tension efficace au secondaire.][
        $U_2 = m E = #num("0.10") times #quan[500 V] = #quan[50 V]$
    ],
    question(réponse: [$I_2 = #quan[20 A]$])[Calculer la valeur de l'intensité efficace du courant circulant dans le secondaire.][
        $I_2 = cal(P)/(U_2 cos(phi)) = #quan[500 W]/(#math.class("normal", quan[50 V]) times #math.class("normal", num("0.50"))) = #quan[20 A]$
    ],
    question(réponse: [$I_1 = #quan[2.0 A]$])[Calculer la valeur de l'intensité efficace du courant circulant dans le primaire.][
        $I_1 = m I_2 = #num("0.10") times #quan[20 A] = #quan[2.0 A]$
    ],
)
