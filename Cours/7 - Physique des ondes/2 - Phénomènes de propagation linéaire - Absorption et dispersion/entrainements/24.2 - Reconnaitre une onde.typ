#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.2",
    titre: "Reconnaitre une onde",
    durée: 3,
)

// Rappels du début de la fiche 24. Cahier : les ondes évanescentes y sont
// celles « pour lesquelles la propagation ne se réalise que sur une très courte
// distance en raison d'un amortissement exponentiel de l'amplitude », ce qui
// contredit le corrigé du d) (« comme il y a propagation, on ne parle pas d'onde
// évanescente ») et le cours : une onde évanescente est stationnaire.
Une onde progressive correspond à la propagation de proche en proche d'une perturbation $xi(x, t)$, qui peut se modéliser par une onde plane progressive harmonique (OPPH) $xi(x, t) = xi_0 cos(omega t - k x)$. Elle est dite atténuée si son amplitude $xi_0$ n'est pas une constante. On en distingue les ondes stationnaires, pour lesquelles la perturbation est de la forme #box[$xi(x, t) = f(x) times g(t)$], et parmi elles les ondes évanescentes, dont l'amplitude décroit exponentiellement avec la position.

Une onde électromagnétique peut se caractériser par son champ électrique $va(E)$ ou son champ magnétique $va(B)$. Pour chacune des formes proposées, qualifier l'onde avec une ou plusieurs des terminologies suivantes :
#choix[progressive][stationnaire][atténuée][évanescente]

#set par(justify: false)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    // Cahier : « de la forme f(z) × g(t) » ; la variable est ici x.
    question(réponse: [ⓑ])[$va(B) = va(B)_0 cos(omega t - phi) cos(k x - psi)$][
        Réponse ⓑ. Les variables spatiale et temporelle sont découplées, l'onde est de la forme $f(x) times g(t)$ : il n'y a pas de propagation. De plus, $f$ et $g$ sont périodiques : il n'y a aucun amortissement.
    ],
    question(réponse: [ⓐ])[$va(E) = va(E)_0 cos(omega t - k z + phi)$][
        Réponse ⓐ. Les variables spatiale et temporelle sont couplées, sous la forme $omega t - k z$ : il y a propagation selon les $z$ croissants. L'amplitude est constante, donc il n'y a aucun amortissement.
    ],
    question(réponse: [ⓑ, ⓒ et ⓓ])[$va(E) = va(E)_0 e^(-k z) cos(omega t + phi)$][
        Réponses ⓑ, ⓒ et ⓓ. L'onde est de la forme $f(z) times g(t)$ : il n'y a pas de propagation. De plus, $f$ est une exponentielle décroissante : l'onde est amortie, c'est une onde évanescente.
    ],
)
#grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    question(réponse: [ⓐ et ⓒ])[$va(B) = va(B)_0 e^(-k z) sin(omega t - k z + phi)$][
        Réponses ⓐ et ⓒ. Il y a propagation selon les $z$ croissants. L'amplitude est de la forme $A exp(-k z)$ : l'onde est amortie. Comme il y a propagation, on ne parle pas d'onde évanescente.
    ],
    // Cahier : « de la forme ωt − kz » pour une propagation vers les z décroissants.
    question(réponse: [ⓐ])[$va(E) = va(E)_0 cos(omega t + k z)$][
        Réponse ⓐ. Les variables sont couplées sous la forme $omega t + k z$ : il y a propagation selon les $z$ décroissants, sans amortissement.
    ],
)
