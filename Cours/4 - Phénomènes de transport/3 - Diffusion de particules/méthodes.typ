#import "@local/prepa:0.1.1": *

= Faire un bilan de particules avec terme source
Pour établir l'équation vérifiée par la densité particulaire $n(r,t)$ en coordonnées cylindriques ou sphériques :
+ Choisir comme système la coquille comprise entre $r$ et $r+dd(r)$. Exprimer son volume $dd(V)$.
+ Exprimer le nombre de particules qui entrent en $r$ et qui sortent en $r+dd(r)$ entre $t$ et $t+dd(t)$. Attention, l'aire de la surface traversée dépend de $r$ !
+ Exprimer le nombre de particules créées dans le système : $a dd(V) dd(t)$, avec $a<0$ si les particules sont consommées.
+ Écrire que la variation du nombre de particules $pdv(n, t) dd(V) dd(t)$ est égale au nombre de particules qui entrent, moins celles qui sortent, plus celles qui sont créées.
+ Diviser par $dd(V) dd(t)$, puis utiliser la loi de Fick.

#application[
    On se place en coordonnées cylindriques et on suppose que les grandeurs ne dépendent que de $r$ et de $t$. Les particules sont créées avec un taux volumique $a$. En effectuant un bilan sur une coquille cylindrique d'épaisseur infinitésimale, déterminer l'équation de diffusion.
]

#application[
    On se place en coordonnées sphériques et on suppose que les grandeurs ne dépendent que de $r$ et de $t$. Les particules sont absorbées : le nombre de particules absorbées par unité de temps et de volume est $k n$. En effectuant un bilan sur une coquille sphérique d'épaisseur infinitésimale, déterminer l'équation de diffusion.
]
