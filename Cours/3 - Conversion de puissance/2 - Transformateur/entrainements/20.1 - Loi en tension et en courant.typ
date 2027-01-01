#import "@local/prepa:0.1.1": *
#import "schémas.typ": source, tension

#show: entrainement.with(
    numéro: "20.1",
    titre: "Loi en tension et en courant",
    durée: 1,
)

// i₁ et i₂ sont dirigés vers les bornes homologues, en haut toutes les deux.
#let montage = circuit(length: 0.8cm, {
    import zap: *
    transformateur("transfo", (0, 0))
    source(-3, $e(t)$)
    fil((-3, 1), "transfo.P+", i: $i_1 (t)$)
    wire((-3, -1), "transfo.P-")
    resistor("R", (3.6, 1), (3.6, -1), label: $R$)
    fil((3.6, 1), "transfo.S+", i: $i_2 (t)$)
    wire("transfo.S-", (3.6, -1))
    tension((2.8, -0.8), (2.8, 0.8), $u_2 (t)$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    [
        On considère le circuit ci-contre. Le transformateur idéal, de rapport #box[$m = 2$], est alimenté par un signal $e(t) = E cos(2 pi f t)$ où $f$ est la fréquence et $E$ l'amplitude du signal. Le secondaire est relié à une résistance $R$.

        Donner les expressions en fonction de $m$, $E$, $f$ et $R$ des grandeurs suivantes :
    ],
    montage,
)

#set par(justify: false)
#grid(
    columns: (1fr, 1.2fr, 1.2fr),
    column-gutter: 1.5em,
    question(réponse: [$u_2 (t) = m E cos(2 pi f t)$])[$u_2 (t)$][
        La loi des tensions donne $(u_2 (t))/(e(t)) = m$, donc $u_2 (t) = m E cos(2 pi f t)$.
    ],
    question(réponse: [$i_2 (t) = -(m E)/R cos(2 pi f t)$])[$i_2 (t)$][
        Pour la résistance, $u_2$ et $i_2$ sont en convention générateur :
        $ i_2 (t) = -(u_2 (t))/R = -(m E)/R cos(2 pi f t) $
    ],
    question(réponse: [$i_1 (t) = (m^2 E)/R cos(2 pi f t)$])[$i_1 (t)$][
        La loi des courants donne $(i_2 (t))/(i_1 (t)) = -1/m$, donc
        $ i_1 (t) = -m i_2 (t) = (m^2 E)/R cos(2 pi f t) $
    ],
)
