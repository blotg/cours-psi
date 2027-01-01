#import "@local/prepa:0.1.1": *
#import "schémas.typ": réservoir

#show: entrainement.with(
    numéro: "27.4",
    titre: "Vidange d'un réservoir",
    durée: 2,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On étudie la vidange d'un réservoir rempli d'eau. Le liquide s'écoule par un orifice de section $s$ très inférieure à la section $S$ du réservoir. On négligera toute perte de charge. On considère une ligne de courant passant par les points A et B représentés sur le schéma. La relation de Bernoulli s'écrit sur cette ligne de courant :
        $ P_"A"/mu + v_"A"^2/2 + g z_"A" = P_"B"/mu + v_"B"^2/2 + g z_"B" $

        #question(réponse: [ⓒ])[
            Que peut-on dire des pressions aux points A et B ?
            #choix[$P_"A" < P_"B"$][$P_"A" > P_"B"$][$P_"A" = P_"B"$][$P_"B" = P_"A" + mu g (z_"A" - z_"B")$]
        ][
            Réponse ⓒ. L'eau est en contact avec l'atmosphère en A comme en B : la pression y est égale à la pression atmosphérique.
        ]
    ],
    réservoir(bernoulli: true),
)

#question(réponse: [ⓑ])[
    Le débit volumique au point A s'écrit :
    #choix[$D_(v,"A") = mu S v_"A"$][$D_(v,"A") = S v_"A"$][$D_(v,"A") = (S v_"A")/mu$]
][
    Réponse ⓑ. Le débit volumique est défini par $D_v = integral.double_S va(v) dot va(dd(S))$.
]

#question(réponse: [ⓑ])[
    Le débit volumique au point B s'écrit :
    #choix[$D_(v,"B") = mu s v_"B"$][$D_(v,"B") = s v_"B"$][$D_(v,"B") = (s v_"B")/mu$]
][
    Réponse ⓑ, pour la même raison.
]

#question(réponse: [ⓒ])[
    Le fluide étant incompressible, il y a conservation du débit volumique. Que peut-on en déduire sur les vitesses en A et en B ?
    #choix[$v_"A" = v_"B"$][$v_"A" >> v_"B"$][$v_"A" << v_"B"$]
][
    Réponse ⓒ. L'égalité des débits volumiques donne $v_"A" = s/S v_"B"$, avec $s << S$.
]

#question(réponse: [ⓑ])[
    On donne $h(t) = z_"A" - z_"B"$. En utilisant la relation de Bernoulli et les résultats précédents, quelle expression de $v_"B"$ est correcte ?
    #choix[$v_"B" = sqrt(2 P_"A"/mu + 2 g h(t))$][$v_"B" = sqrt(2 g h(t))$][$v_"B" = v_"A" + sqrt(2 g h(t))$]
][
    Réponse ⓑ. Les pressions sont égales et la vitesse en A est négligeable : la relation de Bernoulli devient $g z_"A" = v_"B"^2/2 + g z_"B"$.
]
