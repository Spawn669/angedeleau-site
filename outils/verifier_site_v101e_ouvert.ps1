# verifier_site_v101e_ouvert.ps1 -- verificateur statique du site angedeleau.com, version 1.0.1e (16/12/2026), derive de verifier_site_v101d_ouvert.ps1 (v1.0.1d) :
# + 2 images SVG de l'essaim des arrivants (FR, EN), faites par script ; CSP INCHANGEE ; attribut poster controle s'il apparait.
# En-tete d'origine : verifier_site_v101d_ouvert.ps1 -- version 1.0.1 (15/12/2026). Derive du verificateur du site precedent (ecran 3).
# Verifie le dossier site/ du depot angedeleau-site. Usage public : depuis la racine du depot, apres git clone.
#   powershell -NoProfile -ExecutionPolicy Bypass -File outils\verifier_site_v101e_ouvert.ps1   (depuis la racine du depot angedeleau-site)
# Aucun argument. Lecture seule : n'ecrit rien, n'envoie rien, ne lit aucun secret. PS 5.1, sans dependance.
# VERT seulement si : l'empreinte du manifeste MANIFESTE_SITE_V101E_OUVERT.sha256 est celle calculee d'avance ; 24 lignes dans l'ordre, LF, ASCII ;
# table d'empreintes remplie et egale au manifeste ; le dossier contient exactement ces 24 fichiers (rien de cache, systeme, lien ou en
# trop ; seul sous-dossier : fr) ; chaque empreinte est egale ; _headers sans BOM ni CR, un seul bloc /*, CSP identique a site_ecran3 ;
# 0 script, 0 attribut style ni on*, 0 data URI, 0 formulaire ; liens internes (page + ancre) valides ; liens externes limites a la liste
# permise et a leurs pages ; liens vers angedeleau.com seulement ceux permis (Livre, Mentions) ; aucun lien d'achat dans la partie chasse ; aucun mot interdit ;
# aucun tutoiement en FR ; arret des animations en reduced-motion ; site.css ne cache (display:none) que les elements permis par le banc.
# Le rendu "un ecran sans defilement, texte entier visible" est verifie par le banc dynamique banc_site_v101e.py (9 tailles), hors de ce script.
if ($args.Count -gt 0) { Write-Output 'ROUGE : aucun argument permis'; exit 2 }
$envoi = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\site'))
$manif = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\MANIFESTE_SITE_V101E_OUVERT.sha256'))
$attenduManif = '5b70156c6b02e22682ae70556e26434ce480bab7fc2f68c1729985fd83e1ef50'
$marqueur = '<SHA256_A_REMPLIR>'
# Table d'empreintes (Get-FileHash, 15/12/2026, apres le banc des 9 tailles a 0 ROUGE). L'ordre est celui du manifeste.
$table = [ordered]@{
  'index.html'          = '2ca44f232aebead61e7ee5b59a05b1100dcc74a256666419d1982ce6c9291650'
  'home.html'           = '360c1ac42c20173072430ccd49f7bc31d03b95562510587a1af657510406384d'
  'red.html'            = '54cf79c3835f6d0b4c9d7e707b6d05de8e1a7864f5cc1ffef0e0dcbfc7874c77'
  'blue.html'           = '2b79b4a381ed69711e3263ee1d19bb598c9c468c1f595c48e739e1aee32770c3'
  'join.html'           = '16d53adc6870ad8d7ce52a772523a0571e634faeeccb83353f50f96294e1332b'
  'business.html'       = 'ec157c54cfcc8da1c1f3f6291d8aeef4fd8a4c92b5db860619b8d4ef80c22dab'
  'book.html'           = '30b8b44cc9cab18e8dc16bf904f91a4518ca623a4b2e220906c99ead1f270b04'
  'legal.html'          = '7b46b4779cf91594ab49405abff6fabc209518b71e0716ef726d14549bd3c052'
  '404.html'            = '2133d923f2bfe41c1d56ec6217d82a546961906d6032e24b630c3f3eda3759c9'
  'fr.html'             = 'e455c0e27bd2f5302fd6d0904ccc7f84dbfb5f945dbc6a2f17bc52c6438b3018'
  'fr/accueil.html'     = '7790d332af778ffdfc03ba02eed3fe07445c9810df4f878cdc6341312057b817'
  'fr/rouge.html'       = 'ab27edfdfb2eb81492c0014c146856445cb7386fe85ff13b6e13653d10ae35cd'
  'fr/bleue.html'       = '5f283735c6c6961c488c121eb34cc2986fa596a26bc4d66bd23b33e20d5967fb'
  'fr/rejoindre.html'   = '3af5118f85fb274d74b6856e5c5e5000c62198ccae5bad957301a8aab1947ab4'
  'fr/entreprise.html'  = '73e6be8790e870112faa2fe473a2b9c5d903f0cfd0aeb6e1878034b0546f5621'
  'fr/livre.html'       = '2c8a5d5459e217753e1066f35a66a7b2b5796fb90af413cc0414bb216f4f8ec2'
  'fr/mentions.html'    = '40f561a217844135fb515dbae9132a3f8b9ab0d81e8fbb79c30d35b4f3b20a9c'
  'site.css'            = '71e7b764f3fa08458754851921972ed51372f78d89da4860e89f31444a678d07'
  '_headers'            = '79da465a13eeec438bf8bdc9412252b1b90bfc5a08fa60939c9e5f810a75edb3'
  'favicon.svg'         = '99e2f0b139cea1f758c540fadde6abe40ec06fdb022b1e69e76a92dc45b6dd89'
  'ange-640.webp'       = '04a35cdc96fffd0cfe61c16f6b0dbd655929fced5ab904af245ee32ec7a633db'
  'ange-1200.webp'      = 'f6a6a1049b3b055b5e23571cf546cf74abad4d336d4e55c382e0a82db94b16ca'
  'essaim-fr.svg'       = '9fd2c63722c0c091787e7fc138cc79a692f0a9463cf4822f9008244a6721d6a0'
  'essaim-en.svg'       = '9a0d96fc9e7d006d789f8c02b99ec0c3d828e64db9f1fc76711f55ad7965f58a'
}
$sousDossiers = @('fr')
$cspLigne = "  Content-Security-Policy: default-src 'none'; style-src 'self'; img-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'"
# Chemin public -> fichier (Cloudflare Pages, URL sans .html)
$routes = @{
  '/' = 'index.html'; '/home' = 'home.html'; '/red' = 'red.html'; '/blue' = 'blue.html'; '/join' = 'join.html'; '/business' = 'business.html';
  '/book' = 'book.html'; '/legal' = 'legal.html'; '/fr' = 'fr.html'; '/fr/accueil' = 'fr/accueil.html'; '/fr/rouge' = 'fr/rouge.html';
  '/fr/bleue' = 'fr/bleue.html'; '/fr/rejoindre' = 'fr/rejoindre.html'; '/fr/entreprise' = 'fr/entreprise.html'; '/fr/livre' = 'fr/livre.html';
  '/fr/mentions' = 'fr/mentions.html'; '/site.css' = 'site.css'; '/favicon.svg' = 'favicon.svg'; '/ange-640.webp' = 'ange-640.webp'; '/ange-1200.webp' = 'ange-1200.webp';
  '/essaim-fr.svg' = 'essaim-fr.svg'; '/essaim-en.svg' = 'essaim-en.svg'
}
# Liens externes permis et pages ou ils sont permis (LABO_SITE_V1.md par.4)
$externesPermis = @{
  'https://www.amazon.fr/dp/B0HLZ5TZRR' = @('book.html', 'fr/livre.html')
  'https://github.com/Spawn669/angedeleau-site' = @('join.html', 'fr/rejoindre.html', 'red.html', 'fr/rouge.html')
  'https://www.youtube.com/shorts/DvAZLztVByc' = @('fr/bleue.html')
  'https://www.youtube.com/shorts/SxggLsx8CCw' = @('blue.html')
}
$pagesChasse = @('home.html', 'red.html', 'blue.html', 'join.html', 'fr/accueil.html', 'fr/rouge.html', 'fr/bleue.html', 'fr/rejoindre.html')
# Seuls selecteurs que site.css peut cacher (exceptions declarees du banc : nav repliee, marque, doublon heros, retour intelligent, decor, barres)
$cachesPermis = @('.r-alt', '.omb', '.marque.cache-m', '.nav a.nm', '.htitre', '.hero .braise', '.glisse::-webkit-scrollbar', '.corps:has(>.grille-2)::-webkit-scrollbar',
  '#from-blue:target~.page .r-defaut,#from-home:target~.page .r-defaut,#from-red:target~.page .r-defaut,#from-join:target~.page .r-defaut,#from-business:target~.page .r-defaut,#from-book:target~.page .r-defaut')
