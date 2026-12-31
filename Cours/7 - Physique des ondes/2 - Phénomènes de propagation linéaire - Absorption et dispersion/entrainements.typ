#import "@local/prepa:0.1.1": *

#show: entrainements.with(infos: yaml("infos.yml"))

L'unité imaginaire est notée $i$ dans les entrainements 8.9 à 8.13, où $va(j)$ désigne la densité de courant, et $j$ dans les suivants. On rappelle que $epsilon_0 mu_0 c^2 = 1$, ainsi que les équations de Maxwell :
$ div va(E) = rho/epsilon_0 wide div va(B) = 0 wide rot va(E) = -pdv(va(B), t) wide rot va(B) = mu_0 va(j) + epsilon_0 mu_0 pdv(va(E), t) $

#include "entrainements/8.9 - Relation de dispersion.typ"
#include "entrainements/8.10 - Établir une équation d'onde.typ"
#include "entrainements/8.11 - Vérification des équations de Maxwell (I).typ"
#include "entrainements/8.12 - Vérification des équations de Maxwell (II).typ"
#include "entrainements/8.13 - Onde progressive ou onde évanescente.typ"
#include "entrainements/8.14 - Courbes et expressions.typ"
#include "entrainements/24.1 - Nombre d'onde complexe.typ"
#include "entrainements/24.2 - Reconnaitre une onde.typ"
#include "entrainements/24.3 - Bataille de vitesses.typ"
#include "entrainements/24.4 - Solutions de l'équation de d'Alembert.typ"
#include "entrainements/24.5 - Propagation idéale.typ"
#include "entrainements/24.6 - Dispersion ou absorption.typ"
#include "entrainements/24.7 - Ondes sonores dans un fluide.typ"
#include "entrainements/24.8 - Vitesse de phase.typ"
#include "entrainements/24.9 - Relation de Klein-Gordon.typ"
#include "entrainements/24.10 - Vitesse de groupe.typ"
#include "entrainements/24.13 - Cavité électromagnétique.typ"
#include "entrainements/24.14 - Profondeur de pénétration.typ"
#include "entrainements/24.16 - Propagation diffusive.typ"
