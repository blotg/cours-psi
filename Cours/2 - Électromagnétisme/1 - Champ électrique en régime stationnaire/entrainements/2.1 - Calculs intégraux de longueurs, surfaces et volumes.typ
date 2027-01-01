#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.1",
    titre: "Calculs intégraux de longueurs, surfaces et volumes",
    durée: 1,
)

#set list(spacing: 0.75em)
On rappelle les déplacements élémentaires dans chacun des trois systèmes de coordonnées :
- en coordonnées cartésiennes : $va(dd(ell)) = dd(x) ex + dd(y) ey + dd(z) ez$ ;
- en coordonnées cylindriques (ou cylindro-polaires) : $va(dd(ell)) = dd(r) er + r dd(theta) etheta + dd(z) ez$ ;
- en coordonnées sphériques : $va(dd(ell)) = dd(r) er + r dd(theta) etheta + r sin(theta) dd(phi) ephi$.

#question(réponse: [$dd(cal(C)) = R dd(theta)$])[
    Exprimer l'élément de circonférence $dd(cal(C))$ d'un disque de rayon $R$.
][
    En coordonnées cylindriques, $r = R$ et $z$ sont constants le long du cercle : $dd(r)$ et $dd(z)$ sont nuls, donc $dd(cal(C)) = R dd(theta)$.
]

#question(réponse: [$cal(C) = 2 pi R$])[
    Grâce à un calcul intégral, retrouver la circonférence d'un cercle de rayon $R$.
][
    $ cal(C) = integral_0^(2 pi) R dd(theta) = R [theta]_0^(2 pi) = 2 pi R $
]

#question(réponse: [$dd(cal(S)) = r dd(r) dd(theta)$])[
    En coordonnées cylindriques, exprimer l'aire $dd(cal(S))$ de l'élément de surface orthogonal à $ez$.
][
    $z$ est constant. On multiplie les déplacements élémentaires suivant $er$ et $etheta$ : $dd(cal(S)) = r dd(r) dd(theta)$.
]

#question(réponse: [$cal(S) = pi R^2$])[
    Grâce à un calcul d'intégrale, retrouver la surface d'un disque de rayon $R$.
][
    $
        cal(S) = integral_(r=0)^R integral_(theta=0)^(2 pi) r dd(r) dd(theta) = integral_0^R r dd(r) times integral_0^(2 pi) dd(theta) = [r^2/2]_0^R [theta]_0^(2 pi) = R^2/2 times 2 pi = pi R^2
    $
]

#question(réponse: [$cal(V) = 4/3 pi R^3$])[
    Grâce à un calcul d'intégrale, retrouver le volume d'une boule de rayon $R$.
][
    En coordonnées sphériques, le volume élémentaire est le produit des trois déplacements élémentaires :
    $
        cal(V) & = integral_(r=0)^R integral_(theta=0)^pi integral_(phi=0)^(2 pi) r^2 sin(theta) dd(r) dd(theta) dd(phi) = integral_0^R r^2 dd(r) times integral_0^pi sin(theta) dd(theta) times integral_0^(2 pi) dd(phi) \
        & = [r^3/3]_0^R times [-cos(theta)]_0^pi times [phi]_0^(2 pi) = R^3/3 times 2 times 2 pi = 4/3 pi R^3
    $
]