$defauts = New-Object System.Collections.ArrayList

if (-not (Test-Path -LiteralPath $manif -PathType Leaf)) { Write-Output 'ROUGE : MANIFESTE_SITE_V101E_OUVERT.sha256 absent'; exit 1 }
if (-not (Test-Path -LiteralPath $envoi -PathType Container)) { Write-Output 'ROUGE : dossier site absent'; exit 1 }
if ($attenduManif -ceq $marqueur) { [void]$defauts.Add('empreinte attendue du manifeste non remplie') }
foreach ($k in $table.Keys) { if ($table[$k] -ceq $marqueur) { [void]$defauts.Add('table d empreintes non remplie : ' + $k) } }

# Manifeste : empreinte, format, ordre, accord avec la table
$hm = (Get-FileHash -LiteralPath $manif -Algorithm SHA256).Hash.ToLowerInvariant()
Write-Output ('SHA-256 de la liste canonique des 24 fichiers (MANIFESTE_SITE_V101E_OUVERT.sha256) : ' + $hm)
$mtxt = Join-Path (Split-Path $manif) 'MANIFESTE_SITE_V101E_OUVERT_AUDIT.txt'
if (Test-Path -LiteralPath $mtxt -PathType Leaf) { Write-Output ('SHA-256 du fichier MANIFESTE.txt complet (copie d audit) : ' + (Get-FileHash -LiteralPath $mtxt -Algorithm SHA256).Hash.ToLowerInvariant()) }
if ($hm -ne $attenduManif) { [void]$defauts.Add('le manifeste differe de celui calcule d avance') }
$octets = [IO.File]::ReadAllBytes($manif)
if ($octets -contains 13) { [void]$defauts.Add('manifeste : fins de ligne CR') }
if (@($octets | Where-Object { $_ -gt 127 }).Count -gt 0) { [void]$defauts.Add('manifeste : caracteres non ASCII') }
$brut = [Text.Encoding]::ASCII.GetString($octets)
if (-not $brut.EndsWith([string][char]10)) { [void]$defauts.Add('manifeste : derniere ligne sans LF') }
$ordre = @($table.Keys)
$utiles = @($brut.Split([char]10) | Where-Object { $_.Length -gt 0 })
if ($utiles.Count -ne $ordre.Count) { [void]$defauts.Add('manifeste : ' + $utiles.Count + ' lignes au lieu de ' + $ordre.Count) }
$attendus = @{}
for ($i = 0; $i -lt $utiles.Count; $i++) {
  if ($utiles[$i] -cmatch '^([0-9a-f]{64})  (\S+)$') {
    if (($i -lt $ordre.Count) -and ($Matches[2] -cne $ordre[$i])) { [void]$defauts.Add('manifeste : ligne ' + ($i + 1) + ' = ' + $Matches[2]) }
    $attendus[$Matches[2]] = $Matches[1]
    if ($table.Contains($Matches[2]) -and ($table[$Matches[2]] -cne $Matches[1])) { [void]$defauts.Add('manifeste et table differents : ' + $Matches[2]) }
  } else { [void]$defauts.Add('manifeste : ligne ' + ($i + 1) + ' mal formee') }
}

