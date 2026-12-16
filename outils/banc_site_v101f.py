# banc_site_v101f.py (v1.0.1f) : fabrique par faire_banc_v101f.py depuis banc_site_v101e.py (voir son en-tete).
# banc_site_v101e.py (v1.0.1e, consignes 0856/0857/0919/0923, 16/12/2026) : copie de banc_site_v101.py, fabriquee par faire_banc_v101e.py.
# AJOUTS v1.0.1e : _headers TOUJOURS identique a la v1.0.1d (79da465a, aucune regle de securite changee) ; .svg de l'essaim servi ;
#   vues essaim/swarm visees ; C9 de la porte rouge sans la promesse repetee (B319) ; E1-E3 : essaim-fr/en.svg autonomes (0 script,
#   0 lien, 0 ressource externe, 0 attribut on*), < 20 Ko, affiches (image chargee) dans la porte bleue.
# --- en-tete v1.0.1 ---
# banc_site_v101.py (v1.0.1, consignes 1817/1830, 15/12/2026) : copie adaptee de banc_site_v1b.py.
# AJOUTS v1.0.1 : B6 BLOQUANT (aucun fichier public ne contient attaq/attack, casse ignoree) ; A4 (phrase d'ancrage au plus 1 fois par page) ;
#   C9 (mode ferme/ouvert : texte attendu, lien GitHub permis seulement sur Rejoindre et porte rouge en ouvert) ; mots : 0 Ecrivez-moi,
#   0 lien angedeleau.com, 0 adresse postale hors hebergeur (mention legale LCEN), mots interdits et tutoiement de verifier_site_v1.ps1 ;
#   chaque display:none seul dans sa regle ; ancres des ecrans glissants (B7). Les <details> des Mentions sont devenus des ecrans.
# Usage v1.0.1 : python -I banc_site_v101.py <site> <sortie.txt> <captures> <W>x<H> ferme|ouvert
# --- en-tete d'origine ---
# banc_site_v1b.py : banc du site statique site_v1b (consigne 1119, seance du 15/12/2026). Derive de banc_site_v1.py
# (lui-meme derive de banc_un_ecran3.py, BANC_ECRAN3_1030). Memoire du PC basse : un navigateur relance par page, une taille
# par lancement.
# Ce que le banc prouve, pour chaque page EN et FR et chaque ancre declaree, a la taille donnee (+ mode mobile tactile sous
# 500 px de large) : sans defilement vertical ni horizontal, pied visible, 0 script, 0 violation CSP, aucune requete hors du
# site, TEXTE ENTIER VISIBLE (ni masque, ni hors ecran, ni rogne), aucune police visible sous 11 px, reduced-motion -> 0
# animation. Une fois : liens internes valides (page + ancre, y compris les liens rel=alternate), liens externes permis page
# par page, 0 attribut style, 0 data URI, images webp sans metadonnees, _headers identique au site actuel, 404.
# Hors reseau : tout est servi depuis le disque avec la CSP de _headers.
#
# ADAPTATIONS A site_v1b ET LEUR JUSTIFICATION (une ligne chacune) :
# A1 Ancres : celles de LABO_SITE_V1.md par.3 (#choice, #doors, #compagnon/#proof/#path, 5 vues bleues, #offer, #book, #from-...)
#    remplacent #p2/#p3/#s2..#s5 de site_v1, qui n'existent pas dans site_v1b ; chaque ancre est visee et doit amener sa cible a l'ecran.
# A2 Navigation de tete repliee : seuls les liens .tete .nav a.nm peuvent etre caches, et seulement si la fenetre fait au plus 700 px de
#    large (meme exception que .nv de site_v1, mais plus etroite : le lien de langue et toute la nav sur grand ecran restent controles).
# A3 Marque de tete (.tete .marque) cachee sur telephone avec la navigation : permis seulement si son texte exact est visible dans le pied.
# A4 Retour intelligent (.tete .retour r-defaut / r-alt) : alternatives sans script ; exactement UN lien de retour doit etre visible, et
#    sous une ancre #from-X ce doit etre .r-X (le banc verifie donc en plus que le retour sans script marche).
# A5 Doublons declares (.omb / .htitre de l'Accueil, a la place de data-alt) : le cache est permis seulement si le texte du jumeau est
#    identique et que le jumeau est visible (ses textes passent tous les controles).
# A6 Sections repliables <details> fermees (Mentions) : leur texte est derriere un clic sur un <summary> visible ; le summary est controle,
#    et le banc verifie en plus que chaque <details>, ouvert seul, tient a l'ecran sans defilement.
# A7 Carrousels declares (.glisse de la porte bleue ; main.corps des portes rouges et Entreprises quand il defile en x avec scroll-snap x) :
#    une diapositive (enfant du carrousel) peut etre hors champ horizontal, mais son texte doit tenir dans la diapositive, la diapositive
#    dans le carrousel (sans defilement vertical interne) et le carrousel a l'ecran ; les diapositives ont une ancre testee (A1).
# A8 Liens externes : seulement ceux de LABO par.4 et seulement sur leurs pages (amazon.fr et caisse sur Livre, mailto sur Entreprises) ;
#    aucun lien vers www.angedeleau.com ni angedeleau.com/... ; rel=alternate est un lien de page (verifie), plus une ressource.
# Renforcement : aucune police visible sous 11 px (consigne 1119 bis) ; ruban : seul le texte qui defile est exempte, pas son badge.
# Usage : python -I banc_site_v1b.py <site_v1b> <sortie.txt> <dossier_captures> [<W>x<H>]
import sys, os, re, hashlib, glob
from html.parser import HTMLParser
from playwright.sync_api import sync_playwright
S = sys.argv[1]; OUT = sys.argv[2]; CAP = sys.argv[3]
os.makedirs(CAP, exist_ok=True)
H = "https://essai.invalid"
HEADERS_ATTENDU = "79da465a13eeec438bf8bdc9412252b1b90bfc5a08fa60939c9e5f810a75edb3"
rouge = 0; lignes = []
def ok(c, m):
    global rouge
    lignes.append(("VERT  " if c else "ROUGE ") + m); rouge += (not c)
