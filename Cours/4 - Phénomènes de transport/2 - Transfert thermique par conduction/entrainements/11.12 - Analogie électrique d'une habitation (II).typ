#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "11.12",
    titre: "Analogie électrique d'une habitation (II)",
    durée: 2,
)

#question(réponse: [$dv(theta_"i", t) + theta_"i"/(R_"th" C_"th") = 1/(R_"th" C_"th") (R_"th" phi_"i" + theta_"e")$])[
    Établir l'équation différentielle sur $theta_"i"$ dans le cas du circuit ⓒ de l'entrainement précédent.
][
    La loi des nœuds en N donne $phi_"i" = C_"th" dv(theta_"i", t) + (theta_"i" - theta_"e")/R_"th"$, donc
    $ dv(theta_"i", t) + theta_"i"/(R_"th" C_"th") = 1/(R_"th" C_"th") (R_"th" phi_"i" + theta_"e") $
]

Du fait de l'alternance jour/nuit, la température extérieure $theta_"e"$ peut s'écrire : $theta_"e" (t) = theta_"e0" + theta_"e1" cos(omega t)$.

#question(réponse: [$phi_"i" (t) = 1/R_"th" (theta_"i0" - theta_"e0" - theta_"e1" cos(omega t))$])[
    Quelle doit être l'expression du flux $phi_"i"$ fourni par le système de chauffage pour maintenir une température intérieure constante égale à $theta_"i0"$ ?
][
    Si $theta_"i"$ est constante, sa dérivée est nulle et l'équation différentielle devient $theta_"i0" = R_"th" phi_"i" + theta_"e"$, donc
    $ phi_"i" (t) = 1/R_"th" (theta_"i0" - theta_"e0" - theta_"e1" cos(omega t)) $
    Les variations du chauffage sont en opposition de phase avec celles de la température extérieure.
]
