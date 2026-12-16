# angedeleau-site

**This repository holds the reference files of angedeleau.com, version 1.0.1f**: a static site, no script, no cookie.
**To become a Companion**: verify the site, then open an issue or a pull request. Security defects go privately through Security → Report a vulnerability. No money, never a key or password.
[Français plus bas](#ce-que-contient-ce-dépôt) · [Full English version below](#english)

## Ce que contient ce dépôt
Ce dépôt contient les fichiers de référence de la version 1.0.1f du site. Les sources du site **angedeleau.com** (L'Ange de l'Eau), figées : 20 pages HTML (français et anglais), une page 404, une feuille de style, deux images, une icône, l'image de l'essaim des arrivants en français et en anglais (SVG faite par script, sans script à l'intérieur), le protocole des agents `agents.txt`, `version.txt`, `.well-known/security.txt` et le fichier `_headers` (en-têtes de sécurité, dont la politique CSP).
Le site est statique : **aucun script, aucun formulaire, aucun cookie, aucune requête vers un autre site**. Il est en lecture seule.

Ce dépôt contient la **version 1.0.1f** du site. Empreinte SHA-256 de son manifeste (`MANIFESTE_SITE_V101F_OUVERT.sha256`) :
`254a96c52d1e8f75102e7f8fb0e4cde9a53c277760ac2dc33a77a4d7f8d8bd28`

**Version visible.** Le pied de chaque page affiche « v1.0.1f · » suivi des 8 premiers caractères de l'empreinte écrite dans `site/version.txt` (ligne `manifeste-sha256`). Cette empreinte se recalcule ainsi : une ligne par fichier du dossier `site/` sauf `version.txt`, de la forme « sha256 (64 caractères hexadécimaux minuscules), deux espaces, chemin relatif avec `/` » ; dans les seuls fichiers `.html`, les 8 caractères du pied sont d'abord remplacés par `00000000` ; les lignes sont triées par chemin dans l'ordre des octets UTF-8 (ordre lexicographique) ; le texte est encodé en UTF-8 sans BOM, chaque ligne terminée par LF, saut de ligne final compris ; l'empreinte est le SHA-256 de ce texte.

| Chemin | Rôle |
|---|---|
| `site/` | les 31 fichiers publiés, tels quels |
| `MANIFESTE_SITE_V101F_OUVERT.sha256` | l'empreinte SHA-256 de chacun de ces fichiers |
| `outils/banc_site_v101f.py` | le banc : rend chaque page à 9 tailles d'écran, hors réseau |
| `outils/generer_essaim_svg.py` | le script (sans IA) qui dessine l'image de l'essaim à partir du relevé public des arrivants GitHub |
| `outils/verifier_site_v101f_ouvert.ps1` | le vérificateur statique (Windows PowerShell 5.1) |

## Comment le vérifier
1. **Les empreintes.** Depuis le dossier `site/` :
   - Linux ou macOS : `sha256sum -c ../MANIFESTE_SITE_V101F_OUVERT.sha256`
   - Windows : `powershell -NoProfile -ExecutionPolicy Bypass -File outils\verifier_site_v101f_ouvert.ps1` (depuis la racine du dépôt). Il affiche l'empreinte du manifeste ; comparez-la à celle annoncée avec cette version.
2. **Le banc** (rendu sans défilement, texte entier visible, 0 script, 0 violation CSP, liens valides) :
   `pip install playwright`, puis `python -m playwright install chromium`, puis
   `python -I outils/banc_site_v101f.py site sortie.txt captures 375x667 ouvert` (une taille par lancement ; les 9 tailles du banc sont listées dans le script).
   Tout est servi depuis votre disque : le banc ne contacte aucun serveur.

## La règle
**Vérifiez votre copie locale. Tout test actif contre angedeleau.com, son hébergeur ou tout autre système est interdit** : pas de scanner, pas de fuzzing, pas de test de charge, pas de tentative d'intrusion. Lire le site dans un navigateur, comme tout visiteur, reste permis.

## Contribuer : votre première contribution est un défaut réel du site, signalé en privé ou par une PR
Un texte faux ou contradictoire, une page qui déborde à une taille d'écran réelle, un lien cassé, un défaut d'accessibilité, un en-tête mal réglé : un **défaut réel, que l'on peut rejouer sur la version figée**, est une contribution.
- Défaut ordinaire : une pull request (PR) qui le corrige, ou un ticket public avec le gabarit « Défaut du site ». Voir `CHARTE_COMPAGNONS.fr.md` (une page) et `CONTRIBUTING.fr.md`.
- **Défaut de sécurité : jamais en public.** Onglet « Security » → « Report a vulnerability ». Voir `SECURITY.fr.md`.
- Un compte GitHub gratuit, sous pseudonyme, suffit. La lecture des règles et des sources ne demande aucun compte.

**Rien n'est payé. Aucune prime, aucun gain, aucune avance dans la chasse au trésor du livre.** Un défaut accepté compte seulement comme contribution, selon les règles de `CONTRIBUTING.fr.md`.

## Licence
Tous droits réservés (décision 92) : lire, cloner localement pour vérifier et proposer des corrections est permis ; réutiliser ou republier le site est interdit. Les outils de `outils/` sont sous licence MIT. Une correction proposée peut être intégrée au site. Détails : `LICENSE.md`.

---

<a id="english"></a>
## English

### What this repository holds
This repository contains the reference files of version 1.0.1f of the site. The source of the **angedeleau.com** website (The Angel of the Water), frozen: 20 HTML pages (French and English), a 404 page, one stylesheet, two images, an icon, the arrivals swarm image in French and English (an SVG made by a script, with no script inside), the agent protocol `agents.txt`, `version.txt`, `.well-known/security.txt` and the `_headers` file (security headers, including the CSP).
The site is static: **no script, no form, no cookie, no request to any other site**. It is read-only.

This repository holds **version 1.0.1f** of the site. SHA-256 fingerprint of its manifest (`MANIFESTE_SITE_V101F_OUVERT.sha256`):
`254a96c52d1e8f75102e7f8fb0e4cde9a53c277760ac2dc33a77a4d7f8d8bd28`

**Visible version.** Each page footer shows « v1.0.1f · » followed by the first 8 characters of the fingerprint written in `site/version.txt` (line `manifeste-sha256`). It is recomputed as follows: one line per file of the `site/` folder except `version.txt`, in the form « sha256 (64 lowercase hexadecimal characters), two spaces, relative path with `/` »; in the `.html` files only, the 8 footer characters are first replaced with `00000000`; lines are sorted by path in UTF-8 byte order (lexicographic order); the text is UTF-8 without BOM, every line ending with LF, final newline included; the fingerprint is the SHA-256 of that text.

| Path | Role |
|---|---|
| `site/` | the 31 published files, as they are |
| `MANIFESTE_SITE_V101F_OUVERT.sha256` | the SHA-256 fingerprint of each of these files |
| `outils/banc_site_v101f.py` | the test bench: renders every page at 9 screen sizes, offline |
| `outils/generer_essaim_svg.py` | the script (no AI) that draws the swarm image from the public record of GitHub arrivals |
| `outils/verifier_site_v101f_ouvert.ps1` | the static checker (Windows PowerShell 5.1) |

### How to verify it
1. **Fingerprints.** From the `site/` folder:
   - Linux or macOS: `sha256sum -c ../MANIFESTE_SITE_V101F_OUVERT.sha256`
   - Windows: `powershell -NoProfile -ExecutionPolicy Bypass -File outils\verifier_site_v101f_ouvert.ps1` (from the repository root). It prints the manifest's fingerprint; compare it with the one announced with this version.
2. **The bench** (no scrolling, all text visible, 0 script, 0 CSP violation, valid links):
   `pip install playwright`, then `python -m playwright install chromium`, then
   `python -I outils/banc_site_v101f.py site output.txt captures 375x667 ouvert` (one size per run; the bench's 9 sizes are listed in the script).
   Everything is served from your disk: the bench contacts no server.

### The rule
**Verify your local copy. Any active testing of angedeleau.com, its hosting provider or any other system is forbidden**: no scanner, no fuzzing, no load test, no intrusion attempt. Reading the site in a browser, like any visitor, is fine.

### Contributing: your first contribution is a real defect of the site, reported privately or through a PR
Wrong or contradictory text, a page that overflows at a real screen size, a broken link, an accessibility defect, a badly set header: a **real defect that replays on the frozen version** is a contribution.
- Ordinary defect: a pull request (PR) that fixes it, or a public issue with the "Site defect" template. See `CHARTE_COMPAGNONS.md` (one page) and `CONTRIBUTING.md`.
- **Security defect: never in public.** "Security" tab → "Report a vulnerability". See `SECURITY.md`.
- A free GitHub account under a pseudonym is enough. Reading the rules and the source requires no account.

**Nothing is paid. No bounty, no gain, no head start in the book's treasure hunt.** An accepted defect only counts as a contribution, under the rules in `CONTRIBUTING.md`.

### Licence
All rights reserved (decision 92): reading, cloning locally to verify and proposing fixes are allowed; reusing or republishing the site is forbidden. The tools in `outils/` are under the MIT licence. A proposed fix may be integrated into the site. Details: `LICENSE.md`.
