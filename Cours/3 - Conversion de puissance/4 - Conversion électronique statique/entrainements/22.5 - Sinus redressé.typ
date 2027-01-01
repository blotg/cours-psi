#import "@local/prepa:0.1.1": *

// Le cahier ne donne pas de titre à cet entrainement.
#show: entrainement.with(
    numéro: "22.5",
    titre: "Sinus redressé",
    durée: 2,
)

On s'intéresse au signal défini par $u(t) = abs(sin((2 pi)/T t))$.

#question(réponse: [$T/2$])[
    Quelle est la période de $u$ ?
][
    $u(t + T/2) = abs(sin((2 pi)/T t + pi)) = abs(-sin((2 pi)/T t)) = u(t)$ : la période de $u$ est $T/2$.
]

#question(réponse: [$[0, T/2]$])[
    Donner un intervalle de largeur $T/2$ sur lequel $abs(sin((2 pi)/T t)) = sin((2 pi)/T t)$.
][
    La fonction sinus est positive entre $0$ et $pi$, donc $sin((2 pi)/T t)$ est positif sur $[0, T/2]$.
]

#question(réponse: [$mean(u(t)) = 2/pi$])[
    Déterminer la valeur moyenne de $u$.
][
    On calcule la moyenne sur une période de $u$ :
    $
        mean(u(t)) = 2/T integral_0^(T/2) sin((2 pi)/T t) dd(t) = 2/T [-T/(2 pi) cos((2 pi)/T t)]_0^(T/2) = -1/pi (cos(pi) - cos(0)) = 2/pi
    $
]
