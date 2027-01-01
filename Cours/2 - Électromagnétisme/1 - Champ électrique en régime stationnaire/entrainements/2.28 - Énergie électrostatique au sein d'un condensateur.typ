#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "2.28",
    titre: "Énergie électrostatique au sein d'un condensateur",
    durée: 1,
    lettres: false,
)

Soit un condensateur sphérique dont l'armature interne est une sphère de rayon $R$ et l'armature externe une sphère de rayon $R + h$. Le champ électrique entre les deux armatures est $va(E) = -Q/(4 pi epsilon_0 r^2) er$, avec $-Q$ la charge portée par l'armature interne. L'énergie électrostatique stockée entre les armatures du condensateur est
$ cal(E) = integral_(r=R)^(R+h) integral_(theta=0)^pi integral_(phi=0)^(2 pi) (epsilon_0 va(E)^2)/2 r^2 sin(theta) dd(r) dd(theta) dd(phi) $

#question(réponse: [$cal(E) = Q^2/(8 pi epsilon_0) h/(R (R + h))$])[
    Exprimer $cal(E)$ en fonction de $R$, $h$, $Q$ et $epsilon_0$.
][
    On sépare les variables, avec $epsilon_0/2 va(E)^2 r^2 = Q^2/(32 pi^2 epsilon_0 r^2)$ :
    $
        cal(E) & = Q^2/(32 pi^2 epsilon_0) integral_R^(R+h) dd(r)/r^2 times integral_0^pi sin(theta) dd(theta) times integral_0^(2 pi) dd(phi) = Q^2/(32 pi^2 epsilon_0) [-1/r]_R^(R+h) times 2 times 2 pi \
               & = Q^2/(8 pi epsilon_0) (1/R - 1/(R + h)) = Q^2/(8 pi epsilon_0) h/(R (R + h))
    $
]