fh = os.path.join(S, "_headers")
ok(hashlib.sha256(open(fh, "rb").read()).hexdigest() == HEADERS_ATTENDU, "_headers identique a celui du site actuel (79da465a..., meme CSP)")
csp = re.search(r"Content-Security-Policy: (.*)", open(fh, encoding="utf-8").read()).group(1).strip()
ROUTES = {"/": "index.html", "/home": "home.html", "/red": "red.html", "/blue": "blue.html", "/business": "business.html", "/book": "book.html",
          "/legal": "legal.html", "/join": "join.html", "/fr": "fr.html", "/fr/accueil": "fr/accueil.html", "/fr/rouge": "fr/rouge.html",
          "/fr/bleue": "fr/bleue.html", "/fr/entreprise": "fr/entreprise.html", "/fr/livre": "fr/livre.html", "/fr/mentions": "fr/mentions.html",
          "/fr/rejoindre": "fr/rejoindre.html", "/agents": "agents.html", "/fr/agents": "fr/agents.html", "/missions": "missions.html", "/fr/missions": "fr/missions.html"}
TYPES = {".html": "text/html; charset=utf-8", ".css": "text/css", ".webp": "image/webp", ".svg": "image/svg+xml", ".txt": "text/plain; charset=utf-8"}
TAILLES = [(375, 667), (390, 844), (1366, 640), (1920, 1080), (680, 594), (768, 600), (1024, 600), (1280, 600), (812, 375)]
MODE = sys.argv[5]; assert MODE in ("ferme", "ouvert")
if len(sys.argv) > 4: TAILLES = [tuple(int(x) for x in sys.argv[4].split('x'))]  # une taille par lancement (memoire)
# A8 : liens externes permis, page par page (LABO_SITE_V1.md par.4)
# Retouche 1503/1505/1506 (15/12/2026) : Amazon B0HLY6B8V3 -> B0HLZ5TZRR (decision 91) ; angedeleau.com/livre permis sur Livre et
# angedeleau.com/conditions sur Mentions (consigne 1503 et 1452) ; le controle "aucun href vers angedeleau.com" exempte ces 4 liens, page par page.
GH = "https://github.com/Spawn669/angedeleau-site"
PAGES_GH = {"fr/rejoindre.html", "join.html", "fr/rouge.html", "red.html"}
EXT_PERMIS = {"https://www.amazon.fr/dp/B0HLZ5TZRR": {"book.html", "fr/livre.html"}}
if MODE == "ouvert": EXT_PERMIS[GH] = PAGES_GH
# v1.0.1e (consigne 1016, decision 110 bis) : lien simple vers le Short publie, chacun sur sa porte bleue
EXT_PERMIS["https://www.youtube.com/shorts/DvAZLztVByc"] = {"fr/bleue.html"}
EXT_PERMIS["https://www.youtube.com/shorts/SxggLsx8CCw"] = {"blue.html"}
# v1.0.1f : le depot depuis /agents ; les tickets de mission (modele mission.md) depuis /missions seulement
if MODE == "ouvert": EXT_PERMIS[GH] = PAGES_GH | {"agents.html", "fr/agents.html"}
EXT_PERMIS[GH + "/security/advisories/new"] = {"agents.html", "fr/agents.html", "missions.html", "fr/missions.html"}  # Gemini 018 : signalement prive en lien
for f_ in ("missions.html", "fr/missions.html"):
    for u_ in re.findall(r'href="([^"]+)"', open(os.path.join(S, f_), encoding="utf-8").read()):
        u_ = u_.replace("&amp;", "&")
        if u_.startswith(GH + "/issues/new?template=mission.md&title="): EXT_PERMIS.setdefault(u_, set()).add(f_)

