#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "30.10",
    titre: "Vitesse de corrosion d'une lamelle de cuivre",
    durée: 4,
)

// Cahier : « en milieu acide, le cuivre se corrode en ion cuivreux Cu²⁺ ». Cu²⁺ est
// l'ion cuivrique ; et H⁺ n'oxyde pas le cuivre (E° = 0,34 V) : il faut du dioxygène.
En milieu acide aéré, le cuivre se corrode en ion cuivrique #ce("Cu^2+"). La vitesse de corrosion est proportionnelle au courant de corrosion : $i_"corr" = 2 cal(F) dv(xi, t)$, en notant $xi$ l'avancement de la réaction.

Données : masse volumique $rho_ce("Cu") = #quan[8.96 g/cm^3]$ ; masse molaire $M_ce("Cu") = #quan[63.5 g/mol]$.

#question(réponse: [$tau = (2 cal(F) m_0)/(i_"corr" M_ce("Cu"))$])[
    En supposant le courant de corrosion constant, déterminer le temps $tau$ nécessaire à la corrosion d'une masse $m_0$ de cuivre en fonction de $i_"corr"$, $M_ce("Cu")$, $cal(F)$ et $m_0$.
][
    Le courant est constant, donc $i_"corr" tau = 2 cal(F) xi_f$. La masse $m_0$ est entièrement consommée quand $xi_f = m_0/M_ce("Cu")$, donc $tau = (2 cal(F) m_0)/(i_"corr" M_ce("Cu"))$.
]

#let m0 = 8.96 * 2 * 0.002
#let τ = 2 * 96500 * m0 / (65e-6 * 63.5)
#question(réponse: [ⓑ])[
    Une plaque de cuivre de surface $S = #quan[2 cm^2]$ voit son épaisseur passer de $e_1 = #quan[5.00 mm]$ à $e_2 = #quan[4.98 mm]$ en un temps $tau$. Déterminer $tau$ sachant que le courant de corrosion est de #quan[65 uA].
    #choix[19 jours et 4 heures][19 jours et 10 heures][193 jours et 23 heures][1 jour et 22 heures]
][
    // Cahier : ρ S (e₂ − e₁), qui serait négatif.
    Réponse ⓑ. La masse corrodée est $m_0 = rho_ce("Cu") S (e_1 - e_2)$, donc
    $
        tau = (2 cal(F))/(i_"corr" M_ce("Cu")) rho_ce("Cu") S (e_1 - e_2) = (2 times #num("96500"))/(#num("65e-6") times #num("63.5")) times #num("8.96") times 2 times (#num("0.500") - #num("0.498")) = #qty(τ, "s", chiffres: 3)
    $
    soit environ 19 jours et 10 heures.
]

// Cahier : « perd 0,1 mg » et « 55,8 g/mol ». Une électrode en cuivre perdrait
// 0,114 mg : il faut deux chiffres significatifs pour conclure.
#let M = 2 * 96500 * 0.10e-3 / (55e-6 * 6300)
#question(réponse: [Non])[
    Une seconde électrode perd #quan[0.10 mg] en 1 heure et 45 minutes. L'intensité du courant de corrosion est de #quan[55 uA]. Peut-elle être en cuivre ?
][
    La durée est $tau = 3600 + 45 times 60 = #quan[6300 s]$. Si le métal échange deux électrons, comme le cuivre, sa masse molaire est
    $ M = (2 cal(F) m_0)/(i_"corr" tau) = (2 times #num("96500") times #num("0.10e-3"))/(#num("55e-6") times 6300) = #qty(calc.round(M), "g/mol") $
    C'est différent de #quan[63.5 g/mol] : l'électrode n'est pas en cuivre. Elle pourrait être en fer.
]
