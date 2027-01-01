#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.6",
    titre: "Conditions aux limites",
    durée: 2,
)

À l'intérieur d'un cylindre d'axe $(O x)$ et de longueur $L$, situé entre $x = 0$ et $x = L$, lors du passage d'une onde acoustique, les champs de surpression $p$ et de vitesse $v$ s'écrivent :
$ v(x, t) = v_0 sin(omega t) sin(k x + phi) quad "et" quad p(x, t) = p_1 cos(omega t) cos(k x + phi) $
où $omega$ et $k$ sont respectivement la pulsation et le nombre d'onde. Déterminer dans chaque cas une valeur possible pour $phi$ et une expression de $k$ faisant intervenir $L$ et un entier $n$. On rappelle les conditions aux limites suivantes :
- à une extrémité ouverte, la surpression est nulle ;
- à une extrémité fermée, la vitesse de l'air est nulle.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$phi = pi/2$ et $k = (n pi)/L$ avec $n in NN^*$])[Le cylindre est ouvert aux deux extrémités.][
        // Cahier : « cos(kL + π/2) = sin(kL) » ; il manque le signe −.
        À tout instant, $p(0, t) = 0$, donc $cos(phi) = 0$ : $phi = pi/2$ convient. De plus, $p(L, t) = 0$, donc $cos(k L + pi/2) = -sin(k L) = 0$ : $k = (n pi)/L$ avec $n in NN^*$.
    ],
    question(réponse: [$phi = pi/2$ et $k = (2 n + 1) pi/(2 L)$ avec $n in NN$])[Le cylindre est ouvert en $x = 0$ et fermé en $x = L$.][
        À tout instant, $p(0, t) = 0$ : $phi = pi/2$ convient. De plus, $v(L, t) = 0$, donc $sin(k L + pi/2) = cos(k L) = 0$ : #box[$k = (2 n + 1) pi/(2 L)$] avec $n in NN$.
    ],
    question(réponse: [$phi = 0$ et $k = (n pi)/L$ avec $n in NN^*$])[Le cylindre est fermé aux deux extrémités.][
        À tout instant, $v(0, t) = 0$, donc $sin(phi) = 0$ : $phi = 0$ convient. De plus, $v(L, t) = 0$, donc $sin(k L) = 0$ : $k = (n pi)/L$ avec $n in NN^*$.
    ],
)