# ---- controles statiques ----
class P(HTMLParser):
    def __init__(s): super().__init__(); s.ids = set(); s.liens = []; s.styles = 0; s.res = []
    def handle_starttag(s, t, a):
        a = dict(a)
        if "id" in a: s.ids.add(a["id"])
        if "style" in a: s.styles += 1
        if t == "a" and "href" in a: s.liens.append(a["href"])
        for k in ("src", "srcset"):
            if k in a: s.res.append(a[k])
        if t == "link" and "href" in a:
            if a.get("rel") == "alternate": s.liens.append(a["href"])  # A8 : lien vers la page jumelle, verifie comme lien
            else: s.res.append(a["href"])
        if t == "script": s.res.append("SCRIPT")
pages = {}
for f in glob.glob(os.path.join(S, "**", "*.html"), recursive=True):
    p = P(); txt = open(f, encoding="utf-8").read(); p.feed(txt); pages[os.path.relpath(f, S).replace(os.sep, "/")] = (p, txt)
ok(sorted(k for k in pages if k != "404.html") == sorted(ROUTES.values()), f"20 pages + 404 presentes ({len(pages)} fichiers html)")
externes = {}; casses = []
for f, (p, txt) in sorted(pages.items()):
    ok(p.styles == 0, f"{f} : 0 attribut style ({p.styles})")
    ok("data:" not in txt, f"{f} : aucune data URI")
    ok("SCRIPT" not in p.res, f"{f} : aucune balise script")
    for r in p.res:
        for u in re.split(r",\s*", r):
            u = u.split(" ")[0]
            if u and not u.startswith("/"): casses.append(f"{f} -> ressource non locale {u}")
            elif u and not os.path.isfile(os.path.join(S, u.lstrip("/"))): casses.append(f"{f} -> ressource absente {u}")
    for h in p.liens:
        if re.match(r"^[a-z]+:", h): externes.setdefault(h, []).append(f); continue
        chemin, _, ancre = h.partition("#")
        cible = f if chemin == "" else ROUTES.get(chemin)
        if cible is None: casses.append(f"{f} -> {h} (page inconnue)"); continue
        if ancre and ancre not in pages[cible][0].ids: casses.append(f"{f} -> {h} (ancre absente)")
ok(not casses, f"liens internes et ressources valides ({len(casses)} defaut)" + ("".join("\n      " + c for c in casses)))
for u, fs in sorted(externes.items()):
    lignes.append(f"INFO  lien externe {u} : {len(fs)} occurrence(s) dans {', '.join(sorted(set(fs)))}")
hors = [f"{u} dans {f}" for u, fs in externes.items() for f in fs if f not in EXT_PERMIS.get(u, set())]
ok(not hors, "liens externes = seulement amazon.fr (pages Livre), YouTube (porte bleue, sa langue)" + (" et GitHub (Rejoindre, porte rouge)" if MODE == "ouvert" else "")
   + "".join("\n      " + c for c in hors))
ok(not any(re.match(r"https?://(www\.)?angedeleau\.com", h) and f not in EXT_PERMIS.get(h, set()) for f, (p, _) in pages.items() for h in p.liens),
   "aucun lien vers angedeleau.com (ni href, ni mailto)")
