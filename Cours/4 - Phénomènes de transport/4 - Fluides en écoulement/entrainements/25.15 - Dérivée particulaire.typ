#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "25.15",
    titre: "Dérivée particulaire",
    durée: 3,
    lettres: false,
)

La dérivée particulaire d'un champ scalaire ou vectoriel $Psi$ s'exprime : $partdv(Psi) = pdv(Psi, t) + (va(v) dot va(nabla)) Psi$.

On s'intéresse au champ de vitesse suivant : $va(v)(x, y, z, t) = vec(2 x - 3 z, 0, 3 x - 2 z) K exp(-t/tau)$.

#question(réponse: [$va(a) = vec(gap: #0.5em, (3 z - 2 x)/tau - 5 x K exp(-t/tau), 0, (2 z - 3 x)/tau - 5 z K exp(-t/tau)) K exp(-t/tau)$])[
    Calculer le vecteur accélération $va(a) = partdv(va(v))$.
][
    On projette $va(a) = pdv(va(v), t) + (va(v) dot va(nabla)) va(v)$ sur la base cartésienne. Comme $v_y = 0$ :
    $
        a_x & = pdv(v_x, t) + v_x pdv(v_x, x) + v_z pdv(v_x, z) \
            & = (3 z - 2 x)/tau K exp(-t/tau) + (2 (2 x - 3 z) - 3 (3 x - 2 z)) K^2 exp(-(2 t)/tau) \
            & = ((3 z - 2 x)/tau - 5 x K exp(-t/tau)) K exp(-t/tau)
    $
    $
        a_y & = 0 \
        a_z & = pdv(v_z, t) + v_x pdv(v_z, x) + v_z pdv(v_z, z) \
            & = (2 z - 3 x)/tau K exp(-t/tau) + (3 (2 x - 3 z) - 2 (3 x - 2 z)) K^2 exp(-(2 t)/tau) \
            & = ((2 z - 3 x)/tau - 5 z K exp(-t/tau)) K exp(-t/tau)
    $
    #block(width: 100%, breakable: false)[
        Finalement,
        $ va(a)(x, y, z, t) = vec(gap: #0.5em, (3 z - 2 x)/tau - 5 x K exp(-t/tau), 0, (2 z - 3 x)/tau - 5 z K exp(-t/tau)) K exp(-t/tau) $
    ]
]
