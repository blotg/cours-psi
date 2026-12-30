"""Génération des fascicules de TP personnalisés, prêts à imprimer.

À partir d'un sujet de TP écrit en Typst (fonction ``TP`` du paquet
``@local/prepa``) et d'une liste d'élèves au format CSV (colonnes
« Prénom, Nom, Groupe »), ce module :

- forme des binômes **aléatoires mais déterministes** (la graine est le numéro
  du TP) au sein de chaque groupe, qui tournent d'un TP à l'autre ; un élève
  peut rester seul si son groupe est en effectif impair ;
- compile le sujet pour chaque élève en lui passant les entrées Typst
  ``élève``, ``numéro-copie`` et, si l'élève n'est pas seul, ``binôme`` ;
- impose chaque sujet A4 en fascicule (« booklet ») sur des feuilles A3 —
  sauf si le sujet tient en deux pages, qui restent alors en A4 recto-verso ;
- concatène toutes les copies en un unique PDF prêt pour une impression
  recto-verso, en complétant si besoin par des pages blanches ;
- produit la fiche de notation de la séance : une ligne par binôme, avec les
  critères de l'évaluation que sa copie a reçue, une page par groupe.

Voir :class:`TP` pour le point d'entrée.
"""

import json
from dataclasses import dataclass
from os import makedirs
from os.path import dirname, join
from pathlib import Path
from tempfile import TemporaryDirectory

from .chapitre import GABARITS, RACINE, Chapitre
from .pdf import dédoublonne, fascicule
from .typst import compile_avec_annexe, compile_fichier


@dataclass
class Élève:
    prénom: str
    nom: str
    groupe: str

    @property
    def nom_complet(self) -> str:
        return f"{self.prénom} {self.nom}".strip()

    def __str__(self) -> str:
        return self.nom_complet


@dataclass
class Binôme:
    """Une équipe d'un ou deux élèves, identifiée par son numéro de copie.

    Les deux membres d'un binôme partagent le même ``numéro_copie`` : ils
    reçoivent donc la même variante du sujet (même bloc d'évaluation tiré au
    sort), seul le nom affiché en tête de copie change.
    """

    membres: list[Élève]
    numéro_copie: int

    @property
    def seul(self) -> bool:
        return len(self.membres) == 1

    @property
    def groupe(self) -> str:
        return self.membres[0].groupe

    def coéquipier(self, élève: Élève) -> Élève | None:
        for membre in self.membres:
            if membre is not élève:
                return membre
        return None

    def __str__(self) -> str:
        return " & ".join(m.nom_complet for m in self.membres)


# Les TP d'avant celui-ci ont été tirés sans égard aux précédents, et leurs
# copies distribuées : leur tirage ne doit plus bouger. À ramener à 1 à la
# rentrée 2027, pour que les binômes tournent dès le premier TP.
PREMIER_TP_TOURNANT = 14

# À côté du CSV des élèves, donc hors du dépôt : les échanges décidés à la main.
FICHIER_ÉCHANGES = "échanges TP.csv"


def _appariement(membres: list, coût) -> list[tuple]:
    """Les paires qui recouvrent ``membres`` (en nombre pair) au moindre coût total.

    Recherche exacte : on apparie toujours le premier élève encore libre, et on
    mémorise le meilleur appariement de chaque ensemble de libres. À coût égal,
    c'est l'ordre de ``membres`` qui départage. ``coût`` renvoie un couple,
    comparé dans l'ordre.
    """
    from functools import cache

    n = len(membres)
    coûts = [[coût(a, b) if a is not b else None for b in membres] for a in membres]

    @cache
    def meilleur(libres: int):
        if not libres:
            return (0, 0), ()
        i = (libres & -libres).bit_length() - 1
        choix = None
        for j in range(i + 1, n):
            if libres >> j & 1:
                (x, y), paires = meilleur(libres & ~(1 << i) & ~(1 << j))
                total = (x + coûts[i][j][0], y + coûts[i][j][1])
                if choix is None or total < choix[0]:
                    choix = total, ((i, j), *paires)
        return choix

    return [(membres[i], membres[j]) for i, j in meilleur((1 << n) - 1)[1]]