# ---- v1.0.1 : controles par mots (texte visible = HTML sans balises) ----
ANC = ("Ancrage Bitcoin du manifeste du noyau déclaré. Preuve en préparation.", "Core manifest anchoring reported. Proof pending.")
E = "\u00e9"
INTERDITS = re.compile(r"\btien(s|t|nent)\b|\btenir\b|\bhold\b|r" + E + r"compens|reward|top\s*10|10 premiers|\bCave\b|\bGPL\b|20\s*%|payhip", re.I)
TUTOI = re.compile(r"(^|[^\w])(tu|toi|ton|ta|tes|t\u2019|t')(?=[^\w]|$)", re.I)
HEBERGEUR = "101 Townsend St, San Francisco, CA 94107"
POSTAL = re.compile(r"\b\d{1,4}\s*(bis|ter)?,?\s+(rue|avenue|av\.|bd|boulevard|chemin|impasse|all" + E + r"e|place|quai|route|street|st\b|road)|\b\d{5}\b(?!\d)", re.I)
import html as _h
def visible(txt): return _h.unescape(re.sub(r"<[^>]+>", " ", txt)).replace("\u00a0", " ")
publics = [os.path.join(r_, x) for r_, _, fs in os.walk(S) for x in fs]
att = [os.path.relpath(p, S) for p in publics if re.search(rb"attaq|attack", open(p, "rb").read(), re.I)]
ok(not att, f"B6 BLOQUANT : aucun fichier public ne contient attaq/attack ({len(publics)} fichiers lus)" + "".join("\n      " + a for a in att))
for f, (p, txt) in sorted(pages.items()):
    v = visible(txt)
    n = sum(txt.count(a) for a in ANC)
    ok(n <= 1, f"{f} : phrase d'ancrage au plus 1 fois ({n})")
    ok(not re.search(r"crivez-moi|write to me", v, re.I), f"{f} : 0 Ecrivez-moi")
    m = INTERDITS.search(v); ok(not m, f"{f} : aucun mot interdit" + (f" ({m.group(0)})" if m else ""))
    if f.startswith("fr"):
        m = TUTOI.search(v); ok(not m, f"{f} : aucun tutoiement" + (f" ({m.group(0).strip()})" if m else ""))
    m = POSTAL.search(v.replace(HEBERGEUR, "")); ok(not m, f"{f} : aucune adresse postale (hors hebergeur, mention legale)" + (f" ({m.group(0)})" if m else ""))
    t_ = txt
    if f in ("agents.html", "fr/agents.html"):  # 1328 : seuls www.angedeleau.com et github.com/Spawn669 font foi, ecrit en texte (jamais en lien)
        ok(not re.search(r'href="[^"]*angedeleau\.com', txt), f"{f} : angedeleau.com jamais en lien")
        t_ = t_.replace("https://www.angedeleau.com/agents.txt", "").replace("www.angedeleau.com", "")
    ok(not re.search(r"angedeleau\.com/|www\.angedeleau\.com", t_), f"{f} : aucun lien ou adresse web angedeleau.com" + (" (hors mention qui fait foi)" if t_ != txt else ""))
    nv = len(re.findall(r'class="vue[ "]', txt))
    if nv: lignes.append(f"INFO  {f} : {nv} ecran(s) glissant(s)")
# C9 : version fermee ou ouverte
FERME = {"fr/rejoindre.html": "Les inscriptions des Compagnons sont actuellement fermées.", "fr/rouge.html": "Les inscriptions des Compagnons sont actuellement fermées.",
         "join.html": "Compagnon registration is currently closed.", "red.html": "Compagnon registration is currently closed."}
C9 = {"fr": "Pour devenir Compagnon : créez un compte GitHub gratuit (un pseudonyme suffit), vérifiez le code du site, proposez un correctif ou signalez un défaut en privé. Aucun argent, jamais de clé ni de mot de passe.",
      "en": "To become a Compagnon: create a free GitHub account (a pseudonym is enough), check the site’s code, propose a fix or report a flaw privately. No money, never a key or password."}
for f in sorted(PAGES_GH):
    v = re.sub(r"\s+", " ", visible(pages[f][1])); a_gh = GH in pages[f][0].liens
    if MODE == "ferme": ok(FERME[f] in v and not a_gh and "GitHub" not in v, f"{f} : version fermee (texte ferme, aucun lien GitHub)")
    else:
        c9 = C9["fr" if f.startswith("fr") else "en"]
        if f in ("fr/rouge.html", "red.html"):  # B319 : la promesse n'est dite qu'une fois, dans la ligne .petit
            c9 = c9.split(" Aucun argent")[0].split(" No money")[0]
            prom = "Aucun argent. Jamais de clé, de graine ni de mot de passe." if f.startswith("fr") else "No money. Never a key, seed or password."
            ok(v.count(prom) == 1 and v.count("Aucun argent") + v.count("No money") == 1, f"{f} : B319 promesse dite une seule fois")
        ok(c9 in v and a_gh and FERME[f] not in v, f"{f} : version ouverte (texte C9 exact et lien {GH})")
# CSS : chaque display:none seul dans sa regle
css = open(os.path.join(S, "site.css"), encoding="utf-8").read(); css = re.sub(r"/\*.*?\*/", "", css, flags=re.S)
dn = [m.group(0)[:90] for m in re.finditer(r"[^{}]+\{([^{}]*)\}", css) if re.search(r"display\s*:\s*none", m.group(1)) and m.group(1).strip().rstrip(";").replace(" ", "") != "display:none"]
ok(not dn, f"site.css : chaque display:none seul dans sa regle ({len(dn)} defaut)" + "".join("\n      " + d.strip() for d in dn))
for im in glob.glob(os.path.join(S, "*.webp")):
    b = open(im, "rb").read()
    ok(b[:4] == b"RIFF" and b[8:12] == b"WEBP" and not any(c in b for c in (b"EXIF", b"XMP ", b"ICCP")), f"{os.path.basename(im)} : webp sans metadonnees")

