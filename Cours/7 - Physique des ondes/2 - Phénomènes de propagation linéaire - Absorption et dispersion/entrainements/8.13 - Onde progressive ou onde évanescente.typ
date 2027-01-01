#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "8.13",
    titre: "Onde progressive ou onde évanescente",
    durée: 2,
)

Nous nous intéressons à un champ électrique de la forme $underline(va(E))(x, t) = E_0 exp(i(omega t - underline(k) x)) ez$, avec $underline(k) = k' + i k''$ et où $k'' <= 0$. Pour chaque relation de dispersion, déterminer si le champ électrique se présente sous la forme d'une onde :
#choix(colonnes: 2)[progressive $underline(va(E))(x, t) = E_0 exp(i(omega t - k' x)) ez$][évanescente $underline(va(E))(x, t) = E_0 exp(k'' x) exp(i omega t) ez$][progressive atténuée $underline(va(E))(x, t) = E_0 exp(k'' x) exp(i(omega t - k' x)) ez$]

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    // Cahier : « k² = −iω/c », qui n'est pas homogène si c est une célérité.
    // C'est la relation de dispersion de l'équation de diffusion (cf. cours).
    question(réponse: [ⓒ])[$underline(k)^2 = -i omega/D$ avec $D > 0$][
        Réponse ⓒ. $-i = ((1 - i)/sqrt(2))^2$, donc #box[$underline(k) = (1 - i) sqrt(omega/(2 D))$] : $k'$ et $k''$ sont non nuls, et $k'' < 0$.
    ],
    question(réponse: [ⓐ])[$underline(k)^2 = (omega^2 - omega_p^2)/c^2$ avec $omega > omega_p$][
        Réponse ⓐ. $underline(k)^2 > 0$, donc $underline(k)$ est réel : $underline(k) = k'$.
    ],
    question(réponse: [ⓑ])[$underline(k)^2 = (omega^2 - omega_p^2)/c^2$ avec $omega < omega_p$][
        Réponse ⓑ. $underline(k)^2 < 0$, donc $underline(k)$ est imaginaire pur : $underline(k) = i k''$.
    ],
)