# Inventaire exact et empreintes
$vus = @{}
foreach ($it in (Get-ChildItem -LiteralPath $envoi -Recurse -Force)) {
  $rel = $it.FullName.Substring($envoi.Length + 1).Replace('\', '/')
  if ($it.Attributes -band [IO.FileAttributes]::ReparsePoint) { [void]$defauts.Add('lien interdit : ' + $rel); continue }
  if ($it.Attributes -band ([IO.FileAttributes]::Hidden -bor [IO.FileAttributes]::System)) { [void]$defauts.Add('fichier cache ou systeme : ' + $rel) }
  if ($it.PSIsContainer) { if ($sousDossiers -notcontains $rel) { [void]$defauts.Add('sous-dossier en trop : ' + $rel) }; continue }
  if (-not $table.Contains($rel)) { [void]$defauts.Add('fichier en trop : ' + $rel); continue }
  $vus[$rel] = $true
  $h = (Get-FileHash -LiteralPath $it.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($h -ne $table[$rel]) { [void]$defauts.Add('empreinte differente : ' + $rel) }
}
foreach ($n in $table.Keys) { if (-not $vus.ContainsKey($n)) { [void]$defauts.Add('fichier manquant : ' + $n) } }

# _headers
$hp = Join-Path $envoi '_headers'
if (Test-Path -LiteralPath $hp -PathType Leaf) {
  $o = [IO.File]::ReadAllBytes($hp)
  if ($o.Length -ge 3 -and $o[0] -eq 0xEF -and $o[1] -eq 0xBB -and $o[2] -eq 0xBF) { [void]$defauts.Add('_headers : BOM') }
  if ($o -contains 13) { [void]$defauts.Add('_headers : CR') }
  $lignes = [Text.Encoding]::ASCII.GetString($o).Split([char]10)
  $nbBlocs = @($lignes | Where-Object { $_ -ceq '/*' }).Count
  if ($nbBlocs -ne 1) { [void]$defauts.Add('_headers : ' + $nbBlocs + ' blocs /* au lieu de 1') }
  if (@($lignes | Where-Object { $_ -ceq $cspLigne }).Count -ne 1) { [void]$defauts.Add('_headers : CSP absente ou differente de site_ecran3') }
}

# site.css
$cssP = Join-Path $envoi 'site.css'
if (Test-Path -LiteralPath $cssP -PathType Leaf) {
  $css = [IO.File]::ReadAllText($cssP, [Text.Encoding]::UTF8)
  if (-not $css.Contains('@media (prefers-reduced-motion:reduce){*,*::before,*::after{animation:none!important;transition:none!important}')) { [void]$defauts.Add('site.css : arret des animations en reduced-motion absent') }
  if ($css -match '(?i)@import|url\(\s*["'']?(https?:|//|data:)') { [void]$defauts.Add('site.css : ressource externe, @import ou data URI') }
  $sansCom = [regex]::Replace($css, '/\*.*?\*/', '', 'Singleline')
  foreach ($m in [regex]::Matches($sansCom, '([^{};]+)\{display:none\}')) {
    $sel = $m.Groups[1].Value.Trim()
    if ($cachesPermis -notcontains $sel) { [void]$defauts.Add('site.css : element cache non permis par le banc : ' + $sel) }
  }
  if ([regex]::Matches($sansCom, 'display:none').Count -ne [regex]::Matches($sansCom, '\{display:none\}').Count) { [void]$defauts.Add('site.css : display:none dans une regle composee (a lire a la main)') }
  if ($sansCom -match '(?i)visibility:hidden|font-size:\s*([0-9]|10)(\.\d+)?px') { [void]$defauts.Add('site.css : visibility:hidden ou police fixe sous 11 px (' + $Matches[0] + ')') }
}

# Pages HTML : contenu, liens, mots
$e = [string][char]0xE9
$motsInterdits = '(?i)\btien(s|t|nent)\b|\btenir\b|\bhold\b|r' + $e + 'compens|reward|top\s*10|10 premiers|\bCave\b|\bGPL\b|20\s*%|payhip'
$tutoiement = '(?i)(^|[^\p{L}])(tu|toi|ton|ta|tes|t' + [char]0x2019 + '|t'')(?=[^\p{L}]|$)'
$ids = @{}
$textes = @{}
foreach ($rel in $table.Keys) {
  if (-not $rel.EndsWith('.html')) { continue }
  $p = Join-Path $envoi ($rel.Replace('/', '\'))
  if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { continue }
  $tx = [IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)
  $textes[$rel] = $tx
  $ids[$rel] = @{}
  foreach ($m in [regex]::Matches($tx, ' id="([^"]+)"')) { $ids[$rel][$m.Groups[1].Value] = $true }
}
foreach ($rel in $textes.Keys) {
  $tx = $textes[$rel]
  if ($tx -match '(?i)<script|<form|<input|<button|<textarea|<iframe|<object|<embed') { [void]$defauts.Add($rel + ' : script, formulaire ou objet') }
  if ($tx -match '(?i)\sstyle\s*=|\son[a-z]+\s*=|javascript:|data:') { [void]$defauts.Add($rel + ' : attribut style, on*, javascript: ou data URI') }
  if ($tx -notmatch '<html lang="(en|fr)">') { [void]$defauts.Add($rel + ' : lang absent') }
  foreach ($mm in [regex]::Matches($tx, '(?i)href="(https?://(www\.)?angedeleau\.com[^"]*)"')) {
    $u = $mm.Groups[1].Value
    if (-not ($externesPermis.ContainsKey($u) -and ($externesPermis[$u] -contains $rel))) { [void]$defauts.Add($rel + ' : lien vers angedeleau.com non permis : ' + $u) }
  }
  # texte visible seulement (sans balises) pour les mots
  $vis = [regex]::Replace($tx, '<[^>]+>', ' ')
  if ($vis -match $motsInterdits) { [void]$defauts.Add($rel + ' : mot interdit (' + $Matches[0] + ')') }
  if ($rel.StartsWith('fr') -and ($vis -match $tutoiement)) { [void]$defauts.Add($rel + ' : tutoiement (' + $Matches[0].Trim() + ')') }
  foreach ($m in [regex]::Matches($tx, '(href|src|poster)="([^"]*)"')) {
    $u = $m.Groups[2].Value
    if ($u -match '^[a-z]+:') {
      if (-not $externesPermis.ContainsKey($u)) { [void]$defauts.Add($rel + ' : lien externe non permis ' + $u) }
      elseif ($externesPermis[$u] -notcontains $rel) { [void]$defauts.Add($rel + ' : lien externe hors de sa page ' + $u) }
      continue
    }
    $chemin = $u; $ancre = ''
    $i = $u.IndexOf('#')
    if ($i -ge 0) { $chemin = $u.Substring(0, $i); $ancre = $u.Substring($i + 1) }
    if ($chemin -eq '') { $cible = $rel } elseif ($routes.ContainsKey($chemin)) { $cible = $routes[$chemin] } else { [void]$defauts.Add($rel + ' : lien interne casse ' + $u); continue }
    if ($ancre -ne '') {
      if (-not $ids.ContainsKey($cible)) { [void]$defauts.Add($rel + ' : ancre vers une page non HTML ' + $u); continue }
      if (-not $ids[$cible].ContainsKey($ancre)) { [void]$defauts.Add($rel + ' : ancre absente ' + $u) }
    }
  }
  foreach ($m in [regex]::Matches($tx, 'srcset="([^"]*)"')) {
    foreach ($part in $m.Groups[1].Value.Split(',')) { $s = $part.Trim().Split(' ')[0]; if (-not $routes.ContainsKey($s)) { [void]$defauts.Add($rel + ' : srcset casse ' + $s) } }
  }
}
foreach ($pc in $pagesChasse) { if ($textes.ContainsKey($pc) -and ($textes[$pc] -match '(?i)amazon\.|caisse\.angedeleau|payhip|boutique')) { [void]$defauts.Add($pc + ' : lien ou mot d achat dans la partie chasse') } }

if ($defauts.Count -eq 0) {
  Write-Output 'VERT : 24 fichiers, rien d autre, manifeste et empreintes conformes, CSP de site_ecran3, 0 script, liens valides. Rendu : banc_site_v101e.py (9 tailles).'
  exit 0
}
foreach ($d in $defauts) { Write-Output ('  - ' + $d) }
Write-Output ('ROUGE : ' + $defauts.Count + ' defaut(s). Ne rien envoyer.')
exit 1
