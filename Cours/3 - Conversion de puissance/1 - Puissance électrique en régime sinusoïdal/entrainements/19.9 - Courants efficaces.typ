#import "@local/prepa:0.1.1": *
#import "schémas.typ": tension

#show: entrainement.with(
    numéro: "19.9",
    titre: "Courants efficaces",
    durée: 2,
)

// R et D en parallèle, en convention récepteur.
#let montage = circuit(length: 0.8cm, {
    import zap: *
    node("A", (-0.3, 0))
    node("B", (5.4, 0))
    fil((-0.3, 0), (1.1, 0), i: $i$)
    wire((4.3, 0), (5.4, 0))
    wire((1.1, 0.85), (1.1, -0.85))
    wire((4.3, 0.85), (4.3, -0.85))
    resistor("R", (1.1, 0.85), (4.3, 0.85), label: $R$, i: $i_R$)
    resistor("D", (1.1, -0.85), (4.3, -0.85), label: $D$, i: $i_D$)
    tension((4.1, -1.55), (1.3, -1.55), $u$, ancre: "north")
})

#let (IR, ID, c) = (5, 2, 0.7)
#let I = calc.sqrt(IR * IR + ID * ID + 2 * IR * ID * c)
#grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    [
        On considère le circuit ci-contre. Le dipôle $R$ est une résistance et le dipôle $D$ est décrit par un facteur de puissance $cos(phi) = #num("0.7")$.

        On mesure les valeurs efficaces des courants $i_R$ et $i_D$ et on obtient $I_(R,"eff") = #quan[5.0 A]$ et $I_(D,"eff") = #quan[2.0 A]$. On mesure de plus la valeur efficace de $u$, qui vaut #quan[100 V].

        #question(réponse: [$plus.minus phi$])[Exprimer le déphasage entre $i_R$ et $i_D$ en fonction de $phi$.][
            $i_R$ est en phase avec $u$, et $i_D$ est déphasée de $phi$ par rapport à $u$. Le déphasage vaut donc $plus.minus phi$, selon le sens dans lequel on le compte.
        ]
    ],
    montage,
)

#question(réponse: [$I_"eff" = sqrt(I_(R,"eff")^2 + I_(D,"eff")^2 + 2 I_(R,"eff") I_(D,"eff") cos(phi))$])[Exprimer $I_"eff"$ la valeur efficace de $i$ en fonction de $I_(R,"eff")$, $I_(D,"eff")$ et $cos(phi)$ en utilisant la loi des nœuds.][
    La loi des nœuds donne $i = i_R + i_D$, donc $i^2 = i_R^2 + i_D^2 + 2 i_R i_D$. On passe à la valeur moyenne, avec $mean(i_R i_D) = I_(R,"eff") I_(D,"eff") cos(phi)$ :
    $ I_"eff" = sqrt(I_(R,"eff")^2 + I_(D,"eff")^2 + 2 I_(R,"eff") I_(D,"eff") cos(phi)) $
]

#grid(
    columns: (1fr, 2fr),
    column-gutter: 1.5em,
    question(réponse: [$I_"eff" = #qty(I, "A", chiffres: 2)$])[Calculer la valeur efficace de $i$.][
        $I_"eff" = sqrt(5^2 + 2^2 + 2 times 5 times 2 times #num("0.7")) thick unit("A") = #qty(I, "A", chiffres: 2)$
    ],
    question(réponse: [$abs(underline(Z)) = #qty(calc.round(100 / I), "Ω")$])[Calculer la valeur du module de l'impédance de l'association parallèle entre $R$ et $D$.][
        $abs(underline(Z)) = U_"eff"/I_"eff" = #quan[100 V]/#qty(I, "A", chiffres: 2) = #qty(calc.round(100 / I), "Ω")$
    ],
)
