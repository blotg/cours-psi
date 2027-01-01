#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "23.12",
    titre: "Interface entre deux fluides",
    durée: 3,
)

On considère une interface entre deux fluides non miscibles d'impédances réelles $Z_1$ et $Z_2$ en $x = 0$. Une onde acoustique se propage selon les $x$ croissants. La surpression et la vitesse associées à l'onde acoustique s'expriment :
$
    underline(p)(x, t) &= cases(
        underline(p)_(i 0) exp(j(omega t - k_1 x)) + underline(r) thin underline(p)_(i 0) exp(j(omega t + k_1 x)) quad & "si" x <= 0,
        underline(t) thin underline(p)_(i 0) exp(j(omega t - k_2 x)) & "si" x >= 0,
    ) \
    underline(v)(x, t) &= cases(
        display(underline(p)_(i 0)/Z_1) exp(j(omega t - k_1 x)) - display((underline(r) thin underline(p)_(i 0))/Z_1) exp(j(omega t + k_1 x)) quad & "si" x <= 0,
        display((underline(t) thin underline(p)_(i 0))/Z_2) exp(j(omega t - k_2 x)) & "si" x >= 0,
    )
$
La vitesse et la surpression sont continues en $x = 0$.

#question(réponse: [$underline(r) = (Z_2 - Z_1)/(Z_1 + Z_2)$])[
    Établir l'expression du coefficient de réflexion pour la surpression $underline(r)$.
][
    La continuité de la surpression donne $1 + underline(r) = underline(t)$ et celle de la vitesse $1/Z_1 (1 - underline(r)) = underline(t)/Z_2$. On élimine $underline(t)$ : $Z_2 (1 - underline(r)) = Z_1 (1 + underline(r))$, donc $underline(r) = (Z_2 - Z_1)/(Z_1 + Z_2)$.
]

#question(réponse: [$underline(t) = (2 Z_2)/(Z_1 + Z_2)$])[
    Établir l'expression du coefficient de transmission pour la surpression $underline(t)$.
][
    $underline(t) = 1 + underline(r) = (2 Z_2)/(Z_1 + Z_2)$
]

#question(réponse: [Oui])[
    La surpression de l'onde transmise est-elle en phase avec celle de l'onde incidente ?
][
    Oui : le coefficient de transmission $underline(t)$ est réel et positif, donc les deux surpressions sont en phase en $x = 0$.
]

#question(réponse: [$pi$])[
    Déterminer le déphasage entre la surpression de l'onde réfléchie et celle de l'onde incidente lorsque $Z_1 > Z_2$.
][
    Le coefficient de réflexion $underline(r)$ est alors réel et négatif : le déphasage est de $pi$ en $x = 0$.
]
