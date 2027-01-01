// Les feuilles de route d'un TD : une page A5 par groupe, deux par feuille A4
// paysage, à imprimer en recto simple puis à couper au milieu.
//
// Alimentées par `outils td`, qui passe en `--input données` :
//
//     {"titre": "...", "groupes": [{"lettre": "A", "élèves": ["..."],
//         "tâches": [{"texte": "...", "détail": ["..."]}]}]}
//
// Les tâches sont du markup typst : elles peuvent porter des formules.

#import "@local/prepa:0.1.1": *

#let données = json(bytes(sys.inputs.données))

#show: init-document.with(
    titre: "Feuilles de route — " + données.titre,
    marge: 0pt,
    logotype: false,
    numérotation: none,
    pied: none,
)
#set page(flipped: true)
#set par(justify: false)

#let _largeur = 148.5mm
#let _hauteur = 210mm
#let _marge = 12mm

#let _liste(tâches) = grid(
    columns: (auto, 1fr),
    column-gutter: 0.7em,
    row-gutter: 1.1em,
    ..tâches
        .map(t => (
            checkbox,
            {
                markup(t.texte)
                if t.détail.len() > 0 {
                    list(spacing: 0.8em, ..t.détail.map(markup))
                }
            },
        ))
        .flatten()
)

// Une longue liste de tâches sans détail se lit mieux sur deux colonnes, de
// haut en bas puis de gauche à droite, qu'en tout petit sur une seule.
#let _tâches(tâches) = {
    if tâches.len() > 16 and tâches.all(t => t.détail.len() == 0) {
        let moitié = calc.ceil(tâches.len() / 2)
        grid(
            columns: (1fr, 1fr),
            column-gutter: 1.5em,
            _liste(tâches.slice(0, moitié)), _liste(tâches.slice(moitié)),
        )
    } else {
        _liste(tâches)
    }
}

#let _contenu(groupe) = {
    grid(
        columns: (auto, 1fr),
        column-gutter: 0.8em,
        align: (left + horizon, left + horizon),
        box(
            fill: black,
            radius: 4pt,
            inset: (x: 0.35em, y: 0.3em),
            text(size: 2.4em, weight: "bold", fill: white, top-edge: "cap-height", bottom-edge: "baseline", groupe.lettre),
        ),
        {
            text(size: 1.25em, weight: "bold", groupe.élèves.join(", "))
            linebreak()
            text(size: 0.85em, fill: luma(35%), données.titre)
        },
    )
    v(0.4em)
    line(length: 100%, stroke: 0.6pt)
    v(0.4em)
    _tâches(groupe.tâches)
}

// Une feuille de route tient sur son A5 : on la rétrécit au besoin, et on
// s'arrête plutôt que d'imprimer un texte illisible ou coupé.
#let _feuille(groupe) = context {
    let place = (width: _largeur - 2 * _marge, height: _hauteur - 2 * _marge)
    let taille = 13pt
    while (
        taille > 8pt
            and measure(block(width: place.width, text(size: taille, _contenu(groupe)))).height > place.height
    ) {
        taille -= 0.5pt
    }
    if measure(block(width: place.width, text(size: taille, _contenu(groupe)))).height > place.height {
        panic("groupe " + groupe.lettre + " : trop de tâches pour une page A5")
    }
    block(width: _largeur, height: _hauteur, inset: _marge, text(size: taille, _contenu(groupe)))
}

#grid(
    columns: (_largeur, _largeur),
    rows: _hauteur,
    // Le trait de coupe.
    stroke: (x, _) => if x == 1 { (left: (paint: luma(60%), thickness: 0.4pt, dash: "dashed")) },
    ..données.groupes.map(_feuille)
)