for l in ("fr", "en"):
    sv = os.path.join(S, f"essaim-{l}.svg")
    b_ = open(sv, "rb").read() if os.path.isfile(sv) else b""
    ok(0 < len(b_) < 20000, f"E1 essaim-{l}.svg present et < 20 Ko ({len(b_)} octets)")
    ok(not re.search(rb"(?i)<script|<foreignobject|\son[a-z]+\s*=|href|@import|url\((?!#)|https?:(?!//www\.w3\.org/2000/svg)", b_), f"E2 essaim-{l}.svg autonome : 0 script, 0 lien, 0 ressource externe, 0 attribut on*")
    ok(b"prefers-reduced-motion:reduce" in b_, f"E2 essaim-{l}.svg : animation coupee en reduced-motion")
# ---- v1.0.1f : controles de fond (consigne 1352) ----
pr_ = open(os.path.join(S, "agents.txt"), "rb").read(); hp_ = hashlib.sha256(pr_).hexdigest()
for f_ in ("agents.html", "fr/agents.html"):
    ok(hp_ in pages[f_][1], f"F1 {f_} : empreinte affichee = sha256 de /agents.txt ({hp_[:16]}...)")
    ok("shrincs.review (licence MIT)" in pages[f_][1] or "shrincs.review (MIT licence)" in pages[f_][1], f"F2 {f_} : attribution MIT visible")
ok(b"shrincs.review (licence MIT)" in pr_ and not re.search(rb"(?i)alliance|partenaire|partner", pr_), "F2 agents.txt : attribution, jamais alliance ni partenaire")
st_ = open(os.path.join(S, ".well-known", "security.txt"), encoding="utf-8").read()
ok(all(k in st_ for k in ("Contact: " + GH + "/security/advisories/new", "Expires: ", "Preferred-Languages: fr, en", "Canonical: ", "Policy: ")), "F3 security.txt : Contact (signalement prive GitHub), Expires, langues, Canonical, Policy")
ok(re.search(r"Expires: (\d{4}-\d\d-\d\d)", st_).group(1) > "2026-12-16", "F3 security.txt : date d'expiration future")
txts_ = {f: visible(t) for f, (p, t) in pages.items()}; txts_["agents.txt"] = pr_.decode("utf-8")
for f_, v_ in sorted(txts_.items()):
    m_ = re.search(r"(?i)\bancr[ée]e?s?\b|\banchored\b|\b5\s*min|\bt[ée]l[ée]charg|\bdownload|chantiers sensibles|open source|\balliance\b|\bpartenaire|\bpartner", v_)
    ok(not m_, f"F4 {f_} : aucun mot ou promesse interdits (ancré, 5 min, téléchargement, open source, alliance)" + (f" ({m_.group(0)})" if m_ else ""))
for f_ in ("missions.html", "fr/missions.html"):
    n_ = len(re.findall(r"mission\.md&amp;title=", pages[f_][1])); ok(n_ == 5, f"F5 {f_} : 5 missions, chacune vers le modele de ticket mission ({n_})")
ok(not any("script" in x.lower() for x in os.listdir(S)), "F6 aucun fichier script publie")
vt_ = os.path.join(S, "version.txt")
vtt_ = open(vt_, encoding="utf-8").read() if os.path.isfile(vt_) else ""
mv_ = re.search(r"^version: (\S+)$", vtt_, re.M); mm_ = re.search(r"^manifeste-sha256: ([0-9a-f]{64})$", vtt_, re.M)
ok(bool(mv_ and mm_), "F7 /version.txt present (version et manifeste)")
if mv_ and mm_:
    pied_ = "· " + mv_.group(1) + " · " + mm_.group(1)[:8] + "</p></footer>"
    sans_ = [f for f, (p, t) in pages.items() if pied_ not in t]
    ok(not sans_, f"F7 pied de chaque page = « {pied_[2:-13]} » (version et 8 caracteres de /version.txt)" + "".join("\n      " + x for x in sans_))
if mm_ and mv_:
    l_ = []
    for r_, _, fs_ in os.walk(S):
        for x_ in fs_:
            q_ = os.path.relpath(os.path.join(r_, x_), S).replace(os.sep, "/")
            if q_ == "version.txt": continue
            b_ = open(os.path.join(r_, x_), "rb").read()
            if q_.endswith(".html"): b_ = b_.replace((" · " + mv_.group(1) + " · " + mm_.group(1)[:8] + "</p></footer>").encode("utf-8"), (" · " + mv_.group(1) + " · 00000000</p></footer>").encode("utf-8"))
            l_.append((q_, hashlib.sha256(b_).hexdigest()))
    m_ = "".join("%s  %s\n" % (h, q) for q, h in sorted(l_, key=lambda x: x[0].encode("utf-8")))
    ok(hashlib.sha256(m_.encode("utf-8")).hexdigest() == mm_.group(1), f"F7 manifeste de /version.txt = manifeste recalcule ({mm_.group(1)[:8]}...)")
