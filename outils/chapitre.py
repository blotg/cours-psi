"""Un chapitre du cours : ses sources typst et les documents qu'on en tire."""

import json
import re
from functools import cached_property
from pathlib import Path
from shutil import copyfile

import yaml

from . import typst

#: Sous-dossier où atterrissent tous les documents produits (ignoré par git).
SORTIE = "build"

#: Documents compilés directement depuis une source du même nom.
DOCUMENTS = ("cours", "TD", "entrainements", "poly", "TP", "évaluation")

#: Gabarits typst des documents construits à partir de données extraites
#: du cours (et non d'une source propre au chapitre).
GABARITS = Path(__file__).resolve().parent.parent / "gabarits"

#: Racine du dépôt.
RACINE = Path(__file__).resolve().parent.parent

#: Dossier sous lequel vivent les chapitres, et dont l'arborescence donne
#: celle des paquets Anki.
RACINE_COURS = "Cours"

#: Dossier des révisions de PCSI. Même rangement que `Cours/` — des thèmes,
#: puis des chapitres —, mais leur cours ne porte que des flashcards et des
#: questions de colle.
RACINE_RÉVISIONS = "révisions"

#: Paquet Anki qui chapeaute tous les autres. Anki lit « :: » comme un
#: séparateur de sous-paquet : tout le cours se range donc sous ce nom.
PAQUET_ANKI = "Physique-Chimie PSI"

#: Sous-paquet Anki des révisions, sous `PAQUET_ANKI` : sans lui, « 1 - Signaux »
#: se mêlerait aux thèmes du cours de PSI.
PAQUET_RÉVISIONS = "Révisions de PCSI"

#: Le rang du chapitre dans son thème, en fin de titre court : « Thermochimie 2 »
#: se coupe là, et ce qui précède nomme le thème.
_RANG = re.compile(r"\s+\d+$")

#: Le préfixe de classement d'un dossier : « 6 - » dans « 6 - Électrochimie ».
_PRÉFIXE = re.compile(r"^\d+\s*-\s*")


