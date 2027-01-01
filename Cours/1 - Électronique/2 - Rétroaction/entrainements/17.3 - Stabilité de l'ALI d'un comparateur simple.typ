#import "@local/prepa:0.1.1": *
#import "schémas.typ": comparateur-simple

#show: entrainement.with(
    numéro: "17.3",
    titre: "Stabilité de l'ALI d'un comparateur simple",
    durée: 3,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On rappelle, pour les besoins de l'exercice, la fonction de transfert entre le potentiel de sortie $underline(s)$ et l'entrée différentielle $underline(v_+) - underline(v_-)$ de l'ALI :
        $ underline(mu) = underline(s)/(underline(v_+) - underline(v_-)) = mu_0/(1 + j omega tau) $

        #question(réponse: [$dv(s, t) + s/tau = (mu_0 e)/tau$])[
            Établir l'équation différentielle reliant $s$ à $e$ en régime linéaire.
        ][
            Ici, $underline(v_+) - underline(v_-) = underline(e)$, donc $(1 + j omega tau) underline(s) = mu_0 underline(e)$. On passe dans le domaine temporel et on divise par $tau$ :
            $ dv(s, t) + s/tau = (mu_0 e)/tau $
        ]
    ],
    comparateur-simple,
)

#question(réponse: [ⓒ])[
    On considère une entrée nulle avant $t = 0$ et constante de valeur $E_0$ pour $t > 0$. Quelle est l'expression de $s$ en régime permanent ?
    #choix[$tau mu_0 E_0$][$0$][$mu_0 E_0$]
][
    Réponse ⓒ. En régime permanent, $dv(s, t) = 0$, donc $s/tau = (mu_0 E_0)/tau$.
]

// Cahier : « il sature quelle que soit la valeur de E₀ », ce qui est faux pour
// |E₀| < V_sat/µ₀ = 0,15 mV.
#question(réponse: [Non])[
    Cet ALI peut-il fonctionner en régime linéaire ?
][
    Non. L'équation différentielle est celle d'un système stable, mais $s$ tend vers $mu_0 E_0$, qui dépasse la tension de saturation dès que $abs(E_0) > V_"sat"/mu_0 = #quan[15 V]/10^5 = #quan[0.15 mV]$. En pratique, l'ALI sature toujours.
]
