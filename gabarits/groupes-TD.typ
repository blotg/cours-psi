// L'affiche à projeter en début de TD : les élèves de chaque groupe, désigné
// par sa lettre.
//
// Alimentée par `outils td`, qui passe en `--input données` :
//
//     {"titre": "...", "groupes": [{"lettre": "A", "élèves": ["..."], "tâches": [...]}]}

#import "@local/prepa:0.1.1": *

#let données = json(bytes(sys.inputs.données))
#let groupes = données.groupes

#show: init-document.with(
    titre: données.titre,
    format: "presentation-16-9",
    marge: (x: 1cm, y: 0.8cm),
    logotype: false,
    numérotation: none,
    pied: none,
)

#set par(justify: false)

#let _encre = rgb("#1f3a5f")
#let _fond = rgb("#eef3f9")
#let _gouttière = 0.3cm
#let _marge = 0.25cm
#let _bandeau = 1.2cm // largeur de la lettre

#let _noms(groupe) = stack(spacing: 0.5em, ..groupe.élèves)

#align(center, text(size: 18pt, weight: "bold", fill: _encre, données.titre))
#v(-0.1cm)

// Tous les noms à la même taille. On essaie chaque nombre de colonnes, et on
// garde celui qui permet les plus grands noms : l'affiche se lit de loin.
#block(height: 1fr, width: 100%, layout(dispo => {
    let case(colonnes) = {
        let lignes = calc.ceil(groupes.len() / colonnes)
        (
            largeur: (dispo.width - (colonnes - 1) * _gouttière) / colonnes,
            hauteur: (dispo.height - (lignes - 1) * _gouttière) / lignes,
        )
    }
    // Les dimensions des noms sont proportionnelles à leur taille : une seule
    // mesure par groupe suffit.
    let mesures = groupes.map(g => measure(text(size: 10pt, _noms(g))))
    let taille(colonnes) = {
        let (largeur, hauteur) = case(colonnes)
        calc.min(34pt, ..mesures.map(m => 10pt * calc.min(
            (largeur - _bandeau - 2 * _marge) / m.width,
            (hauteur - 2 * _marge) / m.height,
        )))
    }
    let colonnes = range(1, groupes.len() + 1).sorted(key: c => -taille(c)).first()
    let (largeur, hauteur) = case(colonnes)

    grid(
        columns: (largeur,) * colonnes,
        rows: hauteur,
        gutter: _gouttière,
        ..groupes.map(g => block(
            width: 100%,
            height: 100%,
            radius: 6pt,
            clip: true,
            fill: _fond,
            grid(
                columns: (_bandeau, 1fr),
                rows: 100%,
                grid.cell(
                    fill: _encre,
                    align: center + horizon,
                    text(size: 28pt, weight: "bold", fill: white, g.lettre),
                ),
                grid.cell(inset: _marge, align: left + horizon, text(size: 0.98 * taille(colonnes), _noms(g))),
            ),
        ))
    )
}))
