// Schémas communs à plusieurs entrainements du chapitre.
#import "@local/prepa:0.1.1": *

// À utiliser dans un canvas : une charge ponctuelle, repérée par son signe.
#let charge(position, signe, rayon: 0.2) = {
    import cetz.draw: *
    let couleur = if signe == "+" { red } else { blue }
    circle(position, radius: rayon, fill: couleur, stroke: 0.6pt)
    let d = 0.55 * rayon
    line((rel: (-d, 0), to: position), (rel: (d, 0), to: position), stroke: 0.8pt + white)
    if signe == "+" { line((rel: (0, -d), to: position), (rel: (0, d), to: position), stroke: 0.8pt + white) }
}

// À utiliser dans un canvas : la base (ex, ey), avec ez vers le lecteur.
#let base(origine, longueur: 0.6, rayon: 0.12) = {
    import cetz.draw: *
    let flèche = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.6pt)
    line(origine, (rel: (longueur, 0), to: origine), ..flèche)
    line(origine, (rel: (0, longueur), to: origine), ..flèche)
    circle(origine, radius: rayon, fill: white, stroke: 0.6pt)
    circle(origine, radius: 0.3 * rayon, fill: black)
    content((rel: (longueur, 0), to: origine), anchor: "west", padding: 0.06, $ex$)
    content((rel: (0, longueur), to: origine), anchor: "south", padding: 0.06, $ey$)
    content((rel: (-0.7 * rayon, -0.7 * rayon), to: origine), anchor: "north-east", padding: 0.04, $ez$)
}

// L'allure d'une courbe : des axes sans graduation et une ligne de points.
// `repères` : les abscisses particulières, sous la forme (x, nom, décalage du nom) ;
// `x-nom` : la position du nom de la courbe.
#let allure(points, nom, largeur: 2.6, y: (0, 1.45), repères: (), ordonnée: $E_r (r)$, abscisse: $r$, x-nom: auto) = canvas(
    length: 1cm,
    {
        import cetz.draw: *
        let axe = (mark: (end: ">", fill: black, scale: 0.6), stroke: 0.5pt)
        let (bas, haut) = y
        for (x, texte, décalage) in repères {
            line((x, bas), (x, haut), stroke: (dash: "dashed", thickness: 0.5pt))
            content((rel: décalage, to: (x, 0)), texte)
        }
        line((0, 0), (largeur, 0), ..axe)
        line((0, bas), (0, haut), ..axe)
        content((largeur, 0), anchor: "west", padding: 0.06, abscisse)
        content((0, haut), anchor: "south", padding: 0.06, ordonnée)
        line(..points, stroke: 1.2pt + red)
        content((if x-nom == auto { largeur * 0.62 } else { x-nom }, haut + 0.18), nom)
    },
)
