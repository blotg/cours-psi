#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.9",
    titre: "Quelle est la diffusion la plus rapide ?",
    durée: 1,
    sans-calculatrice: true,
)

// Cahier : les coefficients du limonène et de la vanilline sont échangés, ce qui
// fait de la vanilline la note de tête et du limonène la note de fond, à l'inverse
// de la parfumerie réelle.
#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        La composition de nombreux parfums respecte une structure de « pyramide olfactive » : notes de « tête », puis notes de « cœur » et enfin notes de « fond ». En effet, les produits les plus volatils s'évaporent plus vite et diffusent plus ; ce sont les notes de « tête ». Les produits un peu moins volatils viennent après ; ce sont les notes de « cœur ». Ceux qui ont peu de volatilité viennent en dernier ; ce sont les notes de « fond », qui persisteront le plus longtemps sur la peau.

        Le tableau ci-contre regroupe les caractéristiques des molécules olfactives constituant un parfum. Parmi ces composés, lequel correspond à la note :
    ],
    table(
        columns: 3,
        align: center + horizon,
        stroke: 0.5pt + luma(50%),
        inset: 0.45em,
        table.header[*Composé*][*Coefficient\ de diffusion*][*Ressenti*],
        [Géraniol], quan[7.5e-6 m^2/s], [Odeur florale\ (rose), fruitée],
        [Limonène], quan[4.1e-2 m^2/h], [Odeur douce,\ citronnée],
        [Vanilline], quan[2.1e2 cm^2/h], [Odeur de gousse\ de vanille],
    ),
)

#let D-limonène = 4.1e-2 / 3600
#let D-vanilline = 2.1e2 * 1e-4 / 3600

#set par(justify: false)
#grid(
    columns: (1.4fr, 0.7fr, 1fr),
    column-gutter: 1em,
    question(réponse: [Le limonène])[de tête ?][
        On convertit en #unit("m^2/s") : #num(D-limonène, chiffres: 2) pour le limonène et #num(D-vanilline, chiffres: 2) pour la vanilline. C'est donc le limonène, qui a le plus grand coefficient de diffusion.
    ],
    question(réponse: auto)[de cœur ?][Le géraniol.],
    question(réponse: [La vanilline])[de fond ?][La vanilline, qui a le plus petit coefficient de diffusion.],
)
