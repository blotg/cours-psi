"""Séance de TD en groupes : l'affiche à projeter et les feuilles de route.

À partir d'un YAML qui range les élèves par type de travail :

    Anglais:                # pour le professeur seulement
      élèves:
        -                   # une sous-liste : un groupe
          - Prénom
          - Prénom
        - Prénom            # à côté de sous-listes : un élève seul
      tâches:
        - Exercice 1
        - Donner le verso des flashcards:   # une tâche détaillée
            - Loi de Fick.

    Cahier:
      élèves:               # aucune sous-liste : un seul groupe
        - Prénom
        - Prénom
      tâches: [...]

ce module vérifie que chaque élève de la liste est dans un groupe et un seul,
tire au sort la lettre de chaque groupe, et compile deux PDF à côté du YAML.

Le YAML, la liste des élèves et les PDF portent des noms d'élèves : ils vivent
hors du dépôt, qui est public. Voir :func:`génère` pour le point d'entrée.
"""

import json
import re
from dataclasses import dataclass, field
from datetime import datetime
from pathlib import Path
from random import Random
from string import ascii_uppercase

from .chapitre import GABARITS, RACINE
from .tp import TP, Élève
from .typst import compile_fichier

# À côté du CSV des élèves, donc hors du dépôt : ceux qu'on n'appelle pas par
# le prénom de la liste (colonnes « Élève, Prénom d'usage », en « Prénom Nom »).
FICHIER_USAGES = "prénoms d'usage.csv"

_MOIS = (
    "janvier février mars avril mai juin juillet aout septembre octobre novembre décembre"
).split()


class ErreurGroupes(ValueError):
    """Le YAML ne répartit pas les élèves comme il faut."""


@dataclass
class Groupe:
    type: str
    élèves: list[str]
    tâches: list[dict] = field(default_factory=list)
    lettre: str = ""


# -- Lecture du YAML -------------------------------------------------------


def _groupes_d_élèves(élèves) -> list[list[str]]:
    """Les groupes d'un type de travail (cf. l'en-tête du module)."""
    élèves = [e for e in élèves or [] if e]
    if not any(isinstance(e, list) for e in élèves):
        return [[str(e) for e in élèves]] if élèves else []
    return [[str(m) for m in e if m] if isinstance(e, list) else [str(e)] for e in élèves]


def _tâches(tâches) -> list[dict]:
    """Chaque tâche en ``{"texte", "détail"}`` ; les lignes vides sont ignorées."""
    normales = []
    for tâche in tâches or []:
        if isinstance(tâche, dict):
            for texte, détail in tâche.items():
                détail = détail if isinstance(détail, list) else [détail]
                normales.append({"texte": str(texte), "détail": [str(d) for d in détail if d is not None]})
        elif tâche is not None:
            normales.append({"texte": str(tâche), "détail": []})
    return normales


def lit_groupes(source: Path) -> list[Groupe]:
    import yaml

    contenu = yaml.safe_load(source.read_text(encoding="utf-8")) or {}
    return [
        Groupe(type=str(type_), élèves=élèves, tâches=_tâches(bloc.get("tâches")))
        for type_, bloc in contenu.items()
        for élèves in _groupes_d_élèves(bloc.get("élèves"))
    ]


# -- Vérification ----------------------------------------------------------


def _clé(nom: str) -> str:
    return " ".join(nom.split()).casefold()


def _annuaire(chemin_élèves: Path) -> tuple[list[Élève], dict[str, list[Élève]]]:
    """Les élèves, et ceux que désigne chaque façon de les écrire.

    Un élève s'écrit par son prénom, suivi au besoin de tout ou partie des
    initiales de son nom (« Paul LM » pour Paul LE MEUR) ou de son nom entier.
    """
    from csv import DictReader

    élèves = TP(sujet="", élèves=chemin_élèves).élèves()

    usages: dict[str, str] = {}
    fichier = chemin_élèves.parent / FICHIER_USAGES
    if fichier.is_file():
        with open(fichier, newline="", encoding="utf-8") as f:
            usages = {_clé(l["Élève"]): l["Prénom d'usage"] for l in DictReader(f, skipinitialspace=True)}
        inconnus = usages.keys() - {_clé(é.nom_complet) for é in élèves}
        if inconnus:
            raise ErreurGroupes(f"{fichier.name} : absent de {chemin_élèves.name}, « {' », « '.join(inconnus)} »")

    annuaire: dict[str, list[Élève]] = {}
    for élève in élèves:
        initiales = "".join(mot[0] for mot in re.findall(r"\w+", élève.nom))
        suffixes = {"", élève.nom} | {initiales[:n] for n in range(1, len(initiales) + 1)}
        prénoms = {élève.prénom, usages.get(_clé(élève.nom_complet), élève.prénom)}
        for désignation in {_clé(f"{p} {s}") for p in prénoms for s in suffixes}:
            annuaire.setdefault(désignation, []).append(élève)
    return élèves, annuaire


