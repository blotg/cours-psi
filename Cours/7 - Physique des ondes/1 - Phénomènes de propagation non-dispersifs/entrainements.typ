#import "@local/prepa:0.1.1": *

#show: entrainements.with(infos: yaml("infos.yml"))

Dans les entrainements 7.1 à 7.18, on prend $c = #quan[3.00e8 m/s]$ pour la célérité de la lumière dans le vide, $mu_0 = 4 pi times 10^(-7) #unit("H/m")$ pour sa perméabilité et $epsilon_0 = #quan[9e-12 F/m]$ pour sa permittivité. On rappelle qu'en coordonnées cartésiennes $div va(A) = pdv(A_x, x) + pdv(A_y, y) + pdv(A_z, z)$, que $va(Delta) va(A) = Delta A_x ex + Delta A_y ey + Delta A_z ez$ et que
$ rot va(A) = (pdv(A_z, y) - pdv(A_y, z)) ex + (pdv(A_x, z) - pdv(A_z, x)) ey + (pdv(A_y, x) - pdv(A_x, y)) ez $

#include "entrainements/7.1 - Fréquence, longueur d'onde, vitesse de propagation.typ"
#include "entrainements/7.2 - Combat de grandeurs (I).typ"
#include "entrainements/7.3 - Combat de grandeurs (II).typ"
#include "entrainements/7.4 - Calcul de dérivées partielles (I).typ"
#include "entrainements/7.5 - Calcul de dérivées partielles (II).typ"
#include "entrainements/7.6 - Calcul d'opérateurs vectoriels (I).typ"
#include "entrainements/7.7 - Calcul d'opérateurs vectoriels (II).typ"
#include "entrainements/7.8 - Équation de propagation.typ"
#include "entrainements/7.9 - Représentation d'un signal.typ"
#include "entrainements/7.10 - Caractérisation d'une onde.typ"
#include "entrainements/7.11 - Onde représentée par son champ magnétique.typ"
#include "entrainements/7.15 - Onde plane en notation complexe.typ"
#include "entrainements/7.17 - Puissance d'une onde plane progressive.typ"
#include "entrainements/7.18 - Puissance d'une onde sphérique progressive.typ"
#include "entrainements/23.1 - Autour du logarithme décimal.typ"
#include "entrainements/23.2 - Intensité acoustique.typ"
#include "entrainements/23.3 - Bataille de vitesses.typ"
#include "entrainements/23.4 - Dérivée temporelle et gradient.typ"
#include "entrainements/23.5 - Vitesse et surpression.typ"
#include "entrainements/23.6 - Conditions aux limites.typ"
#include "entrainements/23.7 - Linéarisation.typ"
#include "entrainements/23.8 - Solutions de l'équation de d'Alembert.typ"
#include "entrainements/23.9 - Autour du débit volumique.typ"
#include "entrainements/23.10 - Variation de masse.typ"
