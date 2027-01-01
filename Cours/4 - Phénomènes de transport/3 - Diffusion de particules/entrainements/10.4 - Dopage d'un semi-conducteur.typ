#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "10.4",
    titre: "Dopage d'un semi-conducteur",
    durée: 2,
)

// Le cahier écrit « N atomes de dopage » ; or ∫ n dx, avec n en m⁻³, est un
// nombre d'atomes par unité de surface.
Pour doper un semi-conducteur, on dépose, à $t = 0$ en $x = 0$, $N$ atomes de dopage par unité de surface. En se plaçant dans le cas d'une diffusion unidimensionnelle suivant l'axe $(O x)$, on peut montrer que la densité particulaire d'atomes de dopage s'écrit à l'instant $t$ et à l'abscisse $x$ :
$ n(x, t) = K/sqrt(t) exp(-(a x^2)/t) $
À tout instant, le nombre total $N$ d'atomes de dopage par unité de surface vérifie l'égalité
$ N = integral_0^(+infinity) n(x, t) dd(x) = alpha op("erf")(+infinity) quad "où, par définition," quad op("erf")(u) = 2/sqrt(pi) integral_0^u exp(-x^2) dd(x) $

#question(réponse: [$dd(x) = dd(u) sqrt(t/a)$])[
    Pour le changement de variable $u = x sqrt(a/t)$, exprimer $dd(x)$ en fonction de $dd(u)$ (à $t$ fixé).
][
    $x = u sqrt(t/a)$, donc $dd(x) = dd(u) sqrt(t/a)$.
]

#question(réponse: [$N = K/2 sqrt(pi/a) op("erf")(+infinity)$])[
    En déduire l'expression de $N$ en fonction de $K$, $a$ et $op("erf")(+infinity)$.
][
    Comme $u^2 = (a x^2)/t$,
    $
        N = integral_0^(+infinity) K/sqrt(t) exp(-(a x^2)/t) dd(x) = integral_0^(+infinity) K/sqrt(t) exp(-u^2) sqrt(t/a) dd(u) = K/sqrt(a) integral_0^(+infinity) exp(-u^2) dd(u) = K/2 sqrt(pi/a) op("erf")(+infinity)
    $
]

#question(réponse: [$alpha = K/2 sqrt(pi/a)$])[
    En déduire l'expression de $alpha$ en fonction de $K$ et $a$.
][
    Par identification, $alpha = K/2 sqrt(pi/a)$.
]
