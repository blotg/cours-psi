#import "@local/prepa:0.1.1": *

#show: entrainements.with(infos: yaml("infos.yml"))

Selon les entrainements, la masse volumique du fluide est notée $rho$ ou $mu$. En coordonnées cartésiennes, on note un champ de vitesse sous la forme $va(v)(x, y, z, t) = v_x (x, y, z, t) ex + v_y (x, y, z, t) ey + v_z (x, y, z, t) ez$. On donne la masse volumique de l'eau $rho_"eau" = #quan[1.00e3 kg/m^3]$, sa masse molaire $M_"eau" = #quan[18.0 g/mol]$, la constante d'Avogadro $Na = #quan[6.02e23 /mol]$ et la constante des gaz parfaits $R = #quan[8.314 J/K/mol]$.

#include "entrainements/25.1 - Premiers calculs.typ"
#include "entrainements/25.2 - Bataille de débits.typ"
#include "entrainements/25.3 - Fluide mystérieux.typ"
#include "entrainements/25.4 - Débit dans une gaine rectangulaire.typ"
#include "entrainements/25.5 - Écoulement dans une conduite cylindrique.typ"
#include "entrainements/25.6 - Écoulement stationnaire ou non.typ"
#include "entrainements/25.7 - Caractère divergent d'un écoulement.typ"
#include "entrainements/25.10 - Accélération d'une particule de fluide.typ"
#include "entrainements/25.15 - Dérivée particulaire.typ"
#include "entrainements/26.1 - Libre parcours moyen.typ"
#include "entrainements/26.2 - Forces volumiques.typ"
#include "entrainements/26.3 - Forces pressantes de l'atmosphère.typ"
#include "entrainements/26.4 - Échelle mésoscopique et ordre de grandeur.typ"
#include "entrainements/26.5 - Forces de pression sur un barrage vertical.typ"
#include "entrainements/26.6 - Force de pression dans une vague.typ"
#include "entrainements/26.7 - Masse volumique d'un gaz parfait.typ"
#include "entrainements/26.8 - Calcul de pression.typ"
#include "entrainements/26.9 - Analyse du résultat.typ"
#include "entrainements/26.10 - Calcul de débits.typ"
#include "entrainements/26.11 - Écoulement laminaire dans une conduite.typ"
#include "entrainements/26.12 - Description du vol rectiligne.typ"
#include "entrainements/26.13 - Un avion.typ"
#include "entrainements/26.14 - Un planeur.typ"
