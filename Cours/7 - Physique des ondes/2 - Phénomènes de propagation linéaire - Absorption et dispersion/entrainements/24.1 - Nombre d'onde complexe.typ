#import "@local/prepa:0.1.1": *

// Cahier : « vecteur d'onde complexe » ; dans le cours, le scalaire k est le
// nombre d'onde.
#show: entrainement.with(
    numéro: "24.1",
    titre: "Nombre d'onde complexe",
    durée: 1,
)

L'onde de tension $u(x, t)$ qui se propage dans une ligne bifilaire réelle s'exprime : $u(x, t) = U_0 exp(-x/delta) cos(omega (t - x/c))$.

#question(réponse: auto)[
    Exprimer l'onde complexe $underline(u)(x, t)$ associée à $u(x, t)$.
][
    $underline(u)(x, t) = U_0 e^(-x\/delta) e^(j omega (t - x\/c))$
]

On note $underline(k) = k' - j k''$ le nombre d'onde complexe tel que $underline(u)(x, t) = U_0 e^(j(omega t - underline(k) x))$.

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$k' = omega/c$])[Exprimer $k' = Re(underline(k))$.][
        $underline(u)(x, t) = U_0 e^(j(omega t - (omega\/c) x + j x\/delta))$, donc $underline(k) = omega/c - j/delta$. On identifie $k' = omega/c$.
    ],
    question(réponse: [$k'' = 1/delta$])[Exprimer $k'' = -Im(underline(k))$.][
        De même, on identifie $k'' = 1/delta$.
    ],
)
