#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.22",
    titre: "Charge totale et charge moyenne",
    durée: 3,
)

La charge totale d'une distribution occupant un volume $V$ s'exprime comme $Q = integral.triple_((V)) rho dd(V)$ avec $rho$ la densité volumique de charge et $dd(V)$ le volume élémentaire, dont les expressions en coordonnées cartésiennes, cylindriques et sphériques sont respectivement $dd(V) = dd(x) dd(y) dd(z)$, $dd(V) = r dd(r) dd(theta) dd(z)$ et $dd(V) = r^2 sin(theta) dd(r) dd(theta) dd(phi)$.

Déterminer la charge totale et la densité volumique de charge moyenne $rho_"m" = Q slash V$ des distributions ci-dessous. _On notera que $rho_0$ est une constante homogène à une densité volumique de charge._

#question(réponse: [$rho_"m" = 2/3 rho_0$])[
    Un pavé, d'épaisseur $2 H$ selon la direction $ez$ ($-H <= z <= +H$) et de base d'aire $cal(A)$, a une densité volumique de charge $rho(x, y, z) = rho_0 (1 - z^2/H^2)$.
][
    On sépare les variables :
    $ Q = rho_0 integral.double_cal(A) dd(S) times integral_(-H)^H (1 - z^2/H^2) dd(z) = rho_0 cal(A) [z - z^3/(3 H^2)]_(-H)^H = 4/3 rho_0 cal(A) H $
    Le volume du pavé est $2 H cal(A)$, donc $rho_"m" = 2/3 rho_0$.
]

#question(réponse: [$rho_"m" = rho_0/2$])[
    Un cylindre, de rayon $R$ et de hauteur $H$, a une densité volumique de charge $rho(r, theta, z) = rho_0 (1 - r^2/R^2)$.
][
    // Cahier : crochet [r/2 − r⁴/(4R²)] ; la primitive de r est r²/2.
    On sépare les variables :
    $
        Q = rho_0 integral_0^R (r - r^3/R^2) dd(r) times integral_0^(2 pi) dd(theta) times integral_0^H dd(z) = rho_0 [r^2/2 - r^4/(4 R^2)]_0^R times 2 pi times H = rho_0 R^2/4 times 2 pi H = (rho_0 pi R^2 H)/2
    $
    Le volume du cylindre est $pi R^2 H$, donc $rho_"m" = rho_0/2$.
]

#question(réponse: [$rho_"m" = 0$])[
    L'espace (infini) a une densité volumique de charge $rho(r, theta, phi) = rho_0 R^2/r^2 exp(-r/R)$ où $R$ est une constante homogène à une distance.
][
    On sépare les variables :
    $
        Q = rho_0 R^2 integral_0^(+infinity) upright(e)^(-r slash R) dd(r) times integral_0^pi sin(theta) dd(theta) times integral_0^(2 pi) dd(phi) = rho_0 R^2 [-R upright(e)^(-r slash R)]_0^(+infinity) times 2 times 2 pi = 4 pi rho_0 R^3
    $
    Le volume de l'espace est infini mais la charge totale est finie, donc $rho_"m" = 0$.
]
