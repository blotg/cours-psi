#import "@local/prepa:0.1.1": *
#import "schémas.typ": *

#show: entrainement.with(
    numéro: "21.2",
    titre: "Champ magnétique pour un contacteur",
    durée: 2,
)

#let schéma = canvas(length: 0.85cm, {
    import cetz.draw: *
    let e = 0.6
    contacteur(e)
    content((-0.75, 4.05), $I$)
    content((1.85, 3), $N$)
    // La ligne de champ moyenne : tirets dans le « C », pointillés dans le « I ».
    let (x1, x2, y1, y2) = (0.5, largeur-C + e + 0.5, 0.5, hauteur-C - 0.5)
    let tirets = (dash: "dashed", thickness: 0.5pt)
    line((largeur-C, y1), (x1, y1), (x1, y2), (largeur-C, y2), stroke: tirets)
    line((largeur-C + e, y1), (x2, y1), (x2, y2), (largeur-C + e, y2), stroke: (dash: "dotted", thickness: 0.8pt))
    // Les champs, tous dessinés dans le sens de leur vecteur unitaire.
    let champ(début, fin, nom, position, anchor) = {
        line(début, fin, mark: pointe, stroke: 0.9pt)
        content(position, anchor: anchor, padding: 0.06, nom)
    }
    champ((largeur-C - 0.2, y1), (largeur-C + e + 0.35, y1), $va(B_1)$, (x2 + 0.5, y1), "west")
    champ((largeur-C - 0.2, y2), (largeur-C + e + 0.35, y2), $va(B_2)$, (x2 + 0.5, y2), "west")
    champ((x2, 2), (x2, 3.1), $va(B_3)$, (x2 + 0.5, 2.55), "west")
    champ((x1, 3.95), (x1, 4.75), $va(B_4)$, (0, 4.6), "east")
    // L'épaisseur de l'entrefer.
    line((largeur-C, -0.2), (rel: (e, 0)), mark: (symbol: "stealth", fill: black, scale: 0.5), stroke: 0.5pt)
    content((largeur-C + e / 2, -0.45), $e$)
    // Le repère.
    let O = (7.1, 2)
    line(O, (rel: (0.95, 0), to: O), mark: pointe, stroke: 0.6pt)
    line(O, (rel: (0, 0.95), to: O), mark: pointe, stroke: 0.6pt)
    courant(O)
    content((rel: (0.95, 0.25), to: O), $x$)
    content((rel: (0.25, 0.95), to: O), $y$)
    content((rel: (-0.3, 0), to: O), $z$)
    content((rel: (0, -0.35), to: O))[O]
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On cherche à déterminer le champ magnétique supposé orienté selon $x$, dans l'entrefer d'épaisseur $e$ d'un contacteur. Le matériau ferromagnétique est doux, hors saturation, de section constante et a une perméabilité magnétique relative $mu_r$.

        On suppose que le plan $(O x z)$ est un plan de symétrie de la distribution de courant.

        On note $va(B_1) = B_1 ex$, $va(B_2) = B_2 ex$, $va(B_3)$, $va(B_4)$ (respectivement $va(H_1) = H_1 ex$, $va(H_2) = H_2 ex$, $va(H_3)$, $va(H_4)$) les champs magnétiques (respectivement les excitations magnétiques colinéaires aux champs magnétiques) dans l'entrefer du bas, l'entrefer du haut, le milieu en forme de « I » et le milieu en forme de « C » respectivement.
    ],
    schéma,
)

On rappelle le théorème d'Ampère magnétique : $integral.cont_cal(C) va(H) dot va(dd(ell)) = I_("enlacé par" cal(C))$. La ligne de champ moyenne a une longueur $l_C$ dans le matériau ferromagnétique de gauche, en forme de « C » (tirets) et $l_I$ dans celui de droite, en forme de « I » (pointillés).

#question(réponse: [ⓐ et ⓒ])[
    Parmi les vecteurs suivants, lesquels sont orientés dans un sens cohérent avec le choix d'orientation du courant (sens de la main droite) ?
    #choix[$va(B_1)$][$va(B_2)$][$va(B_3)$][$va(B_4)$]
][
    Réponses ⓐ et ⓒ. D'après la règle de la main droite, les lignes de champ descendent dans la bobine : elles sont orientées dans le sens trigonométrique.
]

#question(réponse: [$norm(va(B_2)) = norm(va(B_3)) = norm(va(B_4)) = norm(va(B_1))$])[
    À l'aide de la conservation du flux magnétique, exprimer $norm(va(B_2))$, $norm(va(B_3))$ et $norm(va(B_4))$ en fonction de $norm(va(B_1))$.
][
    La section du matériau ferromagnétique est constante. Par conservation du flux magnétique, la norme du champ est donc la même partout dans le circuit magnétique : $norm(va(B_2)) = norm(va(B_3)) = norm(va(B_4)) = norm(va(B_1))$.
]

#question(réponse: [$I = (-l_C H_4 + e H_1 + l_I H_3 - e H_2)/N$])[
    À l'aide du théorème d'Ampère, exprimer $I$ en fonction de $H_1$, $H_2$, $H_3$, $H_4$ et $N$.
][
    On parcourt la ligne de champ moyenne dans le sens trigonométrique, donc en sens inverse de $va(H_2)$ et $va(H_4)$ : $-l_C H_4 + e H_1 + l_I H_3 - e H_2 = N I$. Ainsi,
    $ I = (-l_C H_4 + e H_1 + l_I H_3 - e H_2)/N $
]

#question(réponse: [$B_1 = (mu_0 N I)/((l_C + l_I)/mu_r + 2 e)$])[
    En déduire $B_1$.
][
    On remplace les excitations, avec $mu = mu_0 mu_r$ dans le matériau : $-l_C B_4/mu + e B_1/mu_0 + l_I B_3/mu - e B_2/mu_0 = N I$. D'après les questions a) et b), $B_3 = B_1$ et $B_2 = B_4 = -B_1$, donc $(l_C + l_I) B_1/mu + 2 e B_1/mu_0 = N I$. Finalement,
    $ B_1 = (mu_0 N I)/((l_C + l_I)/mu_r + 2 e) $
]