# ---- controles dans Chrome ----
JS_TEXTE = r"""()=>{const W=innerWidth,H=innerHeight,bad=[];
const vis=e=>{const cs=getComputedStyle(e);const r=e.getBoundingClientRect();return cs.display!=='none'&&cs.visibility!=='hidden'&&r.width>0&&r.height>0};
const norm=s=>s.replace(/\s+/g,' ').trim();
const pied=document.querySelector('footer');const piedTxt=pied&&vis(pied)?norm(pied.innerText):'';
const rets=[...document.querySelectorAll('.tete .retour')];const retVis=rets.filter(vis);
if(rets.length&&retVis.length!==1)bad.push('retour : '+retVis.length+' lien(s) de retour visible(s) au lieu de 1');
const jum={'omb':'.htitre','htitre':'.omb'};
const fermes=new Set();
const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
while(n=w.nextNode()){const s=n.data.trim();if(!s)continue;const el=n.parentElement;
 if(el.closest('svg,.ruban'))continue;
 const lab=s.slice(0,40);const rg=document.createRange();rg.selectNodeContents(n);const rs=[...rg.getClientRects()].filter(q=>q.width>0);
 const det=el.closest('details:not([open])');
 if(det&&!el.closest('summary')){const su=det.querySelector('summary');if(!su||!vis(su))bad.push('repliable sans summary visible : '+lab);fermes.add(det);continue;}
 if(!rs.length){
  const nm=el.closest('.tete .nav a.nm');if(nm){if(W<=700)continue;bad.push('nav cachee sur grand ecran : '+lab);continue;}
  const mq=el.closest('.tete .marque');if(mq){if(W<=700&&piedTxt.includes(norm(mq.innerText||mq.textContent)))continue;bad.push('marque cachee sans texte au pied : '+lab);continue;}
  if(el.closest('.tete .retour.r-alt,.tete .retour.r-defaut')&&retVis.length===1)continue;
  const d=el.closest('.omb,.htitre');if(d){const k=d.classList.contains('omb')?'omb':'htitre';const t=document.querySelector(jum[k]);
   if(t&&vis(t)&&norm(t.textContent)===norm(d.textContent))continue;bad.push('doublon sans jumeau visible identique : '+lab);continue;}
  bad.push('masque : '+lab);continue;}
 const fs=parseFloat(getComputedStyle(el).fontSize);if(fs<10.95)bad.push('police '+fs+' px < 11 : '+lab);
 const ct=el.closest('.glisse,main.corps');const car=!!ct&&getComputedStyle(ct).overflowX!=='visible'&&getComputedStyle(ct).scrollSnapType.startsWith('x')&&ct.scrollWidth>ct.clientWidth+1;let sl=null;
 if(car){sl=el;while(sl.parentElement!==ct)sl=sl.parentElement;while(getComputedStyle(sl).display==='contents'){const c=[...sl.children].find(x=>x.contains(el));if(!c)break;sl=c;}}
 for(const q of rs){
  if(car){const c=sl.getBoundingClientRect(),k=ct.getBoundingClientRect();
    if(q.top<c.top-1||q.bottom>c.bottom+1||q.left<c.left-1||q.right>c.right+1){bad.push('hors diapositive : '+lab);break;}
    if(c.top<k.top-1||c.bottom>k.bottom+1||ct.scrollHeight>ct.clientHeight+1){bad.push('diapositive rognee en hauteur : '+lab);break;}
    if(k.top<-1||k.bottom>H+1||k.left<-1||k.right>W+1){bad.push('carrousel hors ecran : '+lab);break;} continue;}
  if(q.left<-1||q.right>W+1||q.top<-1||q.bottom>H+1){bad.push('hors ecran : '+lab);break;}
  let a=el,cl=false;while(a&&a!==document.body){const cs=getComputedStyle(a);if(cs.overflowX!=='visible'||cs.overflowY!=='visible'){const b=a.getBoundingClientRect();if(q.top<b.top-1||q.bottom>b.bottom+1||q.left<b.left-1||q.right>b.right+1){cl=true;break;}}a=a.parentElement;}
  if(cl){bad.push('rogne : '+lab);break;}}}
return bad}"""
JS_ANCRE = r"""a=>{const e=document.getElementById(a);if(!e)return 'ancre absente';
if(a.startsWith('from-')){const v=[...document.querySelectorAll('.tete .retour')].filter(x=>getComputedStyle(x).display!=='none');
 return (v.length===1&&v[0].classList.contains('r-'+a.slice(5)))?'':'retour visible = '+v.map(x=>x.className).join('|');}
const r=e.getBoundingClientRect();let ct=e.parentElement;while(ct&&ct!==document.body&&getComputedStyle(ct).overflowX==='visible')ct=ct.parentElement;
if(ct&&ct!==document.body&&ct.scrollWidth>ct.clientWidth+1){const k=ct.getBoundingClientRect();return (r.left>=k.left-2&&r.right<=k.right+2)?'':'diapositive hors champ ('+Math.round(r.left)+')';}
return (r.top>=-1&&r.top<innerHeight&&r.left>=-1&&r.right<=innerWidth+1)?'':'cible hors ecran'}"""
JS_DETAILS = r"""()=>{const ds=[...document.querySelectorAll('details')];const res=[];
for(const d of ds){ds.forEach(x=>x.open=false);d.open=true;const sh=document.documentElement.scrollHeight;
 const ps=[...d.querySelectorAll('p')];const out=ps.some(p=>{const r=p.getBoundingClientRect();return r.bottom>innerHeight+1||r.right>innerWidth+1||r.height===0});
 if(sh>innerHeight||out)res.push((d.id||'?')+' ouvert : scrollHeight '+sh);}
ds.forEach(x=>x.open=false);return res}"""
sorties = []
def servir(route):
    u = route.request.url
    if not u.startswith(H): sorties.append(u); return route.abort()
    p = u[len(H):].split("#")[0].split("?")[0]
    f = ROUTES.get(p, p.lstrip("/"))
    fp = os.path.join(S, f.replace("/", os.sep))
    if not os.path.isfile(fp): return route.fulfill(status=404, body=open(os.path.join(S, "404.html"), "rb").read(), headers={"Content-Type": "text/html; charset=utf-8", "Content-Security-Policy": csp})  # comme Pages : 404.html
    route.fulfill(status=200, body=open(fp, "rb").read(), headers={"Content-Type": TYPES[os.path.splitext(fp)[1]], "Content-Security-Policy": csp})
