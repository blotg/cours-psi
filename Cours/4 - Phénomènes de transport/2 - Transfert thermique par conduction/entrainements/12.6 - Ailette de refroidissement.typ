#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "12.6",
    titre: "Ailette de refroidissement",
    durée: 3,
)

#let ailette = canvas(length: 0.8cm, {
    import cetz.draw: *
    let trait = (stroke: 0.6pt)
    let gris = luma(69%)
    // Le corps solide : une plaque vue en perspective.
    let (l, h, dx, dy) = (0.35, 2.1, 0.55, 0.45)
    rect((0, 0), (l, h), fill: gris, ..trait)
    line((0, h), (dx, h + dy), (l + dx, h + dy), (l, h), close: true, fill: gris, ..trait)
    line((l, 0), (l + dx, dy), (l + dx, h + dy), (l, h), close: true, fill: gris, ..trait)
    // La tige, d'axe (Ox).
    let (a, b, y) = (0.08, 0.21, 1.35)
    let (x0, x1) = (0.63, 4.2)
    rect((x0, y - b), (x1, y + b), fill: white, stroke: none)
    circle((x0, y), radius: (a, b), fill: white, stroke: none)
    line((x0, y - b), (x1, y - b), ..trait)
    line((x0, y + b), (x1, y + b), ..trait)
    // Faces visibles : la base, puis la tranche comprise entre x et x + dx.
    for x in (x0, 2.7, 3.05) { arc((x, y + b), start: 90deg, stop: 270deg, radius: (a, b), ..trait) }
    circle((x1, y), radius: (a, b), fill: white, ..trait)
    line((2.7, y + b + 0.15), (3.05, y + b + 0.15), mark: (symbol: "stealth", fill: black, scale: 0.4), stroke: 0.5pt)
    content((2.875, y + b + 0.42), $dd(x)$)
    line((x1, y), (x1 + 0.9, y), mark: (end: "stealth", fill: black, scale: 0.6), ..trait)
    content((x1 + 0.85, y - 0.25), $x$)
    content((x0 + 0.02, y - 0.6), $T_0$)
    content((2.8, y - 0.6), $T_a$)
})

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Une tige conductrice cylindrique de rayon $a$, de section $S = pi a^2$, de longueur $L >> a$, de conductivité thermique $lambda$, est en contact en $x = 0$ avec un corps solide de température $T_0$ stationnaire. Cette tige est en contact avec l'air de température $T_a$ stationnaire.

        #question(réponse: [ⓒ])[
            L'élément de volume $S dd(x)$ de la tige situé entre $x$ et $x+dd(x)$ reçoit une puissance de la part de l'air égale à :
            #choix(colonnes: 2)[$h (T_a - T(x)) S$][$h (T(x) - T_a) S$][$h (T_a - T(x)) 2 pi a dd(x)$][$h (T(x) - T_a) 2 pi a dd(x)$]
        ][
            Réponse ⓒ. L'élément est en contact avec l'air par sa surface latérale $2 pi a dd(x)$. La puissance qu'il reçoit est positive si l'air est plus chaud que lui, c'est-à-dire si $T_a > T(x)$.
        ]
    ],
    ailette,
)

#question(réponse: [$P_0 = lambda (pi a^2)/b (T_0 - T_a)$])[
    En posant $b = sqrt((lambda a)/(2 h))$, on montre que $T(x) = T_a + (T_0 - T_a) "e"^(-x slash b)$. Exprimer la puissance thermique $P_0$ reçue par la tige en $x = 0^+$ en fonction de $lambda$, $a$, $b$, $T_0$ et $T_a$.
][
    $P_0 = -lambda dv(T, x)(0) times pi a^2$ avec $dv(T, x)(0) = -(T_0 - T_a)/b$, donc
    $ P_0 = lambda (pi a^2)/b (T_0 - T_a) $
]
