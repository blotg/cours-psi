#import "@local/prepa:0.1.1": *

#show: entrainements.with(infos: yaml("infos.yml"))

Dans tous ces entrainements, sauf mention contraire, la température est de #quan[25 °C] et le potentiel de Nernst du couple Ox/Red, de demi-équation électronique $alpha "Ox" + n e^- + beta ce("H+") = gamma "Red" + delta ce("H2O")$, s'écrit
$ E = E^circ + #num("0.06")/n log((a_"Ox"^alpha ce("[H+]")^beta)/a_"Red"^gamma) $
On donne la constante de Faraday $cal(F) = e Na = #quan[96500 C/mol]$ et la constante des gaz parfaits $R = #quan[8.314 J/K/mol]$.

#include "entrainements/29.1 - Potentiel à l'abandon.typ"
#include "entrainements/29.2 - Domaine de prédominance, domaine d'existence.typ"
#include "entrainements/29.3 - Parties anodique et cathodique de la courbe i(E).typ"
#include "entrainements/29.4 - Courbe i(E) de Fe3+ et Fe2+.typ"
#include "entrainements/29.5 - Surpotentiels anodique et cathodique.typ"
#include "entrainements/29.6 - Calcul de surpotentiels à partir du potentiel à l'abandon.typ"
#include "entrainements/29.7 - Courbe i(E) de l'eau.typ"
#include "entrainements/29.8 - Courbe i(E) de Cu2+ et Cu.typ"
#include "entrainements/29.9 - Détermination graphique d'un couple.typ"
#include "entrainements/29.10 - Courbe i(E) du couple IO3- et I2.typ"
#include "entrainements/30.1 - Pile Daniell.typ"
#include "entrainements/30.2 - Détermination d'un surpotentiel.typ"
#include "entrainements/30.3 - Charge échangée au cours d'une réaction.typ"
#include "entrainements/30.4 - Thermodynamique de la corrosion.typ"
#include "entrainements/30.5 - Passivation.typ"
#include "entrainements/30.6 - Corrosion d'une lame de magnésium.typ"
#include "entrainements/30.7 - Corrosion différentielle.typ"
#include "entrainements/30.8 - Détermination d'un courant de corrosion.typ"
#include "entrainements/30.9 - Vitesse de corrosion d'une pièce en fer.typ"
#include "entrainements/30.10 - Vitesse de corrosion d'une lamelle de cuivre.typ"
#include "entrainements/31.1 - Durée de fonctionnement et capacité électrique d'une pile.typ"
#include "entrainements/31.2 - Au bout d'une heure de fonctionnement.typ"
#include "entrainements/31.3 - Demi-équations et équation de fonctionnement.typ"
#include "entrainements/31.4 - Polarité et tension à vide.typ"
#include "entrainements/31.5 - Constante d'équilibre et potentiels standard.typ"
#include "entrainements/31.6 - Expression d'un potentiel standard à partir de deux autres.typ"
#include "entrainements/31.7 - Écriture de la réaction d'une électrolyse.typ"
#include "entrainements/31.8 - Bilan de matière d'une électrolyse.typ"
#include "entrainements/31.9 - Bilan énergétique d'une électrolyse.typ"
#include "entrainements/31.10 - Récupération d'or par électrolyse.typ"
#include "entrainements/31.11 - Analyse du diagramme courant-potentiel.typ"
#include "entrainements/31.12 - Identification de la réaction d'électrolyse.typ"
#include "entrainements/31.13 - Application à la métallurgie.typ"
#include "entrainements/31.14 - Charge totale d'une pile.typ"
