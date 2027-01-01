#import "@local/prepa:0.1.1": *
#import "schémas.typ"
#import "schémas.typ": angle, bleu, dipôle-AB, dipôle-ApBp, fresnel, rouge, vecteur

#show: entrainement.with(
    numéro: "19.7",
    titre: "Diagramme pour associations hybrides",
    durée: 3,
)

#grid(
    columns: (1fr, auto, auto),
    column-gutter: 1.5em,
    [
        On considère les deux dipôles ci-contre, alimentés par une tension de pulsation $omega = #quan[1.0e4 rad/s]$ et de valeur efficace #quan[100 V].

        On donne les valeurs des modules des impédances de chacun des dipôles : $abs(underline(Z)_"AB") = #quan[16 Ω]$ et $abs(underline(Z)_(upright(A)' upright(B)')) = #quan[7.9 Ω]$.
    ],
    dipôle-AB,
    dipôle-ApBp,
)

#question(réponse: [$cos(phi_1) = #num("0.71")$])[
    Pour le dipôle AB, calculer le facteur de puissance $cos(phi_1)$ de l'association résistance et condensateur en parallèle dont on notera l'impédance équivalente $underline(Z)_(R C)$. _On prendra $R = #quan[10 Ω]$ et $C = #quan[10 uF]$._
][
    $underline(Z)_(R C) = R/(1 + j R C omega) = 10/(1 + j) thick unit("Ω") = 5 (1 - j) thick unit("Ω")$, donc $abs(underline(Z)_(R C)) = #quan[7.1 Ω]$ et $cos(phi_1) = Re(underline(Z)_(R C))/abs(underline(Z)_(R C)) = 1/sqrt(2) = #num("0.71")$.
]

// RI horizontal, puis Z_RC I : le bout du second vecteur est donné. Dans b), il
// est à l'échelle : (0,5 ; -0,5) pour RI = 1. Celui du cahier était trop long.
#let mailles(dx, dy, Z: (:), φ: (0, 0), φ1: (0, 0), rayon: 0.45) = fresnel({
    let u = 2
    let (x, y) = (u + dx * u, dy * u)
    let s = if dy > 0 { 1 } else { -1 }
    schémas.axe((u, 0), longueur: 0.9)
    vecteur((0, 0), (u, 0), $R va(I)$, couleur: rouge, ancre: if s > 0 { "north" } else { "south" })
    vecteur((u, 0), (x, y), $underline(Z)_(R C) va(I)$, couleur: bleu, ..(ancre: "west") + Z)
    vecteur((0, 0), (x, y), $va(U)$, ancre: if s > 0 { "south" } else { "north" }, place: 40%)
    angle((0, 0), 1.6, 0deg, calc.atan2(x, y), $phi$, φ)
    angle((u, 0), rayon, 0deg, calc.atan2(dx, dy), $phi_1$, φ1)
})
#question(réponse: [ⓑ])[
    En utilisant la loi des mailles et en calculant la valeur de la tension aux bornes de $underline(Z)_(R C)$, choisir le schéma de Fresnel qui représente correctement la situation. Le vecteur intensité $va(I)$ constitue la référence et $va(U)$ la tension aux bornes de AB.
    #choix(
        mailles(0.4, 0.4, φ: (1.76, 0.23), φ1: (2.35, -0.2), Z: (place: 60%, écart: 0.16)),
        mailles(0.5, -0.5, φ: (1.8, -0.23), φ1: (2.4, 0.2), Z: (place: 50%, écart: 0.14)),
        mailles(0.03, -0.28, φ: (1.8, -0.17), φ1: (2.35, 0.2), Z: (place: 100%, écart: 0.12), rayon: 0.35),
    )
][
    // Cahier : I = 12,7 A (100 V divisés par 7,9 Ω, le module de l'autre dipôle),
    // U_R = 127 V, U_RC = 89,8 V et φ₁ = 45°.
    Réponse ⓑ. $I = U/abs(underline(Z)_"AB") = #quan[100 V]/#quan[16 Ω] = #quan[6.3 A]$. On a donc $R I = #quan[63 V]$ et $abs(underline(Z)_(R C)) I = #quan[45 V]$. L'argument de $underline(Z)_(R C)$ est $phi_1 = #quan[-45 °]$ : cette seconde tension est en retard de #quan[45 °] sur $va(I)$.
]

#question(réponse: [$cos(phi_2) = #num("0.45")$])[
    Pour le dipôle $upright(A)' upright(B)'$, calculer le facteur de puissance $cos(phi_2)$ de l'association résistance et bobine en série. _On prendra $R = #quan[10 Ω]$ et $L = #quan[2.0 mH]$._
][
    $underline(Z)_(R L) = R + j L omega = 10 (1 + 2 j) thick unit("Ω")$, donc $abs(underline(Z)_(R L)) = #quan[22 Ω]$ et $cos(phi_2) = Re(underline(Z)_(R L))/abs(underline(Z)_(R L)) = 1/sqrt(5) = #num("0.45")$.
]

// À l'échelle : U/Z_RL vaut (0,2 ; ∓0,4) pour U/R = 1.
// Cahier : φ et φ₂ y sont orientés de U vers l'intensité. On les oriente de
// l'intensité vers U, car φ est l'argument de l'impédance.
#let nœuds(s) = fresnel({
    let u = 2
    let (x, y) = (1.2 * u, s * 0.4 * u)
    schémas.axe((u, 0), longueur: 1)
    vecteur((0, 0), (u, 0), $va(U)\/R$, couleur: rouge, ancre: if s > 0 { "north" } else { "south" })
    vecteur((u, 0), (x, y), $va(U)\/underline(Z)_(R L)$, couleur: bleu, ancre: "west", place: 85%)
    vecteur((0, 0), (x, y), $va(I)$, ancre: if s > 0 { "south" } else { "north" }, place: 40%)
    let α = calc.atan2(x, y)
    angle((0, 0), 1.3, α, 0deg, $phi$, (1.5, s * 0.24))
    angle((u, 0), 0.4, s * calc.atan(2), 0deg, $phi_2$, (2.6, s * 0.22))
})
#question(réponse: [ⓑ])[
    En utilisant la loi des nœuds, choisir le schéma de Fresnel qui représente correctement la situation. Le vecteur tension $va(U)$ constitue la référence et $va(I)$ l'intensité du courant circulant entre $upright(A)'$ et $upright(B)'$.
    #choix(nœuds(1), nœuds(-1))
][
    // Cahier : réponse ⓐ, avec « I_RL est déphasée de l'angle φ₂ = 63° ». Mais
    // I_RL = U/Z_RL a pour argument -φ₂ : dans une bobine, le courant est en retard.
    Réponse ⓑ. L'intensité dans la résistance, $U/R = #quan[10 A]$, est en phase avec $U$. L'intensité dans la branche $R L$ vaut $U/abs(underline(Z)_(R L)) = #quan[4.5 A]$ et son argument est $-phi_2 = #quan[-63 °]$ : cette branche est inductive, son courant est en retard sur $U$.
]
