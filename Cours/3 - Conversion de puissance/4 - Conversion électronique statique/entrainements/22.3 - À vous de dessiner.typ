#import "@local/prepa:0.1.1": *
#import "schémas.typ": chronogramme

#show: entrainement.with(
    numéro: "22.3",
    titre: "À vous de dessiner",
    durée: 2,
)

#let temps = ((1, $alpha T$), (3, $T$))

Pour chacun des signaux $T$-périodiques suivants, tracer le chronogramme puis en déduire sa valeur moyenne.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$mean(u(t)) = alpha E_1 + (1 - alpha) E_2$])[
        $display(u(t) = cases(E_1 & "si" 0 <= t < alpha T, E_2 & "si" alpha T <= t < T))$
    ][
        #chronogramme(
            $u(t)$, (((0, 1.4), (1, 1.4), (1, 0.4), (3, 0.4), (3, 1.4), (3.9, 1.4)),),
            y: (0, 2.2), x: temps, graduations: ((1.4, $E_1$), (0.4, $E_2$)),
        )
        $ mean(u(t)) = (E_1 alpha T + E_2 (T - alpha T))/T = alpha E_1 + (1 - alpha) E_2 $
    ],
    question(réponse: [$mean(i(t)) = I/2$])[
        $display(i(t) = cases(t/(alpha T) I & "si" 0 <= t < alpha T, (t - T)/(alpha T - T) I & "si" alpha T <= t < T))$
    ][
        #chronogramme(
            $i(t)$, (((0, 0), (1, 1.4), (3, 0), (3.5, 0.7)),),
            y: (0, 2.2), x: temps, graduations: ((1.4, $I$),),
        )
        $ mean(i(t)) = 1/T ((I alpha T)/2 + (I (T - alpha T))/2) = I/2 $
    ],
)
