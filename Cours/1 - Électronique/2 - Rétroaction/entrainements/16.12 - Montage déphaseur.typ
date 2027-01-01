#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "16.12",
    titre: "Montage déphaseur",
    durée: 2,
)

On considère un filtre déphaseur, contenant un ALI, pour lequel on donne l'expression de la fonction de transfert :
$ underline(H)(omega) = underline(v_"s")/underline(v_"e") = (1 - j R C omega)/(1 + j R C omega) $

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.75em,
    question(réponse: [$underline(H)(omega) approx 1$])[Quelle est la fonction de transfert équivalente à basses fréquences ?][
        $R C omega << 1$, donc $underline(H)(omega) approx 1$.
    ],
    question(réponse: [$underline(H)(omega) approx -1$])[Quelle est la fonction de transfert équivalente à hautes fréquences ?][
        $R C omega >> 1$, donc $underline(H)(omega) approx (-j R C omega)/(j R C omega) = -1$.
    ],
    question(réponse: [$G(omega) = 1$])[Exprimer le gain du montage.][
        $ G(omega) = abs(underline(H)(omega)) = abs(1 - j R C omega)/abs(1 + j R C omega) = sqrt(1 + (R C omega)^2)/sqrt(1 + (R C omega)^2) = 1 $
    ],
    question(réponse: [$phi(omega) = -2 arctan(R C omega)$])[Exprimer le déphasage du montage en fonction de $R$, $C$ et $omega$.][
        $ phi(omega) & = arg(1 - j R C omega) - arg(1 + j R C omega) \ & = -2 arctan(R C omega) $
    ],
)

On donne $R = #quan[800 Ω]$ et $C = #quan[100 nF]$.

#let ω = 2 * calc.pi * 2e3
#question(réponse: [$v_"s" (t) = E sin(omega t)$])[
    On envoie une tension de la forme $v_"e" (t) = E cos(omega t)$ de fréquence $f = omega/(2 pi) = #quan[2.0 kHz]$ et $E = #quan[1.0 V]$. Donner l'expression de la tension de sortie $v_"s"$.
][
    La pulsation vaut $omega = 2 pi f = #qty(ω, "rad/s", chiffres: 2)$, donc $R C omega = #num(800 * 100e-9 * ω, chiffres: 2)$ et $phi(omega) = -2 arctan(#num("1.0")) = -pi/2$. Le gain vaut 1, donc
    $ v_"s" (t) = E cos(omega t - pi/2) = E sin(omega t) $
]
