#import "@local/prepa:0.1.1": *

#show: exercice.with(
    titre: "Train à sustentation magnétique",
    ouvert: true,
)

Dans les trains à sustentation magnétique, le train lévite au-dessus des rails grâce à des forces magnétiques générées par des bobines supraconductrices placées dans le train. Pour que le train puisse léviter, le champ magnétique produit doit dépasser #quan[4 T].

#grid(
    columns: (1fr, 1fr),
    [
        Données sur le solénoïde
        - Diamètre : #quan[0.2 m]
        - Longueur : #quan[0.5 m]
        - Nombre de spires : #num("10000")
        - Diamètre du fil : #quan[2.0 mm]
    ],
    [
        Données sur le cuivre
        - Masse volumique : #quan[8.96 g/cm^3]
        - Capacité thermique massique : #quan[385 J/kg/K]
        - Résistivité électrique : #quan[1.68e-8 Ω m]
        - Température de fusion : #quan[1357 K]
    ],
)

#question(
    coups-de-pouce: (),
)[
    Expliquer pourquoi il n'est pas possible d'utiliser des bobines constituées de fils résistifs pour générer ce champ magnétique.
][
    Si on néglige les effets de bord (un peu limite ici car #quan[0.5 m] n'est pas très grand devant #quan[0.2 m] mais pas le choix pour pouvoir résoudre), $B = mu_0 N/l i$.

    #let B = 4
    #let mu0 = 4 * calc.pi * 1e-7
    #let N = 10000
    #let l = 0.5
    #let i = (B * l) / (mu0 * N)
    Pour obtenir un champ magnétique de #quan[4 T], il faut un courant $i = (B l)/(mu_0 N) = #qty(i, "A", chiffres: 2)$.

    Pour illustrer à quel point ce courant est grand pour un câble de #quan[2 mm] de diamètre, on va calculer le temps que mettrait ce câble à fondre sous l'effet de l'échauffement par effet Joule. Pour ce faire, on néglige tout échange thermique avec l'extérieur.

    #let D = 0.2
    #let d = 2e-3
    #let gamma-Cu = 1/1.68e-8
    #let S = calc.pi * calc.pow(d/2, 2)
    #let lfil = N * calc.pi * D
    #let Rfil = lfil / (gamma-Cu * S)
    Le fil, de diamètre $d$, a une longueur $ell_"fil" = N pi D = #qty(lfil / 1e3, "km", chiffres: 2)$ où $D$ est le diamètre du solénoïde. Sa résistance est $R = ell_"fil"/(gamma S) = (4 ell_"fil")/(gamma pi d^2) = #qty(Rfil, "O", chiffres: 2)$ et la puissance dissipée par effet Joule est $P = R i^2 = (4 ell_"fil")/(gamma pi d^2)((B l)/(mu_0 N))^2 = #qty(Rfil * i * i, "W", chiffres: 2)$.

    Le premier principe de la thermodynamique et l'équation calorique donnent $P dd(t) = mu V c dd(T) = mu pi (d/2)^2 ell_"fil" c dd(T)$ soit $dd(T)/dd(t) = (4P)/(mu pi d^2 ell_"fil" c)$. La longueur du fil se simplifie, car la puissance dissipée et la capacité thermique du fil lui sont toutes deux proportionnelles. Finalement,
    $
        T(t) = T_0 + (4P)/(mu pi d^2 ell_"fil" c) t = T_0 + 16/(gamma pi^2 mu d^4 c) ((B l)/(mu_0 N))^2 t
    $
    La fusion du cuivre a lieu lorsque $T(t) = T_f$ soit
    #let Tf = 1357
    #let T0 = 293
    #let mu-Cu = 8.96e3
    #let c = 385
    #let tf = (Tf - T0) * (gamma-Cu * mu-Cu * calc.pow(calc.pi,2) * calc.pow(d,4) *c)/16 * calc.pow((mu0 * N)/(B * l), 2)
    $
        t_f = (T_f - T_0) (gamma mu pi^2 d^4 c)/16 ((mu_0 N)/(B l))^2 = #qty(tf, "s", chiffres: 2)
    $
    Sans système de refroidissement, le fil fondrait en moins d'une minute et demie. Il est plus aisé d'utiliser des bobines supraconductrices qui n'ont pas de résistance électrique et donc pas d'échauffement par effet Joule.
]
