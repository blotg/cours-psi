# Animations

Les animations du cours, écrites en JavaScript et construites par
[vite](https://vite.dev). Sur le site, le sommaire d'un chapitre les propose
dans une section « Animations ».

Trois façons de dessiner, selon ce que le chapitre demande :

- une **scène en trois dimensions** ([three.js](https://threejs.org)), pour ce
  qui ne se comprend que dans l'espace — un élément de volume, une machine,
  un plan de symétrie ;
- une **vue plane** (un canevas), pour une carte de champ, un écoulement, un
  schéma que l'on manipule ;
- des **graphiques** (SVG), pour les chronogrammes, les spectres et les
  cycles, dans le panneau de réglages comme à la place d'une scène.

Les trois se ressemblent à dessein : même façon de se construire une fois
pour toutes puis de tout replacer à chaque réglage, mêmes couleurs, mêmes
étiquettes en LaTeX.

## Où elles vivent

- **Dans les chapitres** : le dossier `animations/` d'un chapitre, à côté de
  son `cours.typ`. Chaque page HTML y est une animation, et un lien du
  sommaire : son `<title>` en donne l'intitulé, sa
  `<meta name="description">` la mention grise en regard — à garder courte,
  « point, volume, surfaces ». Les liens suivent l'ordre des noms de fichiers,
  sauf si la page donne `<meta name="ordre" content="1">` : les pages
  numérotées passent alors devant, dans l'ordre de leurs numéros (renommer une
  page changerait son adresse, déjà imprimée dans les polys).
- **Ici, à la racine** : la bibliothèque commune, la mise en page et la
  configuration de vite. Les chapitres l'importent par `#animations/…`, que le
  champ `imports` du `package.json` de la racine fait pointer ici.

Les dépendances (vite, three.js, KaTeX) sont figées par le
`package-lock.json` de la racine ; `node_modules/` est ignoré par git.

## Construire

```sh
python3 -m outils animations "Cours/Systèmes de coordonnées"            # → build/animations/
python3 -m outils animations --forcer "Cours/Systèmes de coordonnées"   # même si rien n'a bougé
python3 -m outils animations --serveur "Cours/Systèmes de coordonnées"  # serveur de développement
```

Il faut [Node.js](https://nodejs.org) 20.19 ou plus (celui de vite 8), `node`
et `npm` dans le PATH. La première construction installe les dépendances
(`npm ci`), et les réinstalle quand le verrou change. vite se lance par
`node node_modules/vite/bin/vite.js`, jamais par `node_modules/.bin/vite` :
c'est un lien symbolique, et le NAS monté en sshfs ne laisse pas lire les
liens.

Le **serveur de développement** recharge la page à chaque enregistrement ; il
indique son adresse en démarrant, et sert à la racine le sommaire des
animations du chapitre (un dossier `animations/` n'a pas d'`index.html`).

On ne reconstruit que ce qui a bougé : `build/animations/.empreinte` garde le
condensé de tout ce dont la construction dépend — les sources du chapitre,
cette bibliothèque, le verrou npm, la feuille du site, le fil d'Ariane. C'est
ce qui permet aux deux hooks de s'en charger sans rien coûter quand rien n'a
changé :

- **pre-commit** : `outils build` construit les animations des chapitres du
  commit, et `outils animations` celles des chapitres dont seules les
  animations ont bougé — toutes, si le commit touche cette bibliothèque, le
  verrou npm ou `gabarits/site.css`. Un échec n'annule pas le commit.
- **pre-push** : `outils site` reconstruit ce qui n'est plus à jour avant de
  recopier `build/animations/` dans le site. Sans Node.js, il publie la
  dernière construction que garde `build/` et le signale, plutôt que de
  retirer du site des animations qui y sont déjà.

## Écrire une page

```html
<!doctype html>
<html lang="fr">
<head>
<meta charset="utf-8">
<title>Machine synchrone</title>
<meta name="description" content="champ glissant, couple">
<script type="module" src="./machine-synchrone.js"></script>
</head>
<body>
<h1>Machine synchrone</h1>
<section class="animation">
<h2>Champ glissant et champ rotorique</h2>
<p>Un paragraphe d'introduction, facultatif.</p>
</section>
</body>
</html>
```

La page n'écrit que son titre et son contenu. `vite.config.js` lui ajoute le
fil d'Ariane et le pied de page du site ; la mise en page vient de
`#animations/page.js`, qu'importe son script :

```js
import { cadre, lance } from '#animations/page.js';
import { Réglages } from '#animations/reglages.js';
import { Scène } from '#animations/scene.js';

lance('section.animation', (section) => {
    const { vue, réglages } = cadre(section); // la scène, et ses réglages à côté
    const scène = new Scène(vue, { position: [10, 4, 5] });
    const panneau = new Réglages(réglages);
    // …
});
```

Le titre et la description sont lus aussi par le site, qui les **évalue en
markup typst** dans le sommaire : ni `_`, ni `*`, ni `#`, ni `$`.

## La bibliothèque

| Module | Rôle |
|---|---|
| `page.js`, `page.css` | la mise en page : celle du site (`gabarits/site.css`), élargie ; `cadre` et `lance` |
| `scene.js` | `Scène` : rendu WebGL, étiquettes, caméra à la souris ou au doigt, poignées que l'on déplace dans l'espace |
| `objets.js` | ce qui se dessine dans l'espace : `Étiquette` (LaTeX), `Flèche`, `Trait`, `Arc`, `repère`, `quadrillage`, la palette `COULEURS` |
| `plan.js` | `Plan` : la même chose à deux dimensions — un canevas aux coordonnées du problème, des étiquettes, des poignées que l'on déplace (un point, ou un objet étendu que l'on prend n'importe où) ; une vue que l'on peut rendre navigable (glisser, molette, pincement, « Vue de départ », comme une scène) ; et de quoi dessiner (`chemin`, `disque`, `flèche`, `pointe`, `aplat`), dont un conducteur vu en coupe (`conducteur`, ⊙ ou ⊗) et des lignes de champ fléchées (`lignesDeChamp`), de loin en loin ou là où elles traversent une droite, comme dans les figures du poly |
| `graphe.js` | `Graphe` : un graphique en SVG — axes (colorés comme leur courbe, pour deux grandeurs à deux échelles), graduations mobiles, courbes, spectres en raies ou en aires, aires hachurées, zones, cotes |
| `carte.js` | la carte d'un champ scalaire : ses valeurs sur une grille, ses lignes de niveau par carrés marchants, mises bout à bout en lignes brisées (`polylignes`), l'écart rond entre deux niveaux |
| `spires.js` | le champ d'une spire circulaire et le flux qui la traverse (intégrales elliptiques) : des spires au solénoïde, et l'aimant droit, nappe de courant sur sa surface latérale |
| `distributions.js` | les scènes « Invariances » et « Plans de symétrie » des chapitres d'électromagnétisme : formes d'une distribution de charges ou de courants, symétries calculées, systèmes de coordonnées |
| `reglages.js` | `Réglages` : curseurs (avec leurs aimants, et un affichage au choix pour un curseur logarithmique), cases, choix et formules, nommés en LaTeX |
| `vite.config.js` | la construction d'un chapitre, l'habillage des pages |

`Plan` reprend les partis pris de `Scène` : rendu à la demande, rien hors de
l'écran, tout se replace. Une animation plane n'a pas besoin de WebGL, et
tient donc sur les machines qui ne l'ont pas.

Un `Graphe` se construit avec ses deux axes, puis distribue des tracés à
replacer :

```js
const spectre = new Graphe({
    x: { min: 0, max: 2.4, nom: 'f', graduations: [0, [1, 'f_p']] },
    y: { min: 0, max: 1.25, graduations: [[1, 'A_p']] },
    grand: true,          // dans une vue plutôt que dans le panneau
});
const raies = spectre.raies({ couleur: COULEURS.vermillon });
raies.place([[1, 1], [1 - fs, h / 2], [1 + fs, h / 2]]);   // à chaque réglage
spectre.grilleX.place([0, [fs, 'f_s'], [1, 'f_p']]);       // même les graduations
```

Quelques partis pris :

- **Rendu à la demande.** Une `Scène` ne redessine que si la caméra a bougé,
  si l'on a appelé `redessine()` après un réglage, ou si elle est animée
  (`àChaqueImage(dt => …)`). Hors de l'écran, elle ne dessine plus ; une
  scène animée continue pourtant de tourner tant que son cadre — la scène et
  son panneau — est à l'écran : sur un téléphone, les courbes sont sous la
  scène, et doivent suivre quand on y descend. `lance` ne crée une scène qu'à
  l'approche de l'écran : un téléphone limite le nombre de contextes WebGL
  ouverts.
- **Des couleurs de schéma.** La palette d'Okabe et Ito, lisible par les
  daltoniens. Les tracés (flèches, traits, points) échappent au rendu
  photographique qu'une scène peut choisir pour ses objets réalistes
  (`toneMapped: false`) : leur couleur reste franche.
- **Tout se replace, rien ne se recrée.** `Flèche.place`, `Trait.trace`,
  `Arc.place`, `Étiquette.place` se rappellent à chaque réglage.

## Pièges rencontrés

- **La feuille du site efface les flèches de KaTeX** : `\vec` est un SVG, et
  `svg { max-width: 100% }` le rapporte à un bloc de largeur nulle. D'où
  `.katex svg { max-width: none; margin: 0 }` dans `page.css`.
- **`LineGeometry.setPositions` fuit** : chaque appel crée de nouveaux tampons
  dans la carte graphique sans libérer les anciens. `Trait.trace` écrit dans
  les siens.
- **Le `CSS2DRenderer` place une étiquette avant d'appeler son
  `onBeforeRender`** : la déplacer là ne prend effet qu'à l'image suivante.
  `Étiquette.àCôté` la décale donc à l'écran, par un `translate` CSS.
- **Une étiquette ne se mesure qu'une fois dans la page**, et le
  `CSS2DRenderer` ne l'y met qu'à sa première image, *après* son
  `onBeforeRender` : `àCôté` la place alors comme si elle n'avait pas de
  largeur, et elle chevauche son arête. Au démarrage, les images suivantes
  rattrapaient l'erreur ; dans un dessin caché que l'on découvre (un autre
  volume choisi dans le panneau), rien ne la rattrapait. `Scène` refait donc les étiquettes dès que l'une d'elles entre
  dans la page.
- **Un graphique ne prend pas de remplissage** : ses légendes sont du HTML
  placé en proportion de sa taille, et un `padding` les décalerait par rapport
  au dessin. On l'espace par des marges (cf. `.vue > .graphique`).
- **Rien ne cache une étiquette** : c'est du HTML posé sur l'image. Celle qui
  nomme un dessin posé sur une face prend l'option `face` (la normale de la
  face) et s'efface quand on la regarde de dos.
- **`hidden` ne cache pas un contrôle du panneau** : ses règles lui donnent
  un `display` qui l'emporte sur celui de l'attribut. `page.css` le rétablit
  (`.panneau [hidden]`).
- **Des phases en progression arithmétique ne font pas un signal
  quelconque** : ajouter le même écart de phase d'une composante à la
  suivante ne fait que décaler la somme dans le temps. Les composantes
  restent en phase au même instant et leur somme est une impulsion bien
  lisse. Il faut un vrai tirage pseudo-aléatoire, de graine fixe pour que le
  signal ne change pas d'un chargement à l'autre (`modulation.js`).
- **Une matrice qui retourne l'espace efface les traits épais** : un `Trait`
  est un ruban tourné vers l'œil, et un ruban a un endroit ; sous la symétrie
  par un plan (déterminant négatif), il était présenté par l'envers et le
  rendu l'écartait. D'où `side: DoubleSide` dans `LineMaterial` — un trait
  n'a pas d'envers. Les `Mesh`, eux, n'en souffraient pas.
- **Les contrôles de la caméra attrapent le pointeur les premiers** :
  `OrbitControls` écoute sur le canevas. Les poignées de `Scène` écoutent
  donc sur le cadre, **en capture**, et arrêtent l'événement avant qu'il
  n'atteigne le canevas quand le pointeur en tient une.
- **`contours` veut des niveaux régulièrement espacés** : une maille en
  déduit par un calcul ceux qu'elle traverse. Retirer un niveau de la liste
  (A_z = 0, par exemple) décale les suivants : des lignes manquent, sans
  que rien ne le signale. Une carte qui saute un niveau se trace en deux
  passes (cf. `cartes-de-champ.js` d'Électromagnétisme 4).
- `THREE.Clock` est déprécié : `Scène` emploie `THREE.Timer`, qu'il faut
  mettre à jour (`update()`) à chaque image.

## Les animations du cours

**Électronique 5** — `modulation.js` montre les trois modulations sur les
mêmes signaux (seul change, en couleur dans la formule, le paramètre de la
porteuse qui varie), puis le signal modulé en amplitude avec son enveloppe et
son spectre, puis les quatre spectres de la chaîne de démodulation synchrone.

La modulation de fréquence s'écrit avec la **primitive** du signal, et non
avec le produit f(t)·t du cours : la fréquence instantanée est la dérivée de
la phase, et la formule abrégée ferait sauter la phase à chaque alternance
d'un créneau. Une note le dit dans le panneau, sous la formule du cours.

Le temps se compte en périodes de porteuse : l'écran en garde toujours trente,
de sorte que le curseur f_s ne fasse varier que la période du signal à
transmettre — une cote la mesure sur le tracé. Sur le signal modulé, la
**modulante** 1 + k s(t) est tracée en bleu de part et d'autre, et
l'**enveloppe** |1 + k s(t)| par-dessus, en pointillés rouges : les deux se
confondent jusqu'à h = 1, au-delà la modulante passe sous zéro et l'enveloppe
la reflète. L'enveloppe n'est tracée qu'en haut — ±|A| et ±A sont le même
couple de courbes, les tracer toutes les deux ne montrerait jamais rien.

Le signal à transmettre est au choix sinusoïdal (deux raies latérales) ou
quelconque : on se donne son spectre, une bande continue, et le signal en est
la somme des composantes — une transformée de Fourier inverse. Son tracé
temporel est normalisé sur la fenêtre affichée, pour que l'enveloppe touche
zéro exactement à h = 1 ; la hauteur de sa bande est celle qu'aurait une raie,
comme dans le poly — une densité spectrale ne se compte pas en volts, et les
amplitudes des composantes d'une bande dense sont bien plus petites que cela.
Le profil de la bande est volontairement **dissymétrique** (deux bosses
inégales) : on voit ainsi, sur le spectre du signal modulé, que la bande du
bas est renversée et celle du haut non, et on suit chacune le long de la
chaîne de démodulation.

À la démodulation, un curseur déplace aussi la porteuse : rapprocher f_p de
f_s fait se chevaucher ce que les filtres doivent séparer. Les filtres sont du
premier ordre, leur gain est tracé par-dessus le spectre qu'ils reçoivent, et
le panneau dit ce qui ressort du signal utile et ce qui reste des raies autour
de 2 f_p.

**Électromagnétisme 1** — deux pages, dont une s'appuie sur `champ.js` : la
physique d'un jeu de charges dans le plan de l'écran, sous deux lois au choix.
Des charges **ponctuelles** (`PONCTUELLES`), celles du cours, comptées en
nanocoulombs et placées à quelques centimètres : le champ sort alors en volts
par mètre et le potentiel en volts, que la carte affiche tels quels sous une
règle de 5 cm. Ou des **fils** infinis perpendiculaires à l'écran (`FILS`),
que l'on juxtapose pour faire une plaque vue par la tranche — c'est le
condensateur plan, et rien d'autre ne donnerait un champ uniforme entre deux
armatures.

`cartes-de-champ.js` (vues planes) trace les lignes de champ — une par part
égale de charge, d'où « une charge double en émet deux fois plus » —, les
équipotentielles par carrés marchants, toujours du même écart de potentiel
(c'est leur resserrement qui dit le champ), et un dégradé peint sur la grille
du potentiel. Le condensateur plan est fait de fils, ce qui donne ses effets
de bord.

Deux écueils, qui ont chacun leur remède dans `champ.js` :

- **Une ligne coupée au bord du cadre part sans jamais revenir.** Entre deux
  charges opposées, celle qui s'élance à l'opposé de sa partenaire s'éloigne
  de cent fois la vue avant de revenir s'y poser — plus de six mètres pour
  deux charges de 3 nC distantes de 5 cm. Hors de la vue, le pas grandit donc
  avec la distance : la ligne y va et en revient en quelques centaines de pas,
  et ce qu'elle fait là-bas ne se voit pas. Une ligne qui s'échappe pour de
  bon s'arrête dès que la charge totale, seule chose qui compte de si loin,
  la pousse vers le dehors.
- **Le potentiel d'une charge ponctuelle varie en 1/r.** À écart fixé, les
  équipotentielles se tassent en un pâté autour des charges, ou désertent la
  carte quand la charge est faible. L'écart suit donc la plus forte des
  charges (une valeur ronde, 1, 2 ou 5 fois une puissance de dix), et le
  panneau l'annonce : c'est lui l'échelle du potentiel.

`symetries.js` (scènes 3D) porte les deux gestes du chapitre — les scènes
sont dans `distributions.js`, que le chapitre suivant reprend —, sur les mêmes
six distributions (charge, boule, fil, plan, spire, deux charges opposées) et
les mêmes trois systèmes de coordonnées.

**Invariances** : chaque curseur applique à la distribution la transformation
qui fait varier une coordonnée — la translation selon x, la rotation autour
de (Oz)… Les coordonnées qui ne correspondent à aucune isométrie (r) n'ont
pas de curseur : hors des cartésiennes, il n'y en a donc que deux. La
position de départ reste en fil de fer, le geste lui-même est dessiné (une
flèche, un arc), et le panneau écrit ce qu'on en déduit : les invariances
trouvées, puis les variables dont le champ dépend encore, `E(M) = E(r)`.

**Plans de symétrie** : un point M que l'on déplace à la main (poignée de
`Scène`), sa base locale, et les trois plans passant par M que dirigent ses
vecteurs de base. Le plan choisi s'affiche et le symétrique de la
distribution est tracé par-dessus. Le panneau donne la nature des trois
plans, puis les composantes qui survivent — le champ est contenu dans tout
plan de symétrie passant par M, et perpendiculaire à tout plan
d'antisymétrie. La scène ne dessine pas le champ : c'est au lecteur de
conclure, et une flèche donnerait d'ailleurs un sens que la symétrie ne
donne pas.

Trois partis pris, sans lesquels rien ne se verrait :

- **Aucun bord ne doit bouger quand la distribution ne bouge pas.** Le fil
  est dessiné bien au-delà de la vue ; le plan, qui ne saurait en sortir de
  tous les côtés, est posé autour de **son point le plus proche de l'origine**
  et s'efface vers le bord. Ce point et cette normale ne dépendent que du
  plan : le glisser le long de lui-même ou le tourner autour de sa normale ne
  déplace alors pas un pixel — ce qui est exactement ce qu'une invariance
  doit donner à voir.
- **Une image posée sur son original doit se voir**, sans changer de couleur —
  c'est la couleur qui dit le signe de la charge. Elle est donc en fil de fer,
  de la même couleur en plus sombre, et rien ne la cache (`depthTest: false`).
  Sa carcasse est plus large que ce qu'elle recouvre et à peine maillée : une
  carcasse serrée ferait une boule pleine, et cacherait la couleur d'en
  dessous.
- **Les positions remarquables s'atteignent exactement.** Une symétrie se
  calcule, sur les formes qui décrivent la distribution (un point, une
  droite, un plan, une sphère, un cercle) ; à un millième près, ce n'en est
  plus une. La main n'y arriverait jamais : M se pose donc de lui-même sur
  l'axe (Oz) et dans le plan (O x y), qui sont le plan médiateur des deux
  charges, celui de la spire et le plan chargé.

**Électromagnétisme 2** — les mêmes deux pages, pour le champ magnétique,
avec `champ.js` pour physique : des fils rectilignes (courants en ampères,
longueurs en centimètres, champ en teslas) et des spires coaxiales, dont le
champ et le flux s'écrivent avec les intégrales elliptiques K et E
(moyenne arithmético-géométrique).

`cartes-de-champ.js` ne suit pas les lignes de champ pas à pas : ce sont les
lignes de niveau d'une fonction dont le champ dérive, A_z pour les fils,
ψ = r A_θ pour les spires (2πψ est le flux à travers le disque de rayon r).
Elles se ferment d'elles-mêmes, sans rien de ce qui compliquait `champ.js`
au chapitre précédent, et `polylignes` les met bout à bout pour y poser des
pointes à distance régulière, dans le sens du champ.

- **Fils** : pour A_z, des niveaux régulièrement espacés font une carte à
  flux constant — ce que suppose la méthode du cours pour lire la norme sur
  le resserrement des lignes. L'écart suit le plus fort des courants (le
  panneau l'annonce en µWb par mètre de fil), et l'on ne trace rien à moins
  de 6 mm d'un fil, où les cercles s'entasseraient. La case « Champ en M »
  trace aussi la ligne qui passe par M : posé sur le point de champ nul de
  deux fils de même sens ou de l'hexagone (celui de l'exercice « Piège à
  neutrons »), M montre deux lignes qui se croisent.
- **Spires** : une coupe dans un plan qui contient l'axe ne peut pas être à
  flux constant — la densité des lignes y vaut rB et non B. Les lignes sont
  donc celles qui traversent le plan médian en des points régulièrement
  espacés, entre l'axe et les spires : dans un champ uniforme, elles le
  sont aussi. On empile N spires jointives (écart fixe, n fixé) ; deux
  graphiques rapportent le champ à μ₀nI, sur l'axe et selon r au milieu —
  pris entre deux spires, sans quoi il traverserait un fil. La grille de ψ
  est symétrique : on n'en calcule qu'un quart.

`symetries.js` fournit six distributions de courant (fil, spire, solénoïde,
tore, nappe, deux fils opposés) à `distributions.js`. Le sens du courant se
porte sur un vecteur `o`, transporté avec la forme — comme un vrai vecteur
le long d'un fil, d'une nappe et d'un tore, comme un pseudo-vecteur autour
d'une spire ou d'un solénoïde, dont une symétrie par un plan renverse la
circulation. Les deux fils sont couchés selon (Ox), pour que leur plan
médiateur soit (O x y), où M se pose de lui-même.

Le sens du courant se dessine par des **pointes**, placées d'après les seules
formes et non attachées au dessin : sans quoi une translation le long d'un
fil ou une rotation autour de l'axe d'une spire les ferait glisser, et
l'invariance ne se verrait plus. L'image par le plan porte les siennes aux
mêmes places : quand elle recouvre l'original, chaque pointe pleine est dans
une carcasse qui pointe dans le même sens (symétrie) ou à l'opposé
(antisymétrie). Une case, décochée au départ, montre le champ en M et son
reflet dans le plan : dans un plan de symétrie, le reflet est l'opposé du
champ — c'est le pseudo-vecteur.

**Électromagnétisme 4** — trois pages, toutes planes.

`cartes-de-champ.js` reprend les figures du poly (`Simulations/`), aux mêmes
dimensions et aux mêmes niveaux. D'abord l'aimant droit, la spire et le
dipôle de même moment (`aimant.js`), dont on peut superposer les lignes à
celles du dipôle : loin d'eux, elles se confondent. L'aimant est une nappe de
courant découpée en deux cents spires régulièrement espacées : à soixante-
quatre (nœuds de Gauss), la carte faisait des lacets le long de son flanc.
Puis les circuits magnétiques, sans entrefer, avec un entrefer que l'on règle
et l'électroaimant dont on déplace le barreau. Leur champ se calcule à chaque
réglage, et à chaque mouvement de la vue (`circuit.js`), comme dans
`Simulations/lib.py` — A_z par volumes finis, μ_r = 10⁵ —, avec quelques
différences qui le rendent assez rapide pour suivre la main :

- la grille n'est fine que dans la vue, d'un pas proportionnel à sa largeur
  (deux cents mailles : 1 mm dans la vue de départ du cadre, et le même coût
  à tout zoom), et ses pas grandissent au-delà jusqu'au bord lointain où
  A_z = 0, qui englobe tout le circuit même quand on zoome sur un coin ;
- elle **épouse le fer** : chaque bord de rectangle devient une face de
  cellule (la plus proche s'y déplace, ou l'on en ajoute une). Une cellule à
  cheval sur le fer et l'air perdait l'air qu'elle contenait, parce que le
  flux tourne en elle : selon que la grille tombait ou non sur les bords,
  le champ de l'électroaimant variait de 5 % (13 % une fois dézoomé). Le
  champ dans l'entrefer ne dépend plus du pas ni du cadrage. Les lignes se
  tracent sur une grille régulière rééchantillonnée, le champ se lit sur
  celle du calcul ;
- le coefficient d'une face se calcule sur le fer qu'elle traverse (couches
  en série le long de la fibre, fibres en parallèle), ce qui vaut encore
  pour un rectangle qu'une grille ne pourrait pas épouser ;
- le système se résout par gradient conjugué préconditionné par une
  factorisation de Cholesky incomplète **modifiée** : une soixantaine
  d'itérations quelle que soit μ_r, contre plus de sept cents avec la seule
  diagonale. Sans la modification (MIC(0) avec ω = 1), il en faut deux à
  trois fois plus.

Tant que l'on manipule, le calcul se fait sur une grille de cent mailles
(une vingtaine de millisecondes) ; un quart de seconde après, sur celle de
deux cents (une centaine). Les deux cartes de la page sont navigables
(rapprochées deux fois, éloignées quatre fois) : on voit au loin les lignes
de l'aimant rejoindre celles du dipôle. Pour l'aimant, le nombre de spires
suit la distance du point à la nappe — deux cents tout contre, douze au
loin —, sans quoi une vue dézoomée coûterait plusieurs secondes. L'écart de flux entre deux lignes est fixé pour chaque
circuit : quand l'entrefer s'ouvre, les lignes se raréfient. On ne trace ni
la ligne A_z = 0, qui file vers le bord du calcul, ni celles qui frôlent un
extrême de A_z, qui ne font qu'un lacet le long d'une rangée de fils. Les
pointes sont posées là où les lignes traversent l'entrefer, comme dans le
poly. Le panneau compare le champ au milieu de l'entrefer à μ₀Ni/e (μ₀Ni/2e
pour les deux entrefers de l'électroaimant) : l'écart grandit avec
l'entrefer. Sous un barreau décalé sur le côté, on le mesure au milieu de
ce que la branche a en face d'elle. La règle prend à peu près le cinquième
de la vue, d'une longueur ronde.

La troisième section règle μ_r de 1 à 10⁵ (curseur sur l'exposant, deux
cents positions, aimanté sur les puissances de dix) dans trois situations :
un noyau droit dans sa bobine (le clou de la situation déclenchante), le
circuit fermé, et un blindage — un tube carré dans un champ uniforme, imposé
au bord du calcul par les cellules fantômes (A_z = B₀ y), avec une marge de
30 cm pour que le tube le dérange à peine. Autour d'une bobine, douze lignes
entre les extrêmes de A_z quel que soit μ_r : on voit le chemin du flux, pas
sa quantité ; dans le champ uniforme, un écart de flux fixe, à mi-chemin
des multiples du pas (pas de ligne sur l'axe, qui traverserait le blindage).
Le panneau donne B/B(μ_r = 1) au centre de la bobine ou du blindage, le
calcul sans fer étant refait sur la même grille, seulement quand elle
change : environ 10 pour le noyau droit dès μ_r ≈ 10³ (la forme limite le
gain), 0,28 μ_r pour le circuit fermé, 17/μ_r pour le blindage. Le
champ dans le blindage n'étant qu'une petite part du champ extérieur, ce
calcul se résout à 10⁻⁵ au lieu de 10⁻³ (à 10⁻³, il était faux d'un quart).
Le fer est d'autant plus soutenu que μ_r est grand, et les pointes de lignes
que le fer resserre sont écartées d'au moins 24 px (`lignesDeChamp`,
option `écart`).

`ising.js` simule le modèle d'Ising à deux dimensions (réseau de 128 × 128,
dynamique de Metropolis, 240 pas de Monte-Carlo par seconde). Les moments
sont vermillon vers le haut, bleus vers le bas, éclaircis pour de grands
aplats. Le point (H, M) se place sur le graphique du cycle, avec une trace
au choix ; l'excitation alternative est une sinusoïde de 2 400 pas par
période. Le cycle dépend de cette vitesse — le retournement attend la
naissance d'un domaine — : à 2 400 pas, H_c ≈ 1 à 0,5 T_C, 0,35 à 0,9 T_C,
et le cycle se referme au-dessus de T_C. Il n'y a pas de bouton pour
désaimanter par une excitation d'amplitude décroissante : un réseau d'Ising
sans désordre n'a qu'un champ coercitif, et resterait figé à ±M_s dès que
l'amplitude passe dessous ; chauffer au-delà de T_C, en revanche, marche.

`bobine.js` (bobine avec cœur magnétique, à tension sinusoïdale imposée ;
la page ne parle ni de transformateur ni de tension du secteur) reprend la
construction de l'animation de Wikimedia Commons citée dans le cours : la
tension imposée et le champ B(t) à gauche, le cycle au milieu, le courant
i(t) dessous, le temps défilant à partir du cycle, et les projections d'un
graphique à l'autre. Ce sont trois `Graphe`
de même taille dans une grille sans espace, pour que les échelles communes
coïncident. Les cycles (`noyau.js`) suivent le modèle de Takács — des
tangentes hyperboliques décalées de ±H_c, relevées pour que le cycle se
ferme à toute amplitude —, dont chaque branche se renverse : à B donné, on
trouve H. Quatre matériaux : linéaire, saturable sans hystérésis, doux, dur,
avec une approche lente de la saturation comme celle d'une tôle de fer au
silicium. L'échelle du courant suit son maximum, de valeur ronde en valeur
ronde ; sur un écran étroit, les graduations se réduisent aux extrêmes et
les légendes reprennent la taille du panneau. Le curseur règle l'amplitude
U_max de u (0 à 150 V, 130 V au départ) ; avec N = 200, S = 14 cm²,
f = 50 Hz, elle mène B_max de 0 à 1,7 T, au-delà du coude de saturation.

**Analyse vectorielle** — `operateurs.js` applique les opérateurs à des
champs plans (`champs.js`) : le gradient et le laplacien à un champ scalaire,
peint en dégradé d'une seule teinte, la divergence, le rotationnel et le
laplacien vectoriel à un champ de flèches. On déplace un point M, et
l'opérateur y est dessiné selon ce qu'il rend : un disque marqué de son signe
pour un scalaire — rouge et +, comme une charge positive, car une divergence
positive est une source —, une flèche pour un vecteur du plan, ⊙ ou ⊗ pour le
rotationnel, seul vecteur qui sorte de l'écran. Les vecteurs de l'opérateur
sont orange : en violet, ils se confondaient avec le noir des flèches du
champ. La case « dans tout le plan » répète ce dessin sur une grille serrée,
au centre des cases que délimitent les flèches du champ.

Les champs sont choisis pour ce qu'ils démentent : une source radiale partout,
mais de divergence nulle hors des charges (le champ électrique d'un cylindre
chargé) ; un tourbillon dont le rotationnel n'est non nul qu'au cœur (le champ
magnétique d'un fil épais) ; un cisaillement aux lignes droites qui fait
pourtant tourner la roue à aubes ; un col, courbé dans les deux sens, de
laplacien nul. Les deux tubes ont un profil gaussien plutôt qu'une densité
uniforme, qui ferait une arête à leur bord, où le laplacien vectoriel serait
infini.

Tous les opérateurs se calculent par différences finies, sur n'importe quel
champ : en ajouter un ne demande que sa formule. Ils ne s'annulent donc jamais
tout à fait, et le seuil en deçà duquel ils sont nuls (`SEUIL`) se prend sur
**l'échelle du champ**, jamais sur celle de l'opérateur : la divergence d'un
tourbillon n'est que du bruit, et, rapportée à son propre maximum — du bruit
lui aussi —, elle couvrait la carte de disques.

**Systèmes de coordonnées** — `systemes.js` décrit les trois systèmes par des
données : coordonnées et bornes, position, base locale, longueurs des arêtes,
formules des éléments de surface et de volume, construction du point.
`coordonnees.js` en tire trois animations, les mêmes pour tous : `point`,
`volume` et `surface` (un élément par coordonnée tenue constante). Chaque
coordonnée a sa couleur, celle de son curseur, de son vecteur de base et des
arêtes le long desquelles elle varie. Les cotes des arêtes (r dθ…) se placent
à chaque image sur une arête du contour où la formule est exacte : r dθ sur
l'arc de rayon r, pas sur celui de rayon r + dr.

En cylindriques et en sphériques, l'animation `volume` propose aussi, au
choix comme les éléments de surface, le volume creux — cylindre creux de hauteur h, boule creuse —, entre les
rayons r et r + dr, c'est-à-dire l'élément de volume étendu à tout un tour.
Il est décrit dans `systemes.js` (`creux`) par ses faces, ses bords et ses
cotes, et garde les couleurs de l'élément : les cercles du cylindre sont
bleus comme les arcs r dθ, r et dr vermillon, h vert. La sphère n'a pas de
bord : ses équateurs, en gris, ne sont là que pour l'œil. Le rayon qui porte
r et dr passe sous les parois translucides, et il est dessiné après elles —
sous deux couches, on ne le voyait plus. Chaque volume a sa vue de départ
(`Scène.vueDeDépart(vue)`) : la boule, centrée en O, ne tient pas dans celle
de l'élément. Les figures du poly suivent les mêmes couleurs
(`schemas/couleurs.typ`).

**Conversion 1** — `puissance.js` règle l'impédance Z = R + jX d'un dipôle
sous une tension imposée, u = U cos ωt avec U_eff = 230 V : deux curseurs, ou
la pointe de Z que l'on tire dans le diagramme de Fresnel (un `Plan`), où R,
X et l'angle φ = arg Z sont dessinés — X est la réactance, comme dans le
cours, Y y étant l'admittance. À côté, u et i sur un même graphique, chacun à
son échelle et dans sa couleur (u à gauche, i à droite), avec la cote φ/ω du
retard de i sur u ; dessous, p = u i, hachurée sur une période — « / »
au-dessus de l'axe, « \ » dessous, deux aires que le dipôle purement réactif
rend égales — et sa moyenne P en pointillés. Le temps se compte en périodes,
rien ne défile. R et X ont un aimant sur 0 (4 Ω, au curseur comme à la
pointe de Z). Les échelles de i et de p sont fixes, choisies par
l'utilisateur : ±40 A et ±5 kW, comme ±400 V pour u. Elles ne couvrent pas
les plus petits |Z| (i sort sous 7 Ω, p sous 9 à 18 Ω selon φ) : les deux
graphiques sont construits avec `coupe: true`, qui arrête courbes et aires
au cadre, et le nom de P se cache quand sa droite en sort. cos φ se calcule comme R/|Z|, exactement nul quand R = 0. Z = 0 est un court-circuit : le
courant et la puissance ne sont pas tracés.

**Conversion 3** — `machine.js` dessine la machine synchrone diphasée et
bipolaire, coupée en son milieu ; `machine-synchrone.js` la fait tourner. Les
conventions sont celles du cours : le circuit statorique 1 d'axe θ = 0, le
circuit 2 d'axe θ = −90°, parcourus par i₁ = I cos(ωt) et i₂ = I cos(ωt + π/2) ;
le rotor tourne toujours au synchronisme, θ_r = ωt − α. Il est lisse, comme le
veut l'hypothèse d'un entrefer constant.

Chaque circuit a N spires (curseur, 5 au départ), logées dans N encoches de
part et d'autre de son axe. Les champs ne sont pas supposés sinusoïdaux : ils
se calculent à partir des conducteurs, par le théorème d'Ampère — le champ
saute d'un cran à chaque conducteur et reste de moyenne nulle —, et sont donc
en marches. Les spires sont placées pour que ces marches soient égales et
épousent un cosinus (cos φ_k = 1 − (2k + 1)/N) : pour N = 1, c'est la spire
unique du cours et son champ en créneau ; quand N → ∞, on retrouve le champ
glissant B_s ∝ cos(ωt − θ) et B_r ∝ cos(θ − θ_r) : c'est le dernier cran du
curseur de N. Le couple affiché reste celui du cours,
Γ_max sin α : avec des champs en marches, il ondule autour d'une moyenne
proportionnelle à sin α.

À leur place exacte, des conducteurs des deux circuits statoriques
tomberaient presque les uns sur les autres (à 0,2° pour N = 17), et la
largeur des encoches, réglée sur les deux plus proches, sautait d'un N à
l'autre. On garde leur ordre autour de l'alésage, mais on les espace selon
leur densité moyenne, N/2 (|sin θ| + |cos θ|) par radian : deux encoches
voisines sont toujours à √2/N radian au moins, la largeur ne dépend plus que
de N, et aucun conducteur ne bouge de plus d'un écart entre encoches — les
champs tendent toujours vers la sinusoïde. Les fils des têtes de bobines ont
un diamètre en 1/N.

Le panneau trace aussi B_s et B_r en fonction de θ, avec des amplitudes
différentes (B_r vaut 0,6 B_s) : rien ne les lie, B_s suit I, B_r suit I_e.

Chaque circuit a sa couleur, celle de ses fils et de son courant : vert pour
le circuit 1, bleu pour le 2, rouge pour le rotor ; les champs, violet (B_s)
et orange (B_r). La caméra est orthographique, de face au départ.

`collecteur.js` dessine une machine à courant continu bipolaire, vue du côté
du collecteur, et fait commuter ses balais : seule la bobine dont les lames
les touchent conduit.

Chacune des deux pages a une seconde animation, où le moteur entraîne une
charge (`charge.js` : l'arbre et son inertie, le couple résistant, le
chronogramme de la vitesse). Le couple résistant Γ_r est celui d'un frein : il
s'oppose au mouvement, et à l'arrêt il retient l'arbre tant que le moteur ne
le dépasse pas — il ne fait jamais tourner le rotor à l'envers.

- **Machine synchrone** : le champ statorique tourne à ω, que règle un curseur
  (en rad/s, 6 au départ), et J dΩ/dt = Γ_max sin α − Γ_r avec dα/dt = ω − Ω.
  La machine est celle de la limite N → ∞, sans ses conducteurs : stator et
  rotor lisses, champs sinusoïdaux. α s'ajuste à la charge ; au-delà de Γ_max,
  le rotor décroche et s'arrête, et il ne repart pas quand on allège la
  charge. On le relance par le bouton « Relancer au synchronisme », ou comme
  on démarre un vrai moteur : en ramenant ω sous 3 rad/s environ, où le rotor
  arrêté s'accroche seul, puis en la remontant peu à peu (le rotor suit
  jusqu'à 3 rad/s² ; un saut de ω de plus de 3 rad/s le fait décrocher). Le
  chronogramme trace Ω et, en pointillés, ω. Deux choix sans lesquels rien de
  cela ne se verrait. Un **amortissement** (les amortisseurs d'une machine
  réelle, absents du cours), couple proportionnel au glissement près du
  synchronisme, sans quoi α oscillerait sans fin ; il s'annule au-delà d'un
  glissement de 3 rad/s, sans quoi il ferait redémarrer seul le rotor arrêté,
  en moteur asynchrone, à toute pulsation. Et la pulsation propre √(Γ_max/J)
  des oscillations de α, 1,9 rad/s, est **sous ω/2** au départ : au-delà, un
  rotor à l'arrêt s'accroche de lui-même au champ statorique. L'inertie n'est
  pas réglable. Un saut brutal de la charge peut faire décrocher le moteur un
  peu avant Γ_max (α dépasse son équilibre) : c'est physique, et laissé.
- **Machine à courant continu** : tension U constante, inductance négligée,
  donc J dΩ/dt = Γ_max (1 − Ω/Ω₀) − Γ_r avec Ω₀ = U/Φ₀ et Γ_max = Φ₀U/R, le
  couple de démarrage. La machine est dessinée sans encoches ni courants
  (`rotor(M, { lisse: true })`) : on voit tourner le collecteur. Le point de
  fonctionnement glisse le long de la caractéristique couple-vitesse ; le
  moteur s'arrête si Γ_r dépasse Γ_max, et repart seul quand on allège la
  charge, à la différence du moteur synchrone. L'inertie n'est pas réglable.

**Conversion 4** — deux pages planes, bâties de la même façon : à gauche le
schéma du montage (un `Plan`), à droite les chronogrammes (trois `Graphe`
empilés), que parcourt le même instant. Elles sont **à l'échelle 1**, à la
demande de l'utilisateur : la fréquence affichée est celle à laquelle les
interrupteurs commutent à l'écran, de l'ordre du hertz ou moins. Il n'y a
pas de ralenti à deviner ; en contrepartie les inductances se comptent en
henrys, pour que L f et L/(R T) gardent des valeurs ordinaires. Les
chronogrammes couvrent un nombre entier de périodes (trois pour le hacheur,
deux pour l'onduleur) : l'instant revient au début sans que rien ne saute,
quelle que soit la fréquence. Leurs abscisses se comptent donc en périodes,
mais **l'axe reste gradué en secondes**, à la demande de l'utilisateur :
`temps.js` pose les secondes rondes, qui glissent sous les courbes quand la
fréquence change — c'est là qu'elle se voit —, et une cote marque T sur le
chronogramme de la tension. Rien ne s'intègre pas à pas, les
régimes périodiques s'écrivent ; `rl.js` donne le courant d'un dipôle R-L
sous tension constante (exponentiel, affine sans résistance) et son
intégrale.

`schema.js` dessine les schémas comme ceux du poly — fils, interrupteurs
ouverts ou fermés, résistor, bobine, sources (de tension, de courant,
alternative) — et le courant : la maille qu'il parcourt est repassée en
couleur, et des pointes y avancent d'autant plus vite qu'il est fort. **Les
pointes ne doivent pas sauter à la commutation** là où le courant continue
de passer (remarque de l'utilisateur) : les mailles d'une page partent
toutes du même point, commencent par la charge, et le pas des pointes divise
leurs longueurs (20 et 14 pour le hacheur, 22,8 deux fois pour l'onduleur,
au pas de 1,2). Leur avance suit le courant de la charge, pas celui de la
source.

Dans les deux pages, la charge se choisit : source de courant idéale, dipôle
R-L, moteur. **Un moteur se règle par son couple résistant**, pas par son
courant : l'utilisateur trouvait bizarre de régler ⟨i_s⟩, qui est une
conséquence.

`hacheur.js` est le hacheur série du cours (E = 18 V, la perceuse de la
situation déclenchante). Le moteur à courant continu est une inductance L,
sa force contre-électromotrice et une résistance R, nulle au départ et alors
absente du schéma. Le couple résistant fixe ⟨i_s⟩ = Γ_r/Φ₀ (Φ₀ = 10 mWb),
et E_cém = αE − R⟨i_s⟩ donne la vitesse. Conduction discontinue quand le
courant devrait s'annuler — les deux interrupteurs sont ouverts et
u_s = E_cém jusqu'à la fin de la période ; E_cém se calcule sans
résistance, se cherche par dichotomie sinon. Moteur à l'arrêt si
αE ≤ R Γ_r/Φ₀ : il ne reste que R et L. Les bornes des curseurs gardent
i_s sous 6 A environ, dans une échelle fixe.

`onduleur.js` est le pont du cours (E = 100 V, f de 0,1 à 1 Hz), commandé
avec α = 1/2 ou par la MLI de l'exercice « Onduleur alimentant une charge
inductive » : N périodes de MLI par période, le rapport cyclique
(1 + cos(2πk/N))/2 pris au début de la k-ième, comme dans le code de
l'exercice. La source de courant est sinusoïdale, en retard de φ sur le
fondamental de u. Le moteur synchrone est une phase R, L, e, où e est
sinusoïdale, d'amplitude Φ_max ω (Φ_max = 18 Wb, pour qu'elle tienne dans
l'échelle de u jusqu'à 1 Hz) ; le courant est la somme
de la réponse de R-L à u et de sa réponse à −e. Le couple résistant fixe le
retard δ de e sur le fondamental de u (amplitude U), par
Γ_r = Φ_max (U cos(φ − δ) − Φ_max ω cos φ)/Z pour deux phases, sur la
branche stable. Au-delà du couple maximal le moteur décrocherait : on le
laisse à cette limite et une note le dit, car **e doit toujours rester
visible** (demande de l'utilisateur). En MLI, une case trace ce que la commande vise :
E cos(2πt/T), et le courant sinusoïdal que cette tension ferait passer dans
la charge.

**Phénomènes de transport 1** — trois pages planes, des gaz de particules
simulés pas à pas, chacune avec son générateur pseudo-aléatoire de graine
fixe.

`mesoscopique.js` : cent mille particules pesantes dans un récipient à
parois réfléchissantes, tirées selon la loi de Boltzmann (positions en
exp(−y/H), vitesses gaussiennes, H = σ²/g = 30 cm ; le récipient a 1 m de haut,
les densités se comptent par m², la simulation étant plane) : chacune décrit des
paraboles, et la répartition reste stationnaire sans qu'il faille rien
imposer. Le graphique trace δN/δV pour 160 côtés du carré à la fois, en
progression géométrique (abscisse logarithmique), d'un seul passage sur le
gaz : chaque particule va dans la case du plus petit carré qui la contient,
puis des sommes cumulées. **Le carré ne sort jamais du récipient** (demande
de l'utilisateur : au-delà, δN/δV n'a plus de sens) : M reste à a/2 des
parois, le curseur s'arrête au plus grand côté qui tient autour de M,
a_max(M), et la courbe s'arrête là (sans zone grisée ni repère,
à sa demande). En pointillés, la
densité exacte n(M). La vue se zoome (quarante fois), pour voir le carré
quand il est petit ; la hauteur, 1 m, est cotée sur la figure. Une
hauteur L servant aussi d'unité (« a = 0,10 L ») n'était pas claire. Les particules
s'écrivent pixel par pixel dans une image (`Pixels`) tant qu'elles sont
petites : cinquante mille chemins par image tombaient déjà à dix images
par seconde ; zoomées, ce sont des disques. Le texte de la section est déplacé
entre la vue et le graphique.

`densite-de-courant.js` : des porteurs à vitesse d'ensemble horizontale,
dans un domaine périodique un peu plus grand que la vue ; la charge qui
traverse le segment dS est comptée par intersection de segments à chaque
pas. **Piège :** sans agitation, les porteurs repassent devant dS à chaque
tour du domaine ; tirés tout à fait au hasard, ils laissaient dans la bande
que barre dS 10 % de porteurs de trop ou de moins, et le décompte restait
faux sans jamais se corriger. Les ordonnées sont donc également réparties
(une par tranche, permutées par blocs de douze), les abscisses suivent le
nombre d'or et sont brouillées de ±0,7 côté : ni réseau visible, ni amas, et
Q/t reste à quelques pour cent de j·dS dès les premières secondes (une
suite R₂ ou une grille tirée au hasard dessinaient l'une un cristal, l'autre
des colonnes). L'agitation redonne à chaque porteur une vitesse au hasard
avec la probabilité dt/τ. dS a une longueur fixe (2,5 côtés), sans curseur ;
l'angle α est dessiné sur la figure (arc depuis l'horizontale) plutôt
qu'expliqué dans le panneau, et le texte de la page se réduit à une phrase,
à la demande de l'utilisateur.

`drude.js` : des électrons dans un domaine périodique deux fois plus grand
que la vue dans chaque direction ; choc avec la probabilité dt/τ (sous-pas
de 0,04 τ au plus), vitesse redonnée au hasard sans mémoire, accélération
−eE/m_e entre deux chocs. E se règle dans les deux sens. Le graphique balaie
20 s et repart de zéro ; il porte la moyenne des vitesses selon x et la
solution exacte du modèle à frottement fluide, intégrée avec les mêmes
réglages : couper le champ fait voir les deux régimes transitoires se
superposer. Pas d'ions dessinés (demande de l'utilisateur : le modèle tire
l'instant des chocs au hasard, il n'y a pas d'obstacles). La vue est ralentie
et le champ énormément exagéré, ce que le texte de la page dit en clair, avec
le rapport réel, 10⁻¹⁰. L'électron suivi est remplacé par le plus proche du
centre quand il sort de la vue. La description du graphique est déplacée
juste au-dessus de lui.

**Phénomènes de transport 2** — `diffusion.js`, deux animations planes,
dont la physique est dans `barreau.js` : l'équation de la diffusion résolue
par volumes finis à schéma explicite. Le temps affiché est le **temps réel**
(la diffusion se compte en minutes ou en heures) : la vitesse de l'animation
se choisit (×1 à ×1 000) et reste affichée. Les températures sont peintes dans
la palette RdYlBu renversée (0 °C bleu, 100 °C rouge), d'un seul dégradé
(linéaire pour le barreau, radial pour l'œuf) : peintes maille par maille,
elles laissaient de fines rayures.

- **Barreau** : 20 cm, calorifugé latéralement, uniforme à 20 °C au départ
  (demande de l'utilisateur : pas de profil de départ à choisir). Il est
  dessiné au-dessus du graphique T(x), à l'aplomb de ses abscisses (marges de
  10 % de part et d'autre du graphique, vue large de 25 cm). Chaque extrémité
  est un thermostat (T₁ = 100 °C et T₂ = 20 °C au départ) ou calorifugée ;
  deux extrémités calorifugées conservent exactement l'énergie. La
  diffusivité se règle sur une échelle logarithmique, de 10⁻⁷ à 2·10⁻⁴ m²/s
  (l'acier de l'application du cours au départ), et le panneau donne
  τ = L²/D. Le profil du régime stationnaire, en pointillés, est affine entre
  deux thermostats, uniforme sinon. Schéma stable pour D dt/dx² ≤ 1/3 (la
  maille du bord échange avec un thermostat à une demi-maille d'elle) : on
  prend 0,3, et cent mailles, pour que D = 2·10⁻⁴ à ×1 000 reste fluide.
- **Œuf** : une boule plongée dans l'eau à 100 °C, à 20 °C au départ, cuite
  dur quand son centre atteint 70 °C ; avec D = 1,5·10⁻⁷ m²/s, l'œuf de poule
  (boule de 4,7 cm, 60 g) cuit en 10 min, celui de caille (2,6 cm) en 3 min,
  celui d'autruche (13,5 cm) en 1 h 26 — les données de la situation
  déclenchante. Le curseur du diamètre a ses aimants sur ces trois œufs,
  marqués sous lui (`repères` de `Réglages.curseur`, une `datalist`), dont le
  nom s'affiche alors ; l'axe d du graphique est gradué aux mêmes valeurs. Le schéma en couches sphériques est stable pour
  D dt/dr² ≤ 1/6 (la maille du centre, de volume dr³/3) ; il redonne la
  solution exacte à 0,3 % près. À droite, la température au centre en
  fonction du temps (fenêtre d'une fois et demie la cuisson, en minutes
  rondes, abscisses comptées en fraction de la fenêtre) et la durée de
  cuisson en fonction du diamètre, calculée par la série exacte
  2 Σ (−1)^(k+1) exp(−k²π²Dt/R²) (`duréeAuCentre`) : une parabole, avec le
  point du diamètre choisi. La vue et les graphiques sont dans une grille en
  `minmax(0, 1fr)` : en `1fr` seul, le canevas imposait sa largeur à sa
  colonne.

**Phénomènes de transport 3** — deux pages planes ; `commun.js` porte les
boutons de lecture, le hasard et l'écriture des nombres.

- `loi-de-fick.js` : cent mille particules (ou cent, mille, dix mille) en marche au
  hasard, d'abord dans la moitié gauche d'un récipient de 5 cm. Chacune va
  en ligne droite à la vitesse v et tire une nouvelle direction après un
  parcours moyen ℓ : D = vℓ/2 dans le plan. ℓ = 2,5 mm est fixe, et énorme
  devant celui d'un gaz : le bilan des passages est de l'ordre de ℓ/L fois
  leur nombre, et ne se verrait pas sinon. On compte les passages à travers
  une surface déplaçable pendant 1 s ; leur bilan se compare à −D ∂n/∂x,
  tiré de la solution exacte (images tant que Dt est petit, série de Fourier
  ensuite), à moins de 4 % près au total. L'animation est en **temps réel** :
  accélérée cinq fois, elle comptait « pendant 5 s » ce qu'on voyait en une.
  Déplacer la surface efface les
  mesures. Le premier point est sous la courbe : pendant les premiers
  instants, les particules n'ont pas encore changé de direction.
- `etalement.js` : une tache gaussienne, σ² = σ₀² + 2Dt, dans un gaz, l'eau
  ou un gel. Le dessin est le même pour les trois, seule la durée change
  (5 s, 14 h, 28 h pour atteindre 1 cm). Le temps ne s'arrête pas : quand il
  dépasse la fenêtre du graphique, celle-ci s'élargit (durée × 4, largeur
  × 2), la vue de la tache restant à la même échelle ; la couleur suit la loi de
  Beer-Lambert. **Temps réel par défaut**, avec une accélération au choix
  (×10 à ×10 000).