CIBLES = list(ROUTES)
# A1 : ancres reelles de site_v1b (LABO par.3)
CIBLES += ["/#choice", "/fr#choix", "/home#doors", "/fr/accueil#portes", "/book#book", "/fr/livre#livre", "/business#offer", "/fr/entreprise#offre"]
CIBLES += ["/red#citadel", "/red#path", "/red#proof", "/red#compagnon", "/fr/rouge#citadelle", "/fr/rouge#parcours", "/fr/rouge#preuve", "/fr/rouge#compagnon"]
CIBLES += ["/join#registration", "/fr/rejoindre#inscription"]
CIBLES += ["/legal#" + a for a in ("publisher", "hosting", "terms", "privacy", "privacy-host", "rights", "ip")] + ["/fr/mentions#" + a for a in ("editeur", "hebergement", "conditions", "donnees", "donnees-hebergeur", "droits", "propriete")]
CIBLES += ["/blue#swarm", "/fr/bleue#essaim"]
CIBLES += ["/agents#" + a for a in ("prompt", "scope", "rules", "proof", "next")] + ["/fr/agents#" + a for a in ("phrase", "perimetre", "regles", "preuve", "ensuite")]
CIBLES += ["/missions#" + a for a in ("verify", "translate", "phone", "headers", "accessibility")] + ["/fr/missions#" + a for a in ("verifier", "traduire", "telephone", "en-tetes", "accessibilite")]

CIBLES += ["/blue#" + a for a in ("status", "ranking", "network", "stake", "timeline")] + ["/fr/bleue#" + a for a in ("etat", "classement", "reseau", "enjeu", "frise")]
CIBLES += ["/join#from-blue", "/fr/rejoindre#from-blue"] + [f"{m}#from-{o}" for m in ("/legal", "/fr/mentions") for o in ("home", "red", "blue", "join", "business", "book")]
if os.environ.get("BANC_PAGES"):  # consigne 1352 : banc rapide sur les seules pages modifiees (routes sans / initiale, separees par des virgules : Git Bash convertit les chemins)
    _g = {"/" + x.strip().split("/Git/")[-1].strip("/") for x in os.environ["BANC_PAGES"].split(",") if x.strip()}; CIBLES = [c for c in CIBLES if c.split("#")[0] in _g]
    lignes.append("INFO  banc rapide : " + str(len(CIBLES)) + " cibles sur les pages " + ",".join(sorted(_g)))