def vérifie(groupes: list[Groupe], chemin_élèves: Path) -> int:
    """Lève `ErreurGroupes`, avec **toutes** les anomalies, si un élève n'est
    pas dans un groupe et un seul. Renvoie le nombre d'élèves."""
    élèves, annuaire = _annuaire(chemin_élèves)
    places: dict[int, list[str]] = {id(é): [] for é in élèves}
    anomalies = []
    for groupe in groupes:
        for nom in groupe.élèves:
            trouvés = annuaire.get(_clé(nom), [])
            if len(trouvés) == 1:
                places[id(trouvés[0])].append(groupe.type)
            elif trouvés:
                homonymes = ", ".join(é.nom_complet for é in trouvés)
                anomalies.append(f"« {nom} » ({groupe.type}) est ambigu : {homonymes}")
            else:
                anomalies.append(f"« {nom} » ({groupe.type}) n'est pas dans {chemin_élèves.name}")
    for élève in élèves:
        types = places[id(élève)]
        if not types:
            anomalies.append(f"{élève} n'est dans aucun groupe")
        elif len(types) > 1:
            anomalies.append(f"{élève} est cité {len(types)} fois : {', '.join(types)}")
    if anomalies:
        raise ErreurGroupes("\n".join(anomalies))
    return len(élèves)


# -- Production ------------------------------------------------------------


def tire_lettres(groupes: list[Groupe], graine: str) -> list[Groupe]:
    """Donne à chaque groupe une lettre au hasard ; renvoie les groupes triés
    par lettre. La graine rend le tirage reproductible : relancer la commande
    ne change pas les lettres de feuilles déjà imprimées, tant que le nombre et
    l'ordre des groupes ne changent pas."""
    if len(groupes) > len(ascii_uppercase):
        raise ErreurGroupes(f"{len(groupes)} groupes : plus que de lettres dans l'alphabet")
    lettres = list(ascii_uppercase[: len(groupes)])
    Random(graine).shuffle(lettres)
    for groupe, lettre in zip(groupes, lettres):
        groupe.lettre = lettre
    return sorted(groupes, key=lambda g: g.lettre)


def _titre(séance: str) -> str:
    """« 27-01-04 » donne « TD du 4 janvier 2027 » ; un autre nom reste tel quel."""
    try:
        jour = datetime.strptime(séance, "%y-%m-%d")
    except ValueError:
        return f"TD — {séance}"
    return f"TD du {'1er' if jour.day == 1 else jour.day} {_MOIS[jour.month - 1]} {jour.year}"


def génère(source: Path, chemin_élèves: Path) -> tuple[list[Groupe], int, list[Path]]:
    """Vérifie les groupes et compile l'affiche et les feuilles de route.

    La séance est le nom du dossier du YAML : elle sert de graine au tirage des
    lettres et de nom court aux PDF, écrits dans ce dossier. Renvoie les
    groupes triés par lettre, le nombre d'élèves et les PDF.
    """
    source = source.resolve()
    if source.is_relative_to(RACINE):
        raise ErreurGroupes(f"{source.name} est dans le dépôt, qui est public : le ranger ailleurs")

    groupes = lit_groupes(source)
    nombre = vérifie(groupes, chemin_élèves)
    séance = source.parent.name
    groupes = tire_lettres(groupes, graine=séance)

    # Le type n'est pas transmis : rien de ce que voient les élèves ne le porte.
    données = {
        "titre": _titre(séance),
        "groupes": [{"lettre": g.lettre, "élèves": g.élèves, "tâches": g.tâches} for g in groupes],
    }
    entrées = {"données": json.dumps(données, ensure_ascii=False)}
    produits = []
    for nom, gabarit in (("groupes", "groupes-TD.typ"), ("feuilles de route", "feuilles-de-route.typ")):
        sortie = source.parent / f"{nom} - {séance}.pdf"
        compile_fichier(GABARITS / gabarit, sortie, entrées=entrées)
        produits.append(sortie)
    return groupes, nombre, produits
