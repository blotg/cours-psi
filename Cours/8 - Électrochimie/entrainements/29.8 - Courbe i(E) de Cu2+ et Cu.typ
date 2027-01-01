#import "@local/prepa:0.1.1": *
#import "schémas.typ": branche, cpl, graphe-iE, réaction

#show: entrainement.with(
    numéro: "29.8",
    titre: "Courbe $i(E)$ de #ce(\"Cu^2+\")\/#ce(\"Cu\")",
    durée: 3,
)

// 0,2 mA par carreau en ordonnée ; le palier est à −0,3 mA.
#let courbe = graphe-iE(
    E: (-3, 4),
    i: (-1, 1),
    échelle: (0.72, 1.7),
    pas: (1, 0.2),
    noms: ([$E$ (V)], [$i$ (mA)]),
    courbes: ((
        branches: (
            branche(2.2, (2.6, 1), pente: 0.35, exposant: 2.5),
            branche(2.2, (1.8, -1), pente: 0.35, exposant: 2.5, palier: 0.3),
            branche(-0.8, (-1.8, -0.7), pente: 0.1),
        ),
        de: -3,
        à: 3,
    ),),
    dessin: P => {
        import cetz.draw: *
        for (j, nom) in ((0, "0"), (0.2, "0.2")) {
            line((rel: (-0.08, 0), to: P(0, j)), (rel: (0.08, 0), to: P(0, j)), stroke: 0.8pt)
            content((rel: (-0.14, 0), to: P(0, j)), anchor: if j == 0 { "north-east" } else { "east" }, text(8pt, num(nom)))
        }
        réaction(P(2.51, 0.7), ce("Cu"), ce("Cu^2+"))
        réaction(P(2.06, -0.13), ce("Cu"), ce("Cu^2+"), sens: -1)
        réaction(P(-1.58, -0.75), ce("H2"), ce("H2O"), sens: -1)
    },
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        Les phénomènes de diffusion entrainent une limitation du courant selon la relation $i_"diff" = n K S ["réactif"]$, où :
        - $n$ est le nombre d'électrons échangés ;
        - $K$ une constante ;
        - $S$ la surface de l'électrode ;
        - et [réactif] la concentration du réactif.
        Cela se manifeste sur la courbe par un palier horizontal de valeur $i_"diff"$. Ci-contre, on donne la courbe $i$–$E$ pour le couple #cpl("Cu^2+", "Cu") en milieu aqueux.

        #question(réponse: [ⓒ])[
            Quelle espèce est soumise à un phénomène de diffusion ?
            #choix[#ce("H+")][#ce("Cu")][#ce("Cu^2+")][#ce("H2O")]
        ][
            // Cahier : « les seules espèces qui ne sont pas soumises à la diffusion sont le
            // solvant (H₂O et H⁺) et le métal » : H⁺ est un soluté, il peut y être soumis.
            Réponse ⓒ. Le palier prolonge la réduction de #ce("Cu^2+"), un soluté qui peut manquer au voisinage de l'électrode. Le métal #ce("Cu"), qui constitue l'électrode, et le solvant #ce("H2O") ne peuvent pas manquer.
        ]
    ],
    courbe,
)

#question(réponse: [$i_"diff" = #quan[-0.3 mA]$])[Que vaut $i_"diff"$ pour cette réaction ?][
    On lit la valeur du palier : $i_"diff" = #quan[-0.3 mA]$. Le signe est celui d'un courant cathodique ; la relation de l'énoncé donne sa valeur absolue.
]

#question(réponse: [$i_"diff" = #quan[-0.03 mA]$])[Que vaut $i_"diff"$ si on dilue la solution d'un facteur 10 ?][
    La concentration du réactif est divisée par 10, donc $i_"diff"$ aussi : $i_"diff" = #quan[-0.03 mA]$.
]