def _clé_groupe(groupe: str):
    """Tri « naturel » des groupes : numérique si possible, alphabétique sinon."""
    return (0, int(groupe)) if groupe.strip().isdigit() else (1, groupe)


class TP:
    def __init__(self, sujet: str, élèves: str, numéro: int = 1):
        """
        Args:
            sujet: chemin du fichier ``.typ`` du sujet de TP.
            élèves: chemin du fichier ``.csv`` des élèves (« Prénom, Nom, Groupe »).
            numéro: numéro du TP. Sert de titre de document *et* de graine pour
                le tirage au sort des binômes (tirage reproductible).
        """
        self.sujet = sujet
        self.chemin_élèves = élèves
        self.numéro = numéro

    # -- Élèves et binômes ---------------------------------------------------

    def élèves(self) -> list[Élève]:
        if not hasattr(self, "_élèves"):
            from csv import DictReader

            with open(self.chemin_élèves, newline="", encoding="utf-8") as f:
                lignes = DictReader(f, skipinitialspace=True)
                self._élèves = [
                    Élève(l["Prénom"].strip(), l["Nom"].strip(), str(l["Groupe"]).strip())
                    for l in lignes
                    if l.get("Prénom", "").strip()
                ]
        return self._élèves

    def groupes(self) -> dict[str, list[Élève]]:
        """Élèves regroupés par groupe, dans l'ordre du fichier CSV."""
        groupes: dict[str, list[Élève]] = {}
        for élève in self.élèves():
            groupes.setdefault(élève.groupe, []).append(élève)
        return groupes

    def binômes(self) -> list[Binôme]:
        """Binômes tirés au sort, de façon déterministe (graine = ``numéro``).

        Les groupes sont traités dans l'ordre naturel de leur nom. Le
        ``numéro_copie`` est attribué séquentiellement (0, 1, 2, …) sur
        l'ensemble des binômes ainsi formés, élève seul compris.

        À partir de ``PREMIER_TP_TOURNANT``, le tirage tient compte de tous les
        TP précédents, qu'il recalcule : rien n'est enregistré, si bien que
        changer la liste des élèves en cours d'année change aussi ce passé.
        """
        if not hasattr(self, "_binômes"):
            passé: list[list[list[Élève]]] = []
            for numéro in range(1, self.numéro):
                passé.append(self._équipes(numéro, passé))
            équipes = self._équipes(self.numéro, passé)
            self._binômes = [Binôme(m, i) for i, m in enumerate(équipes)]
        return self._binômes

    def _équipes(self, numéro: int, passé: list[list[list[Élève]]]) -> list[list[Élève]]:
        """Les équipes du TP ``numéro``, échanges compris ; ``passé[k]`` sont
        celles du TP k + 1."""
        from random import Random

        tirage = Random(numéro)
        équipes: list[list[Élève]] = []
        for groupe in sorted(self.groupes(), key=_clé_groupe):
            membres = list(self.groupes()[groupe])
            tirage.shuffle(membres)
            if numéro >= PREMIER_TP_TOURNANT:
                équipes += self._équipes_tournantes(membres, numéro, passé)
            else:
                équipes += [membres[i : i + 2] for i in range(0, len(membres), 2)]
        self._échange(équipes, numéro)
        return équipes

    @staticmethod
    def _équipes_tournantes(
        membres: list[Élève], numéro: int, passé: list[list[list[Élève]]]
    ) -> list[list[Élève]]:
        """Les équipes d'un groupe qui répètent le moins possible les précédentes.

        D'abord le moins de paires déjà vues ; à égalité, celles qui l'ont été
        le moins souvent et il y a le plus longtemps : chaque rencontre passée
        coute 1, plus un supplément d'autant plus lourd qu'elle est récente.
        ``membres`` est déjà mélangé, ce qui départage au hasard. Dans un groupe
        impair, être seul compte comme une paire avec ``None`` : cela tourne aussi.
        """
        dates: dict[frozenset, list[int]] = {}
        for k, équipes in enumerate(passé, start=1):
            for équipe in équipes:
                noms = [m.nom_complet for m in équipe]
                if len(noms) == 1:
                    noms.append(None)
                dates.setdefault(frozenset(noms), []).append(k)

        def coût(a: Élève | None, b: Élève | None) -> tuple[int, float]:
            vues = dates.get(frozenset(m and m.nom_complet for m in (a, b)), [])
            # Entiers, pour que l'ordre des sommes ne change rien au tirage.
            return bool(vues), sum(1000 + 10000 // (numéro - k) for k in vues)

        places = [*membres, None] if len(membres) % 2 else membres
        paires = _appariement(places, coût)
        # L'élève seul ferme la marche, comme dans les premiers TP.
        paires.sort(key=lambda paire: None in paire)
        return [[m for m in paire if m is not None] for paire in paires]

    def _échange(self, équipes: list[list[Élève]], numéro: int) -> None:
        """Applique les échanges décidés à la main pour ce TP.

        Ils se lisent dans ``FICHIER_ÉCHANGES``, à côté de la liste des élèves
        (colonnes « TP, Élève, Avec », en « Prénom Nom ») : les deux élèves
        prennent la place l'un de l'autre, et les TP suivants en tiennent compte.
        """
        from csv import DictReader

        chemin = Path(self.chemin_élèves).parent / FICHIER_ÉCHANGES
        if not chemin.is_file():
            return
        with open(chemin, newline="", encoding="utf-8") as f:
            échanges = [l for l in DictReader(f, skipinitialspace=True) if l["TP"].strip()]
        for ligne in échanges:
            if int(ligne["TP"]) != numéro:
                continue
            places = {m.nom_complet: (é, i) for é in équipes for i, m in enumerate(é)}
            noms = [ligne["Élève"].strip(), ligne["Avec"].strip()]
            for nom in noms:
                if nom not in places:
                    raise ValueError(f"{chemin.name}, TP {numéro} : élève inconnu, « {nom} »")
            (é1, i1), (é2, i2) = (places[nom] for nom in noms)
            if é1[i1].groupe != é2[i2].groupe:
                raise ValueError(f"{chemin.name}, TP {numéro} : {' et '.join(noms)} ne sont pas du même groupe")
            é1[i1], é2[i2] = é2[i2], é1[i1]

    # -- Compilation et impression ----------------------------------------

    def simple(self, destination: str | None = None) -> str:
        """Compile le sujet sans personnalisation (ni ``élève`` ni ``numéro-copie``).

        C'est le PDF « de référence » du sujet. Par défaut il est écrit dans
        ``build/TP - <titre court>.pdf``, à côté des autres documents produits.
        """
        if destination is None:
            destination = str(Chapitre(dirname(self.sujet)).fichier("TP"))
        compile_fichier(self.sujet, destination)
        return destination

    def compile_élève(self, binôme: Binôme, élève: Élève, destination: str) -> str:
        """Compile le sujet A4 personnalisé pour un élève d'un binôme."""
        entrées = {"élève": élève.nom_complet, "numéro-copie": binôme.numéro_copie}
        coéquipier = binôme.coéquipier(élève)
        if coéquipier is not None:
            entrées["binôme"] = coéquipier.nom_complet
        compile_fichier(self.sujet, destination, entrées=entrées)
        return destination

    def génère(self, destination: str | None = None) -> str:
        """Produit le PDF complet prêt à imprimer et renvoie son chemin.

        Args:
            destination: chemin du PDF final. Par défaut,
                ``<dossier du sujet>/build/TP à imprimer - <titre court>.pdf``.

        Un sujet de deux pages ou moins n'est pas mis en livret : il tient tel
        quel sur une feuille A4 recto-verso, qui s'imprime sans A3 et se lit
        sans pliage. S'il ne fait qu'une page, les copies se suivent sans page
        blanche : c'est une impression en recto simple.

        Les copies individuelles (A4 et A3) sont produites dans un dossier
        temporaire, supprimé en fin de traitement : seul le PDF final est
        écrit sur disque. Elles se compilent en parallèle, un processus typst
        par copie ; puis les objets que toutes partagent — photos, profils
        colorimétriques… — ne sont gardés qu'en un exemplaire dans le PDF final.
        """
        from concurrent.futures import ThreadPoolExecutor
        from os import cpu_count

        from pypdf import PdfReader, PdfWriter

        if destination is None:
            destination = str(Chapitre(dirname(self.sujet)).fichier("TP à imprimer"))

        final = PdfWriter()
        with TemporaryDirectory() as dossier:
            tâches = []
            for binôme in self.binômes():
                for élève in binôme.membres:
                    nom = f"{binôme.numéro_copie:02d} - {élève.nom_complet}"
                    tâches.append((nom, binôme, élève, join(dossier, f"{nom} - A4.pdf")))
            # typst n'occupe guère plus d'un cœur par compilation : autant de
            # processus que de cœurs. `map` lève la première erreur rencontrée.
            with ThreadPoolExecutor(max_workers=cpu_count() or 1) as exécuteur:
                list(exécuteur.map(lambda t: self.compile_élève(*t[1:]), tâches))
            copies = [(nom, a4) for nom, _, _, a4 in tâches]

            # Le mode d'impression vaut pour tout le paquet : il ne mélange pas
            # des feuilles A3 et des A4. Les variantes d'un même sujet font en
            # principe le même nombre de pages ; la plus longue tranche.
            pages = max((len(PdfReader(a4).pages) for _, a4 in copies), default=0)
            livret = pages > 2
            # Un sujet d'une seule page s'imprime en recto simple, une copie
            # par feuille : intercaler une page blanche ne ferait que gâcher du
            # papier. Dès qu'une copie fait deux pages, on revient au
            # recto-verso, et c'est la page blanche qui garde chaque copie sur
            # sa propre feuille.
            recto_seul = pages == 1

            for nom, a4 in copies:
                if livret:
                    copie = fascicule(a4, join(dossier, f"{nom} - fascicule A3.pdf"))
                else:
                    copie = a4

                faces = PdfReader(copie)
                if not livret:
                    # `fascicule` le fait déjà pour les feuilles A3 : sur
                    # papier, les liens ne servent à rien, et pypdf proteste de
                    # les voir passer d'un document à l'autre.
                    for face in faces.pages:
                        face.pop("/Annots", None)
                final.append(faces)
                # Un fascicule compte toujours un nombre pair de faces (2 par
                # feuille A3) ; un sujet A4 de trois pages, non.
                if not recto_seul and len(faces.pages) % 2:
                    boite = faces.pages[0].mediabox
                    final.add_blank_page(width=float(boite.width), height=float(boite.height))

        for face in final.pages:
            face.compress_content_streams()
        dédoublonne(final)

        makedirs(dirname(destination) or ".", exist_ok=True)
        with open(destination, "wb") as f:
            final.write(f)
        return destination

    def fiche_de_notation(self, destination: str | None = None) -> str:
        """La fiche à remplir pendant la séance, et renvoie son chemin.

        Une ligne par binôme — élève seul compris —, dans l'ordre des copies :
        les critères de l'évaluation que sa copie a reçue, une case par
        critère, et le total. Une page par groupe, si bien que deux groupes
        tiennent sur une feuille A4 recto-verso. Par défaut dans
        ``build/fiche de notation - <titre court>.pdf``.

        Les critères se lisent dans le sujet, inclus à la suite de la fiche
        (cf. ``gabarits/notation-TP.typ``) : deux compilations, l'une pour
        savoir où s'arrête la fiche, l'autre pour ne produire qu'elle.
        """
        sujet = Path(self.sujet)
        # Le dossier tel qu'on l'a nommé, pour que le chemin affiché reste
        # relatif — sauf lancé depuis le dossier du TP, où il n'aurait pas de nom.
        chapitre = Chapitre(sujet.parent if sujet.parent.name else sujet.absolute().parent)
        if destination is None:
            destination = str(chapitre.fichier("fiche de notation"))

        groupes: dict[str, list[dict]] = {}
        for binôme in self.binômes():
            groupes.setdefault(binôme.groupe, []).append(
                {"copie": binôme.numéro_copie, "membres": [m.nom_complet for m in binôme.membres]}
            )
        données = {
            "titre": chapitre.titre_court,
            "numéro": self.numéro,
            "sujet": "/" + sujet.resolve().relative_to(RACINE).as_posix(),
            "groupes": [{"nom": nom, "binômes": binômes} for nom, binômes in groupes.items()],
        }
        compile_avec_annexe(
            GABARITS / "notation-TP.typ",
            destination,
            entrées={"données": json.dumps(données, ensure_ascii=False), "inclus": "1"},
            racine=RACINE,
        )
        return destination
