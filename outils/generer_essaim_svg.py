# generer_essaim_svg.py (consigne 0923, décision 111, 16/12/2026) — l'essaim GitHub (interactions comptabilisées) en image SVG, SANS IA, SANS script dans l'image.
# Lit etat_arrivants.json (vigie_arrivants.py) et écrit essaim-fr.svg et essaim-en.svg dans le dossier donné.
# Image CARRÉE, sans texte sauf le grand nombre (lisible sur téléphone) : la Citadelle au centre, un point par interaction GitHub
# comptabilisée : copie, ticket, proposition (comptes robots exclus par la vigie) et étoile ou suivi (compteurs agrégés de GitHub :
# l'exclusion des robots n'y est PAS vérifiable, consigne 1150). Les compteurs et la date sont en texte HTML dans la page
# (construire_site_v101e.py les lit dans le même état). Honnête : 0 reste 0.
# Image autonome : aucune balise script, aucun lien, aucune ressource externe, aucune police distante, aucun attribut on*.
# Animation : un léger battement de la Citadelle en CSS, coupé si prefers-reduced-motion.
# Usage : python -I -B generer_essaim_svg.py <dossier_sortie> [<etat_arrivants.json>]
import sys, os, json, math, datetime, re
SORTIE = sys.argv[1]
ETAT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "etat_arrivants.json")
e = json.load(open(ETAT, encoding="utf-8"))
vus = e.get("vus", {}); comp = e.get("compteurs", {})
dernier = e.get("dernier")  # "JJ/MM/AAAA HH:MM:SS" (heure de Paris), heure du dernier passage VERT de la vigie
assert dernier and re.match(r"^\d\d/\d\d/\d{4} \d\d:\d\d:\d\d$", dernier), "etat sans passage vert"
n = {t: sum(1 for v in vus.values() if v.get("type") == t) for t in ("copie", "ticket", "proposition")}
etoiles = int(comp.get("stargazers_count", 0)); suivis = int(comp.get("subscribers_count", 0))
COUL = {"copie": "#3fa7d6", "ticket": "#ef8a5f", "proposition": "#19c39a", "etoile": "#e8b64a", "suivi": "#9b8cff"}
points = [t for t in ("ticket", "proposition", "copie") for _ in range(n[t])] + ["etoile"] * etoiles + ["suivi"] * suivis
total = len(points)
T = {
 "fr": dict(titre="L’essaim GitHub", vide="Aucune interaction GitHub pour l’instant", un="interaction", plus="interactions",
            leg=[("ticket", "tickets"), ("proposition", "propositions"), ("copie", "copies"), ("etoile", "étoiles"), ("suivi", "suivis")],
            maj="Mis à jour le %s à %s (heure de Paris)", robots="Un point par interaction GitHub comptabilisée."),
 "en": dict(titre="The GitHub swarm", vide="No GitHub interactions yet", un="interaction", plus="interactions",
            leg=[("ticket", "issues"), ("proposition", "pull requests"), ("copie", "forks"), ("etoile", "stars"), ("suivi", "watchers")],
            maj="Updated %s at %s (Paris time)", robots="One dot per counted GitHub interaction."),
}
cnt = {"ticket": n["ticket"], "proposition": n["proposition"], "copie": n["copie"], "etoile": etoiles, "suivi": suivis}
W, H = 600, 600; cx, cy, R = 300, 300, 260
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def octo(r, rr):
    pts = []
    for j in range(8):
        a = -math.pi / 2 + j * math.pi / 4; q = r if j % 2 == 0 else r * rr
        pts.append("%.1f,%.1f" % (cx + q * math.cos(a), cy + q * math.sin(a)))
    return " ".join(pts)
os.makedirs(SORTIE, exist_ok=True)
d, h = dernier.split(" ")
for L, t in T.items():
    o = ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 %d %d" width="%d" height="%d" role="img" aria-label="%s">' % (W, H, W, H, esc(t["titre"])),
         '<style>.c{animation:b 4s ease-in-out infinite;transform-origin:%dpx %dpx}@keyframes b{50%%{transform:scale(1.04);opacity:.85}}'
         '@media (prefers-reduced-motion:reduce){.c{animation:none}}text{font-family:system-ui,-apple-system,Segoe UI,Roboto,sans-serif;fill:#e9eef7}</style>' % (cx, cy),
         '<defs><radialGradient id="f" cx="50%" cy="47%" r="60%"><stop offset="0" stop-color="#0f1a36"/><stop offset="1" stop-color="#060a15"/></radialGradient></defs>',
         '<rect width="%d" height="%d" fill="url(#f)"/>' % (W, H)]
    for r in (R, R * .62, R * .32):
        o.append('<circle cx="%d" cy="%d" r="%.1f" fill="none" stroke="#1c2742" stroke-width="1.5"/>' % (cx, cy, r))
    # emplacements : un par interaction, sur le cercle extérieur ; s'il n'y en a aucun, le cercle reste vide (0 reste 0)
    for i, k in enumerate(points):
        a = -math.pi / 2 + i / max(total, 1) * 2 * math.pi
        x, y = cx + R * math.cos(a), cy + R * math.sin(a)
        o.append('<line x1="%d" y1="%d" x2="%.1f" y2="%.1f" stroke="%s" stroke-opacity=".35" stroke-width="1.2"/>' % (cx, cy, x, y, COUL[k]))
        o.append('<circle cx="%.1f" cy="%.1f" r="7" fill="%s"/>' % (x, y, COUL[k]))
    o.append('<g class="c">' + "".join('<polygon points="%s" fill="none" stroke="#e8b64a" stroke-opacity="%.2f" stroke-width="2"/>' % (octo(R * .27 * (1 - k * .13), .92), .35 + .1 * k) for k in range(6)) + '</g>')
    o.append('<circle cx="%d" cy="%d" r="%.1f" fill="#0b1326"/>' % (cx, cy, R * .2))
    o.append('<text x="%d" y="%d" text-anchor="middle" font-size="96" font-weight="700">%d</text>' % (cx, cy + 34, total))
    o.append("</svg>")
    s = "\n".join(o) + "\n"
    assert not re.search(r"(?i)<script|\son\w+=|href|xlink|url\((?!#)|@import|https?:(?!//www\.w3\.org/2000/svg)", s), "image non autonome"
    open(os.path.join(SORTIE, "essaim-%s.svg" % L), "w", encoding="utf-8", newline="\n").write(s)
print("essaim SVG :", total, "interaction(s) ; mis à jour le", dernier)
