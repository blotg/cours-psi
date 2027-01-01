#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "15.14",
    titre: "Filtrage numérique",
    durée: 2,
)

Un filtre, d'entrée $e(t)$ et de sortie $s(t)$, possède une fonction de transfert $display(underline(H) = H_0/(1 + j omega/omega_0))$, avec $H_0 > 0$ un terme identifié au gain statique et $omega_0$ la pulsation caractéristique du filtre.

#question(réponse: [ⓐ])[
    À l'aide d'une analyse qualitative de la fonction de transfert, déterminer la nature et l'ordre du filtre :
    #choix(colonnes: 3)[passe-bas d'ordre 1][passe-bas d'ordre 2][passe-haut d'ordre 1][passe-haut d'ordre 2][passe-bande d'ordre 2][coupe-bande d'ordre 2]
][
    Réponse ⓐ. $underline(H)$ tend vers $H_0$ quand $omega -> 0$. Quand $omega -> +infinity$, $underline(H)$ est équivalente à $(H_0 omega_0)/(j omega)$, qui tend vers 0 : le filtre est un passe-bas. Son dénominateur est un polynôme de degré 1 en $j omega$ : il est d'ordre 1.
]

#question(réponse: [$dv(s, t) + omega_0 s = H_0 omega_0 e$])[
    Utiliser la fonction de transfert pour déterminer l'équation différentielle liant $e$ et $s$.
][
    $underline(s)/underline(e) = H_0/(1 + j omega/omega_0)$, donc $(1 + j omega/omega_0) underline(s) = H_0 underline(e)$. Multiplier par $j omega$ en complexes revient à dériver par rapport au temps : $s + 1/omega_0 dv(s, t) = H_0 e$, soit
    $ dv(s, t) + omega_0 s = H_0 omega_0 e $
]

Une chaine d'acquisition permet de numériser respectivement les signaux analogiques $e$ et $s$ en des signaux numériques $e_n$ et $s_n$ définis par :
$ e_n = e(t = t_n) quad "et" quad s_n = s(t = t_n) $
où $t_n = n T_"e"$ et où $T_"e"$ est la période d'échantillonnage et $n$ le numéro d'un échantillon.

#question(réponse: [ⓑ])[
    En approximant la dérivée par un taux de variation entre $t_(n+1)$ et $t_n$ (schéma d'Euler explicite), laquelle des relations de récurrence proposées ci-dessous permet de calculer la suite $s_n$ pour tout $n$ si $s_0$ est connue ?
    #choix(colonnes: 2)[$s_n = (1 - T_"e" omega_0) s_(n+1) + T_"e" omega_0 H_0 e_(n+1)$][$s_(n+1) = (1 - T_"e" omega_0) s_n + T_"e" omega_0 H_0 e_n$][$s_(n+1) = s_n + T_"e" omega_0 H_0 e_(n+1)$][$s_(n+1) = s_n + T_"e" omega_0 H_0 e_n$]
][
    Réponse ⓑ. À l'instant $t_n$, l'équation différentielle s'écrit
    $ (s_(n+1) - s_n)/T_"e" + omega_0 s_n = H_0 omega_0 e_n $
    On isole $s_(n+1)$ : $s_(n+1) = (1 - T_"e" omega_0) s_n + T_"e" omega_0 H_0 e_n$.
]
