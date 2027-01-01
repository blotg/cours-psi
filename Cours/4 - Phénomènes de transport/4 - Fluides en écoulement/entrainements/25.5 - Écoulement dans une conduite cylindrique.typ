#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "25.5",
    titre: "Écoulement dans une conduite cylindrique",
    durée: 2,
)

On considère un fluide incompressible, de masse volumique $rho$, en écoulement dans une conduite cylindrique de rayon $R$ et d'axe $(O z)$. L'écoulement peut être décrit par un champ de vitesse de type « Poiseuille cylindrique » :
$ va(v)("M") = V_0 (1 - r^2/R^2) ez $
où $V_0$ est une constante. On note $v$ la norme du vecteur vitesse.

#question(réponse: [ⓑ])[
    Quelle est la formule correcte pour calculer le débit massique à travers une section droite de cet écoulement ?
    #choix[$D_m = integral_0^(2 pi) integral_0^R rho v times r^2 dd(r) dd(theta)$][$D_m = integral_0^(2 pi) integral_0^R rho v times r dd(r) dd(theta)$][$D_m = integral_0^pi integral_0^R rho v times r dd(r) dd(theta)$]
][
    Réponse ⓑ. La formule ⓐ n'est pas homogène : $r^2 dd(r) dd(theta)$ est homogène à un volume, et non à une surface. La formule ⓒ ne couvre que la moitié de la section : il faut intégrer $theta$ de $0$ à $2 pi$.
]

#question(réponse: [$D_m = pi/2 rho V_0 R^2$])[
    Exprimer dans ce cas le débit massique, en fonction de $rho$, $V_0$ et $R$.
][
    $
        D_m = integral.double_S rho va(v) dot va(dd(S)) = rho V_0 integral_0^(2 pi) dd(theta) integral_0^R (1 - r^2/R^2) r dd(r) = 2 pi rho V_0 [r^2/2 - r^4/(4 R^2)]_0^R = pi/2 rho V_0 R^2
    $
]