with sync_playwright() as pw:
    ARGS = ["--disable-background-networking", "--renderer-process-limit=1", "--disable-gpu", "--js-flags=--max-old-space-size=192"]
    nav = None
    for chemin in CIBLES:
        if nav: nav.close()
        nav = pw.chromium.launch(executable_path=r"C:\Program Files\Google\Chrome\Application\chrome.exe", args=ARGS)  # un navigateur par page : memoire du PC limitee (6 Go)
        for (w, h) in TAILLES:
            for mobile in ((True, False) if w < 500 else (False,)):
                ctx = nav.new_context(viewport={"width": w, "height": h}, is_mobile=mobile, has_touch=mobile, reduced_motion="no-preference")
                ctx.route("**/*", servir)
                pg = ctx.new_page(); viol = []
                pg.on("console", lambda m: viol.append(m.text) if "Content Security Policy" in m.text else None)
                pg.goto(H + chemin); pg.wait_for_load_state("load"); pg.wait_for_timeout(900 if "#" in chemin else 250)
                t = f"{chemin} {w}x{h}{' mobile' if mobile else ''}"
                m = pg.evaluate("""()=>({sh:document.documentElement.scrollHeight,ih:innerHeight,sw:document.documentElement.scrollWidth,iw:innerWidth,
                    sy:scrollY,scripts:document.scripts.length,pied:(()=>{const e=document.querySelector('footer');if(!e)return 0;const r=e.getBoundingClientRect();return Math.round(r.bottom)})()})""")
                ok(m["sh"] <= m["ih"] and m["sy"] == 0, f"{t} : sans defilement vertical (scrollHeight {m['sh']} <= {m['ih']})")
                ok(m["sw"] <= m["iw"], f"{t} : sans defilement horizontal (scrollWidth {m['sw']} <= {m['iw']})")
                ok(m["pied"] <= m["ih"], f"{t} : pied de page visible (bas {m['pied']} <= {m['ih']})")
                ok(m["scripts"] == 0, f"{t} : 0 script")
                bad = pg.evaluate(JS_TEXTE)
                ok(not bad, f"{t} : texte entier visible, police >= 11 px ({len(bad)} defaut)" + "".join("\n      " + b for b in bad[:8]))
                if "#" in chemin:
                    a = chemin.split("#")[1]
                    r = pg.evaluate(JS_ANCRE, a)
                    ok(not r, f"{t} : l'ancre #{a} amene sa cible a l'ecran {r}")
                elif chemin in ("/legal", "/fr/mentions"):
                    r = pg.evaluate(JS_DETAILS)
                    ok(not r, f"{t} : chaque section repliable, ouverte seule, tient a l'ecran ({len(r)} defaut)" + "".join("\n      " + b for b in r))
                ok(not viol, f"{t} : aucune violation CSP ({len(viol)})")
                if mobile or (w, h) != (375, 667) or "#" not in chemin:
                    nom = (chemin.strip("/").replace("/", "_").replace("#", "_") or "entree") + f"_{w}x{h}{'_mobile' if mobile else ''}.png"
                    pg.screenshot(path=os.path.join(CAP, nom), full_page=False)
                ctx.close()
        if chemin in ("/blue", "/fr/bleue"):
            pv = nav.new_page(viewport={"width": 1366, "height": 640}); pv.route("**/*", servir)
            pv.goto(H + chemin); pv.wait_for_timeout(600)
            e_ = pv.evaluate("()=>{const i=document.querySelector('img.essaim');if(!i)return null;const r=i.getBoundingClientRect();return {ok:i.complete&&i.naturalWidth>0,w:Math.round(r.width),h:Math.round(r.height)}}")
            ok(bool(e_) and e_["ok"] and e_["w"] >= 80 and abs(e_["w"] - e_["h"]) <= 2, f"{chemin} : E3 image de l'essaim chargee et affichee, carree ({e_})")
            pv.close()
        if "#" not in chemin:
            pg2 = nav.new_page(viewport={"width": 1366, "height": 640}, reduced_motion="reduce"); pg2.route("**/*", servir)
            pg2.goto(H + chemin); pg2.wait_for_timeout(250)
            n = pg2.evaluate("()=>document.getAnimations().filter(a=>a.playState==='running').length")
            ok(n == 0, f"{chemin} : reduced-motion -> {n} animation en cours")
            pg2.close()
    pg3 = nav.new_page(); pg3.route("**/*", servir)
    try:
        r3 = pg3.goto(H + "/nexiste-pas"); ok(r3 is not None and r3.status == 404, f"/nexiste-pas : 404 ({r3.status if r3 else None})")
    except Exception as ex:
        ok(False, f"/nexiste-pas : erreur de navigation ({str(ex)[:80]})")
    pg3.close()
    nav.close()
ok(not sorties, f"aucune requete hors du site ({len(sorties)})")
with open(OUT, "w", encoding="utf-8") as f:
    f.write("\n".join(lignes) + f"\n\nBILAN : {sum(1 for l in lignes if l.startswith('VERT'))} VERT, {rouge} ROUGE\n")
print(f"BILAN : {sum(1 for l in lignes if l.startswith('VERT'))} VERT, {rouge} ROUGE")
sys.exit(1 if rouge else 0)
