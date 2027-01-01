#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "22.4",
    titre: "Valeurs moyennes par le calcul",
    durée: 2,
)

#question(réponse: [$B$])[
    Déterminer la valeur moyenne temporelle de $A cos((2 pi)/T t) + B$.
][
    $ 1/T integral_0^T (A cos((2 pi)/T t) + B) dd(t) = 1/T [(A T)/(2 pi) sin((2 pi)/T t) + B t]_0^T = 1/T (0 + B T - 0 - 0) = B $
]

#question(réponse: [$C/2$])[
    Déterminer la valeur moyenne temporelle de $C sin^2 ((2 pi)/T t)$. _On pensera à linéariser le sinus carré :_ $sin^2 a = (1 - cos(2 a))/2$.
][
    // Cahier : « C sin²(4πt/T) » dans la première intégrale.
    $
        1/T integral_0^T C sin^2 ((2 pi)/T t) dd(t) = 1/T integral_0^T C (1 - cos((4 pi)/T t))/2 dd(t) = 1/T [C/2 t - C/2 T/(4 pi) sin((4 pi)/T t)]_0^T = 1/T times C/2 T = C/2
    $
]
