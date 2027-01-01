#import "@local/prepa:0.1.1": *
#import "schémas.typ": vitre

#show: entrainement.with(
    numéro: "11.8",
    titre: "Conducto-convectif en une dimension (II)",
    durée: 1,
    lettres: false,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On considère une vitre de section $S$ et de résistance thermique $R_"th"$ séparant l'extérieur de température $T_1$ et l'intérieur d'une maison (température $T_2$). Les échanges thermiques aux interfaces en $x = 0$ et $x = L$ sont régis par la relation de Newton. Avec une convection plus importante à l'extérieur due au vent, on peut considérer que $T(0) = T_1$. Les températures et le flux thermique vérifient alors le système :
        $
            cases(
                phi = h_2 S (T(L) - T_2),
                T_1 - T(L) = R_"th" phi
            )
        $

        #question(réponse: [$T(L) = (T_1 + R_"th" h_2 S T_2)/(1 + R_"th" h_2 S)$])[
            Quelle est l'expression de $T(L)$ ?
        ][
            On élimine $phi$ : $T_1 - T(L) = R_"th" h_2 S (T(L) - T_2)$. On isole $T(L)$ :
            $ T(L) = (T_1 + R_"th" h_2 S T_2)/(1 + R_"th" h_2 S) $
        ]
    ],
    vitre,
)
