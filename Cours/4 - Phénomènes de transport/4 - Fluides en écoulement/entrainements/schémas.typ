// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// L'aile fait toujours le même angle ε avec l'axe de l'avion (26.12).
#let ε = 11deg

// La silhouette d'un avion vu de côté, à poser dans un canvas : son axe (incliné
// de `axe` sur l'horizontale) passe par l'origine, où l'aile le croise.
#let silhouette(axe, hélice: true, demi: 1.5) = {
    import cetz.draw: line
    let trait = 1.3pt
    let nez = (axe, demi)
    let queue = (axe + 180deg, demi)
    line(queue, nez, stroke: trait)
    line((axe + ε, 0.75), (axe + ε + 180deg, 0.75), stroke: trait)
    line(queue, (rel: (axe + 113deg, 0.75), to: queue), stroke: trait)
    if hélice {
        line((rel: (axe + 90deg, 0.38), to: nez), (rel: (axe - 90deg, 0.38), to: nez), stroke: trait)
    }
}
