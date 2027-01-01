#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "25.2",
    titre: "Bataille de débits",
    durée: 1,
    lettres: false,
)

#question(réponse: [ⓑ])[
    Parmi ces trois écoulements, quel est celui dont le débit volumique est le plus grand ?
    #choix[#quan[100 kg] d'eau durant #quan[50 min]][#quan[0.2 mol] d'eau durant #quan[3.0 ms]][#quan[18 m^3] d'eau durant 2 jours]
][
    #set list(spacing: 1.2em)
    Réponse ⓑ. On calcule les trois débits en #unit("m^3/s") :
    - ⓐ : $display(#quan[100 kg]/(#quan[1.00e3 kg/m^3] times 50 times #quan[60 s])) = #qty(100 / 1e3 / 3000, "m^3/s", chiffres: 2)$
    - ⓑ : $display((#quan[0.2 mol] times #quan[18.0e-3 kg/mol])/(#quan[1.00e3 kg/m^3] times #quan[3.0e-3 s])) = #qty(0.2 * 18e-3 / 1e3 / 3e-3, "m^3/s", chiffres: 2)$
    - ⓒ : $display(#quan[18 m^3]/(2 times 24 times #quan[3600 s])) = #qty(18 / (2 * 24 * 3600), "m^3/s", chiffres: 2)$
]
