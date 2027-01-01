#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "21.6",
    titre: "Calcul de valeurs moyennes",
    durée: 1,
)

Déterminer les valeurs moyennes temporelles des fonctions suivantes. On rappelle que la valeur moyenne d'une fonction périodique de période $T$ s'écrit $mean(s) = 1/T integral_0^T s(t) dd(t)$.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$mean(Gamma) = 0$])[$Gamma = B sin((omega - Omega) t + phi)$ avec $omega != Omega$][
        // Cahier : T = 2π/(ω − Ω), négatif si ω < Ω.
        Le couple $Gamma$ a pour période $T = (2 pi)/abs(omega - Omega)$.
        $ mean(Gamma) = 1/T [-B/(omega - Omega) cos((omega - Omega) t + phi)]_0^T = 0 $
    ],
    question(réponse: [$mean(Gamma) = B sin(phi)$])[$Gamma = B sin((omega - Omega) t + phi)$ avec $omega = Omega$][
        $Gamma = B sin(phi)$ est constant, donc $mean(Gamma) = Gamma = B sin(phi)$.
    ],
)

#question(réponse: [$mean(F) = 0$ si $omega != k V$ ; $mean(F) = B k sin(phi)$ si $omega = k V$])[
    $F = B k sin((omega - k V) t + phi)$ en distinguant les cas si nécessaire
][
    // Cahier : « Si ω = 0 » au lieu de « Si ω = kV », facteur k oublié dans la
    // primitive, et « B sin(φ) si ω = kV » dans la table des réponses.
    - Si $omega != k V$, $F$ a pour période $T = (2 pi)/abs(omega - k V)$ et $mean(F) = 1/T [-(B k)/(omega - k V) cos((omega - k V) t + phi)]_0^T = 0$.
    - Si $omega = k V$, $F$ est constant, donc $mean(F) = F = B k sin(phi)$.
]