class Chapitre:
    def __init__(self, chemin: Path | str):
        self.chemin = Path(chemin)
        self._cache_métadonnées: dict[str, list[dict]] = {}

    def __repr__(self) -> str:
        return f"Chapitre({self.chemin.name!r})"

    # -- Sources et métadonnées ------------------------------------------

    @cached_property
    def infos(self) -> dict:
        fichier = self.chemin / "infos.yml"
        return yaml.safe_load(fichier.read_text(encoding="utf-8")) if fichier.is_file() else {}

    def titre(self, inline: bool = False) -> str:
        titre = self.infos.get("titre", self.chemin.name).strip()
        return titre.replace("\n", " : ") if inline else titre

    @cached_property
    def titre_court(self) -> str:
        """Nom court du chapitre, qui sert à nommer les documents produits.

        Il vient de `titre-court` dans infos.yml. À défaut — les TP n'ont pas
        d'infos.yml — on retombe sur le nom du dossier privé de son préfixe de
        classement : « 2 - Filtre de Wien » donne « Filtre de Wien ».
        """
        court = self.infos.get("titre-court")
        return str(court).strip() if court else re.sub(r"^\d+\s*-\s*", "", self.chemin.name)

    @cached_property
    def révision(self) -> bool:
        """Un chapitre des révisions de PCSI, rangé sous `révisions/`."""
        return self.chemin.resolve().is_relative_to(RACINE / RACINE_RÉVISIONS)

    def inclusion(self, racine: Path = RACINE) -> str:
        """Le chemin de `cours.typ` tel qu'un `#include` le lit sous la racine
        typst `racine` : absolu, en « /Cours/… ».

        C'est ainsi que se lisent les flashcards et les questions de colle :
        elles portent du content, que `typst query` ne restitue qu'avec perte.
        """
        return "/" + (self.chemin / "cours.typ").resolve().relative_to(Path(racine).resolve()).as_posix()

    @cached_property
    def thème_court(self) -> str:
        """Nom court du thème, tiré du titre court du chapitre.

        « Thermochimie 2 » donne « Thermochimie ». Les chapitres d'un même
        thème portent tous ce préfixe : c'est lui qui le nomme, et bien plus
        court que son dossier — « Transformations de la matière : aspects
        thermodynamiques et cinétiques ».
        """
        return _RANG.sub("", self.titre_court)

    @cached_property
    def paquet_anki(self) -> str:
        """Nom hiérarchique du paquet Anki, « :: » séparant les niveaux.

        C'est l'arborescence de `Cours/` sous un paquet commun, le thème pris
        sous son nom court : `Cours/6 - Transformations de la matière : aspects
        thermodynamiques et cinétiques/2 - Deuxième principe…` donne
        « Physique-Chimie PSI::6 - Thermochimie::2 - Deuxième principe… ».

        Les préfixes de classement des dossiers sont gardés — ce sont eux qui
        rangent les thèmes et les chapitres dans l'ordre du cours, Anki triant
        ses paquets par nom.

        Un chapitre sans thème (`Cours/8 - Électrochimie`, ou un TP, hors de
        `Cours/`) se range directement sous le paquet commun.

        Un chapitre de révision suit la même règle sous `révisions/`, dans le
        sous-paquet `PAQUET_RÉVISIONS` : « Physique-Chimie PSI::Révisions de
        PCSI::1 - Signaux::1 - Formation des images ».
        """
        racine, tête = RACINE_COURS, [PAQUET_ANKI]
        if self.révision:
            racine, tête = RACINE_RÉVISIONS, [PAQUET_ANKI, PAQUET_RÉVISIONS]
        parties = self.chemin.resolve().parts
        if racine in parties:
            # La dernière occurrence : un chemin absolu peut traverser un autre
            # dossier du même nom avant d'arriver au nôtre.
            départ = len(parties) - 1 - parties[::-1].index(racine)
            parties = list(parties[départ + 1 :])
        else:
            parties = [self.chemin.name]
        if len(parties) > 1:
            # Le dossier du thème garde son rang, mais prend le nom court.
            préfixe = _PRÉFIXE.match(parties[-2])
            parties[-2] = (préfixe.group(0) if préfixe else "") + self.thème_court
        return "::".join([*tête, *parties])

    def _toutes_métadonnées(self, document: str) -> list[dict]:
        """Métadonnées d'un document, en une requête typst (mise en cache)."""
        if document not in self._cache_métadonnées:
            self._cache_métadonnées[document] = typst.query(self.chemin / f"{document}.typ", "metadata") or []
        return self._cache_métadonnées[document]

    def métadonnées(self, étiquette: str, document: str = "poly") -> list:
        """Valeurs des métadonnées portant l'étiquette donnée, ex. `<flashcard>`.

        `document` désigne la source à interroger : le poly contient tout, mais
        le compiler coûte plus cher que le seul cours ou le seul TD.
        """
        return [d["value"] for d in self._toutes_métadonnées(document) if d.get("label") == étiquette]

    @cached_property
    def signets(self) -> dict[str, int]:
        """Pages (indexées à partir de 0) délimitant le cours dans le poly."""
        return {
            nom: self.métadonnées(f"<{nom}>")[0] - 1
            for nom in ("première-page", "dernière-page", "première-page-cours", "dernière-page-cours")
        }

    @cached_property
    def coups_de_pouce(self) -> list[list[list[str]]]:
        """Coups de pouce du TD, indexés par [exercice][question]."""
        liste: list[list[list[str]]] = []
        for x in self.métadonnées("<coups-de-pouce>", "TD"):
            while len(liste) < x["exercice"]:
                liste.append([])
            questions = liste[x["exercice"] - 1]
            while len(questions) < x["question"]:
                questions.append([])
            questions[x["question"] - 1] += x["coups-de-pouce"]
        return liste

    @cached_property
    def manipulations(self) -> list[dict]:
        """Manipulations du cours : titre et matériel, dans l'ordre du document."""
        return self.métadonnées("<manipulation>", "cours")

    @cached_property
    def questions_de_début_de_cours(self) -> list[dict]:
        """QCM d'ouverture de séance : énoncé et réponses, la bonne en tête."""
        return self.métadonnées("<question-de-début-de-cours>", "cours")

    @cached_property
    def DMs(self) -> list[dict[str, Path]]:
        """Énoncés et corrigés de DM déclarés dans infos.yml, chemins résolus.

        Chaque entrée est un dictionnaire `{"énoncé": ..., "corrigé": ...}`,
        le corrigé pouvant manquer.
        """
        return [
            {clé: self.chemin / valeur for clé, valeur in dm.items()}
            for dm in self.infos.get("DM") or []
        ]

    # -- Documents produits ----------------------------------------------

    @property
    def sortie(self) -> Path:
        return self.chemin / SORTIE

    def fichier(self, type_de_document: str, extension: str = "pdf") -> Path:
        """Où atterrit un document produit : `build/<type> - <titre court>.<ext>`.

        Le type vient en tête pour qu'un dossier de téléchargements regroupe
        les documents de même nature plutôt que ceux d'un même chapitre.
        """
        return self.sortie / f"{type_de_document} - {self.titre_court}.{extension}"

    def document(self, nom: str, type_de_document: str | None = None, entrées: dict | None = None) -> Path | None:
        """Compile `<nom>.typ` vers `build/<type> - <titre court>.pdf`, le type
        étant `nom` à défaut. None si la source manque."""
        source = self.chemin / f"{nom}.typ"
        if not source.is_file():
            return None
        cible = self.fichier(type_de_document or nom)
        typst.compile_fichier(source, cible, entrées=entrées)
        return cible

    def cours(self) -> Path | None:
        return self.document("cours")

    def TD(self) -> Path | None:
        """L'énoncé du TD, sans ses corrigés : celui qu'on distribue."""
        return self.document("TD", entrées={"sans-corrigé": "1"})

    def TD_corrigé(self) -> Path | None:
        return self.document("TD", "TD corrigé")

    def poly(self) -> Path | None:
        return self.document("poly")

    def flashcards(self) -> Path | None:
        """Paquet Anki tiré des `#flashcard(...)` du cours. None s'il n'y en a pas."""
        # La requête ne sert qu'à compter les cartes : leurs faces sont du
        # content, qui n'y survit pas. `cartes_html` les rend en incluant le cours.
        cartes = self.métadonnées("<flashcard>", "cours")
        if not cartes:
            return None
        from . import anki

        faces = typst.cartes_html(self.inclusion(), RACINE)
        if len(faces) != len(cartes):
            raise typst.ErreurTypst(f"{len(faces)} flashcards rendues sur les {len(cartes)} du cours")
        return anki.écrit_paquet(self.paquet_anki, faces, self.fichier("flashcards", "apkg"))

    def DM(self) -> list[Path]:
        """Met les DM et leurs corrigés dans build/, sous le nommage commun.

        Les DM sont encore des PDF écrits à la main : une copie suffit. Quand
        ils passeront à typst, seul le corps de cette méthode changera — le
        reste de la chaîne (nommage, hook, site) n'a pas à le savoir.
        """
        produits = []
        for dm in self.DMs:
            for source in dm.values():
                if not source.is_file():
                    print(f"  DM absent   {source}")
                    continue
                cible = self.fichier(source.stem)
                cible.parent.mkdir(parents=True, exist_ok=True)
                copyfile(source, cible)
                produits.append(cible)
        return produits

    def _depuis_gabarit(self, gabarit: str, cible: Path, données: dict, pages_hors_annexe: int | None = None) -> Path:
        """Compile un gabarit de `gabarits/` avec des données en `--input`.

        Le JSON passe par la ligne de commande plutôt que par un fichier
        temporaire, qu'il faudrait sinon poser sous la racine typst.

        `pages_hors_annexe` : le gabarit inclut le cours du chapitre en annexe
        (cf. `inclusion`), et n'a que ce nombre de pages à lui. La racine typst
        est alors celle du dépôt, `--input inclus=1` dit au cours de ne pas
        mettre la page en place, et seules ces pages-là sont produites.
        """
        entrées = {"données": json.dumps(données, ensure_ascii=False)}
        annexe = pages_hors_annexe is not None
        if annexe:
            entrées["inclus"] = "1"
        typst.compile_fichier(
            GABARITS / f"{gabarit}.typ",
            cible,
            entrées=entrées,
            racine=RACINE if annexe else None,
            pages=f"1-{pages_hors_annexe}" if annexe else None,
        )
        return cible

    def flashcards_imprimables(self) -> Path | None:
        """Les flashcards en A6, quatre par page, à imprimer en recto-verso.

        None s'il n'y a aucune carte dans le chapitre.
        """
        cartes = self.métadonnées("<flashcard>", "cours")
        if not cartes:
            return None
        return self._depuis_gabarit(
            "flashcards",
            self.fichier("flashcards"),
            # Le titre complet nomme le document, le titre court coiffe chaque
            # carte : sur 105 mm de large, il n'y a place que pour lui. Les
            # cartes, elles, se lisent dans le cours inclus.
            {
                "titre": self.titre(inline=True),
                "titre-court": self.titre_court,
                "nombre": len(cartes),
                "cours": self.inclusion(),
            },
            # Une page de rectos et une de versos par groupe de quatre cartes :
            # la planche le sait, inutile de le lui demander par une requête.
            pages_hors_annexe=2 * -(-len(cartes) // 4),
        )

    def diapo(self) -> Path | None:
        """Diaporama des questions de début de cours. None s'il n'y en a pas.

        Le titre part sur deux lignes comme sur la couverture du poly : le
        gabarit le rend avec `markup()`, qui respecte la coupure du bloc YAML.
        """
        questions = self.questions_de_début_de_cours
        if not questions:
            return None
        return self._depuis_gabarit(
            "diapo",
            self.fichier("diapo"),
            {"titre": self.titre(), "questions": questions},
        )

    def liste_des_manipulations(self) -> Path:
        """La liste des manipulations du chapitre et le matériel à sortir."""
        return self._depuis_gabarit(
            "manipulations",
            self.fichier("manipulations"),
            {"titre": self.titre(inline=True), "manipulations": self.manipulations},
        )

    def poly_imprimable(self, quadrillage: bool = False) -> Path:
        """Le poly mis en forme pour l'impression.

        Par défaut, un fascicule A3 paysage : deux pages A4 par face, à
        imprimer en recto-verso (retournement sur le bord court) puis à plier.

        Avec `quadrillage`, l'autre mise en page : le poly A4 tel quel, avec
        une page quadrillée en regard de chaque page de cours pour écrire face
        au texte.
        """
        poly = self.poly()
        if poly is None:
            raise FileNotFoundError(f"{self.chemin}/poly.typ est introuvable")
        if quadrillage:
            return self._poly_quadrillé(poly)
        from .pdf import fascicule

        return fascicule(poly, self.fichier("poly-imprimable"))

    def _poly_quadrillé(self, poly: Path) -> Path:
        from tempfile import TemporaryDirectory

        from pypdf import PdfWriter

        s = self.signets
        cible = self.fichier("poly-quadrillé")

        with TemporaryDirectory() as tmp:
            quadrillage = Path(tmp) / "quadrillage.pdf"
            typst.compile_source(_SOURCE_QUADRILLAGE.format(titre=self.titre(inline=True)), quadrillage)

            fusion = PdfWriter()
            fusion.append(poly, pages=(0, s["première-page-cours"]))
            # Chaque page de cours doit tomber en belle page (recto) pour avoir
            # sa page quadrillée en vis-a-vis : on decale d'une page blanche si
            # la premiere page de cours tombe du mauvais cote.
            if s["première-page-cours"] % 2 == 0:
                fusion.append(str(quadrillage))
            for page in range(s["première-page-cours"], s["dernière-page-cours"] + 1):
                fusion.append(poly, pages=[page])
                fusion.append(str(quadrillage))
            if s["dernière-page-cours"] < s["dernière-page"]:
                fusion.append(poly, pages=(s["dernière-page-cours"] + 1, s["dernière-page"] + 1))

            cible.parent.mkdir(parents=True, exist_ok=True)
            with open(cible, "wb") as f:
                fusion.write(f)
        return cible


_SOURCE_QUADRILLAGE = """
#import "@local/prepa:0.1.1": *
#show: init-document.with(
    titre: "{titre}",
    logotype: false,
    numérotation: none,
    fond: rect(width: 100%, height: 100%, stroke: none, fill: tiling(size: (5mm, 5mm))[
        #place(line(start: (0%, 0%), end: (100%, 0%), stroke: 0.5pt + rgb("#CCCCCC")))
        #place(line(start: (0%, 0%), end: (0%, 100%), stroke: 0.5pt + rgb("#CCCCCC")))
    ]),
)
#v(1fr)
"""


def chapitres(racine: Path | str, *autres_documents: str) -> list[Chapitre]:
    """Tous les dossiers sous `racine` qui portent un poly.typ, ou l'un des
    `autres_documents` (Électronique 4 n'a que des entrainements)."""
    dossiers = {p.parent for nom in ("poly.typ", *autres_documents) for p in Path(racine).rglob(nom)}
    return sorted(map(Chapitre, dossiers), key=lambda c: str(c.chemin))
