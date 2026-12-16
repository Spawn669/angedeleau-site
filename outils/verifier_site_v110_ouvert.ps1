# verifier_site_v110_ouvert.ps1 -- verificateur statique du site angedeleau.com, version 1.1.0 (16/12/2026, site en 4 pages), derive de verifier_site_v101f_ouvert.ps1 :
# + pages /sphere et /fr/sphere, feuilles c4.css et essaim.css, case pause (checkbox, CSS seul) sur l accueil (memes regles que site.css) ; liens deja permis en v1.0.1f ajoutes aux pages en 4 pages ; CSP INCHANGEE.
# En-tete v1.0.1f :
# verifier_site_v101f_ouvert.ps1 -- verificateur statique du site angedeleau.com, version 1.0.1f (16/12/2026), derive de verifier_site_v101e_ouvert.ps1 :
# + pages /agents et /missions (FR, EN), /agents.txt, /.well-known/security.txt, /version.txt ; sous-dossier .well-known ; liens de mission
# (modele mission.md du depot) permis sur les seules pages missions ; depot permis sur les pages agents. CSP INCHANGEE.
# En-tete v1.0.1e : verifier_site_v101e_ouvert.ps1 -- version 1.0.1e (16/12/2026), derive de verifier_site_v101d_ouvert.ps1 (v1.0.1d) :
# + 2 images SVG de l'essaim des arrivants (FR, EN), faites par script ; CSP INCHANGEE ; attribut poster controle s'il apparait.
# En-tete d'origine : verifier_site_v101d_ouvert.ps1 -- version 1.0.1 (15/12/2026). Derive du verificateur du site precedent (ecran 3).
# Verifie le dossier site/ du depot angedeleau-site. Usage public : depuis la racine du depot, apres git clone.
#   powershell -NoProfile -ExecutionPolicy Bypass -File outils\verifier_site_v101f_ouvert.ps1   (depuis la racine du depot angedeleau-site)
# Aucun argument. Lecture seule : n'ecrit rien, n'envoie rien, ne lit aucun secret. PS 5.1, sans dependance.
# VERT seulement si : l'empreinte du manifeste MANIFESTE_SITE_V110_OUVERT.sha256 est celle calculee d'avance ; 31 lignes dans l'ordre, LF, ASCII ;
# table d'empreintes remplie et egale au manifeste ; le dossier contient exactement ces 31 fichiers (rien de cache, systeme, lien ou en
# trop ; sous-dossiers : fr et .well-known) ; chaque empreinte est egale ; _headers sans BOM ni CR, un seul bloc /*, CSP identique a site_ecran3 ;
# 0 script, 0 attribut style ni on*, 0 data URI, 0 formulaire ; liens internes (page + ancre) valides ; liens externes limites a la liste
# permise et a leurs pages ; liens vers angedeleau.com seulement ceux permis (Livre, Mentions) ; aucun lien d'achat dans la partie chasse ; aucun mot interdit ;
# aucun tutoiement en FR ; arret des animations en reduced-motion ; site.css ne cache (display:none) que les elements permis par le banc.
# Le rendu "un ecran sans defilement, texte entier visible" est verifie par le banc dynamique banc du PC (9 tailles, debordement interne et chevauchements), hors de ce script.
if ($args.Count -gt 0) { Write-Output 'ROUGE : aucun argument permis'; exit 2 }
$envoi = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\site'))
$manif = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\MANIFESTE_SITE_V110_OUVERT.sha256'))
$attenduManif = '8bfce50c32936f3195149893f3998bb0c961dec93346c2d7eff2173cc078c328'
$marqueur = '<SHA256_A_REMPLIR>'
# Table d'empreintes (Get-FileHash, 15/12/2026, apres le banc des 9 tailles a 0 ROUGE). L'ordre est celui du manifeste.
$table = [ordered]@{
  'index.html'              = '98355ba96b700da6bcb83da5157bffaf9483fdf5550aa7e2e92f998ef19b9de5'
  'home.html'               = 'bf47b0b54bef523994524fe3308ca7281038afd0aa87a588967eb3e205c6de55'
  'red.html'                = 'cf549d853fd09a145977d400e240821a13030b2cd4846d137a46faea973f0204'
  'blue.html'               = '3f047e254dd39bc4e8d772678ea9675e9b22bdafe84563139ee27e9ad3d1ea06'
  'join.html'               = '135ec27299c1498b5071bcf4b224331397c4e0a7c5c13709c9d9f76719a9938f'
  'business.html'           = '612221169b7c4c15c256df3c22a1a9bba6d3d5c193e70c8e3f53a3e990a55515'
  'book.html'               = '4791b442936ec3bf0e0f8c59c25708918c33791040a896661401e53befc2c760'
  'legal.html'              = 'd31a1c74a83b77ed9c4f908c3852fdfc9fe9088159d12e448c2916098cfdd77e'
  '404.html'                = 'f02f1f98ce01b189af5070c00b76723b1bb455f41e27ec34580763099db3cede'
  'fr.html'                 = 'd25d043f218488bfb475c73b81b35e7d4feeab46eaa085666c6485f102f5c84d'
  'fr/accueil.html'         = '3ca42fe2656ba2c7378d0e3b6b6ce749d84f5917318e676e4c5dc1944bc3f0f0'
  'fr/rouge.html'           = '71217feb8a7dbdcbcbdccbf654897f71b92b6b835b3a4ba7e6b4fe6895665b47'
  'fr/bleue.html'           = '71655d575f4ef7935206ae33e0bfb2d792b4420eca8d3ee891314cca9ab60270'
  'fr/rejoindre.html'       = 'fae347d0731534ccbb4d67379a11f0e896ad894af99b195f53f87fccd81b352a'
  'fr/entreprise.html'      = '09e054fd2079c535239066b618b3626d709371027aca469c8361439e75c4e9ba'
  'fr/livre.html'           = '8080eaf497f9213a86eb2e14a733920f958a46cd96c11c718290002a646042b4'
  'fr/mentions.html'        = 'b08d3c2b8503a9426193753136abe0bda423ce16a7a1ec8940cea570b14d5b13'
  'site.css'                = '91aef17453a91611f317fe2f0d8f626aacad8faec0cedf898d5404f234d626a2'
  '_headers'                = '79da465a13eeec438bf8bdc9412252b1b90bfc5a08fa60939c9e5f810a75edb3'
  'favicon.svg'             = '99e2f0b139cea1f758c540fadde6abe40ec06fdb022b1e69e76a92dc45b6dd89'
  'ange-640.webp'           = '04a35cdc96fffd0cfe61c16f6b0dbd655929fced5ab904af245ee32ec7a633db'
  'ange-1200.webp'          = 'f6a6a1049b3b055b5e23571cf546cf74abad4d336d4e55c382e0a82db94b16ca'
  'essaim-fr.svg'           = '9fd2c63722c0c091787e7fc138cc79a692f0a9463cf4822f9008244a6721d6a0'
  'essaim-en.svg'           = '9a0d96fc9e7d006d789f8c02b99ec0c3d828e64db9f1fc76711f55ad7965f58a'
  'agents.html'             = 'd93d2987d8d2e9f6006a03c9ecc6fd9febed2c3008cf1fd668316d9c23d2ccaf'
  'fr/agents.html'          = '2b4f2141ffe44e1f7540a466c94b08cb9305669de79388efcedd0f8d0c96889d'
  'missions.html'           = '92e63b1a8e9d4a392d2a6b6076584f19cb245a82050bbf01b30e1dba7acee2b3'
  'fr/missions.html'        = 'c82fe54a53d51e802917c0b247dcca8738984552ed57559387a6ec35e69dba65'
  'agents.txt'              = 'e4e7aeb09926c2459b7a5d758111a08342d2c7b1581e1c56e6f5310804c31db2'
  '.well-known/security.txt' = 'b74d39901b394bf6e7e64ebed47d1cec7e6c2c41f166e9dea44a4695d31a8252'
  'c4.css'                  = '8f60b1abf280b814285080bc6f94070c0a107c55788230dd2140253db693f696'
  'essaim.css'              = 'ee888bdb89d5376224714c1513f07926eb6d485726bd5ee6cbdb050eda739120'
  'sphere.html'             = 'd776c963f7008b6f913444db22a72ac8680e9837a7fe9e734c3d560d2d933055'
  'fr/sphere.html'          = '95c41c76f57f42b391f843c4a2508563a84090479d723780c812a58bbaea4be3'
  'version.txt'             = 'b68bfbe2006b0ada19efdaadf67b6e71c75d0bfafec950674f37df12ae9c0875'
}
$sousDossiers = @('fr', '.well-known')
$cspLigne = "  Content-Security-Policy: default-src 'none'; style-src 'self'; img-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'"
# Chemin public -> fichier (Cloudflare Pages, URL sans .html)
$routes = @{
  '/' = 'index.html'; '/home' = 'home.html'; '/red' = 'red.html'; '/blue' = 'blue.html'; '/join' = 'join.html'; '/business' = 'business.html';
  '/book' = 'book.html'; '/legal' = 'legal.html'; '/fr' = 'fr.html'; '/fr/accueil' = 'fr/accueil.html'; '/fr/rouge' = 'fr/rouge.html';
  '/fr/bleue' = 'fr/bleue.html'; '/fr/rejoindre' = 'fr/rejoindre.html'; '/fr/entreprise' = 'fr/entreprise.html'; '/fr/livre' = 'fr/livre.html';
  '/fr/mentions' = 'fr/mentions.html'; '/site.css' = 'site.css'; '/favicon.svg' = 'favicon.svg'; '/ange-640.webp' = 'ange-640.webp'; '/ange-1200.webp' = 'ange-1200.webp';
  '/essaim-fr.svg' = 'essaim-fr.svg'; '/essaim-en.svg' = 'essaim-en.svg';
  '/agents' = 'agents.html'; '/fr/agents' = 'fr/agents.html'; '/missions' = 'missions.html'; '/fr/missions' = 'fr/missions.html';
  '/sphere' = 'sphere.html'; '/fr/sphere' = 'fr/sphere.html'; '/c4.css' = 'c4.css'; '/essaim.css' = 'essaim.css';
  '/agents.txt' = 'agents.txt'; '/.well-known/security.txt' = '.well-known/security.txt'; '/version.txt' = 'version.txt'
}
# Liens externes permis et pages ou ils sont permis (LABO_SITE_V1.md par.4)
$externesPermis = @{
  'https://www.amazon.fr/dp/B0HLZ5TZRR' = @('book.html', 'fr/livre.html')
  'https://github.com/Spawn669/angedeleau-site' = @('agents.html', 'fr/agents.html', 'fr/rejoindre.html', 'fr/rouge.html', 'join.html', 'red.html')
  'https://www.youtube.com/shorts/DvAZLztVByc' = @('fr/bleue.html', 'fr/sphere.html')
  'https://www.youtube.com/shorts/SxggLsx8CCw' = @('blue.html', 'sphere.html')
  'https://github.com/Spawn669/angedeleau-site/security/advisories/new' = @('agents.html', 'fr/agents.html', 'fr/missions.html', 'fr/rejoindre.html', 'join.html', 'missions.html')
  # v1.0.1f : un ticket par mission (modele mission.md), sur sa seule page missions ; &amp; tel qu'il est ecrit dans le HTML
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%201%20%3A%20Check%20a%20claim' = @('join.html', 'missions.html')
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%202%20%3A%20Review%20a%20translation' = @('missions.html')
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%203%20%3A%20Test%20on%20your%20phone' = @('missions.html')
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%204%20%3A%20Check%20the%20security%20headers' = @('missions.html')
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%205%20%3A%20Improve%20accessibility' = @('missions.html')
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%201%20%3A%20V%C3%A9rifier%20une%20affirmation' = @('fr/missions.html', 'fr/rejoindre.html')
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%202%20%3A%20Relire%20une%20traduction' = @('fr/missions.html')
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%203%20%3A%20Tester%20sur%20votre%20t%C3%A9l%C3%A9phone' = @('fr/missions.html')
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%204%20%3A%20V%C3%A9rifier%20les%20en-t%C3%AAtes%20de%20s%C3%A9curit%C3%A9' = @('fr/missions.html')
  'https://github.com/Spawn669/angedeleau-site/issues/new?template=mission.md&amp;title=Mission%205%20%3A%20Am%C3%A9liorer%20l%E2%80%99accessibilit%C3%A9' = @('fr/missions.html')
}
$pagesChasse = @('sphere.html', 'fr/sphere.html', 'home.html', 'red.html', 'blue.html', 'join.html', 'fr/accueil.html', 'fr/rouge.html', 'fr/bleue.html', 'fr/rejoindre.html')
# Seuls selecteurs que site.css peut cacher (exceptions declarees du banc : nav repliee, marque, doublon heros, retour intelligent, decor, barres)
$cachesPermis = @('.r-alt', '.omb', '.marque.cache-m', '.nav a.nm', '.htitre', '.hero .braise', '.glisse::-webkit-scrollbar', '.corps:has(>.grille-2)::-webkit-scrollbar',
  '#from-blue:target~.page .r-defaut,#from-home:target~.page .r-defaut,#from-red:target~.page .r-defaut,#from-join:target~.page .r-defaut,#from-business:target~.page .r-defaut,#from-book:target~.page .r-defaut')
$cachesPermisC4 = @('.c4-q>summary::-webkit-details-marker', 'summary::-webkit-details-marker', '.c4-marque small', '.c4-puls')
$cachesPermisEs = @('.ej-hf', '.ej-fil', '.ej-sous', '.ej-lg,.ej-sous', '.ej-ev .v', '.ej-pl,.ej-bar')
$defauts = New-Object System.Collections.ArrayList

if (-not (Test-Path -LiteralPath $manif -PathType Leaf)) { Write-Output 'ROUGE : MANIFESTE_SITE_V110_OUVERT.sha256 absent'; exit 1 }
if (-not (Test-Path -LiteralPath $envoi -PathType Container)) { Write-Output 'ROUGE : dossier site absent'; exit 1 }
if ($attenduManif -ceq $marqueur) { [void]$defauts.Add('empreinte attendue du manifeste non remplie') }
foreach ($k in $table.Keys) { if ($table[$k] -ceq $marqueur) { [void]$defauts.Add('table d empreintes non remplie : ' + $k) } }

# Manifeste : empreinte, format, ordre, accord avec la table
$hm = (Get-FileHash -LiteralPath $manif -Algorithm SHA256).Hash.ToLowerInvariant()
Write-Output ('SHA-256 de la liste canonique des 35 fichiers (MANIFESTE_SITE_V110_OUVERT.sha256) : ' + $hm)
$mtxt = Join-Path (Split-Path $manif) 'MANIFESTE_SITE_V110_OUVERT_AUDIT.txt'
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

# c4.css (feuille des pages essaim, cle et sphere ; v1.1.0)
$cssP = Join-Path $envoi 'c4.css'
if (Test-Path -LiteralPath $cssP -PathType Leaf) {
  $css = [IO.File]::ReadAllText($cssP, [Text.Encoding]::UTF8)
  if (-not $css.Contains('@media (prefers-reduced-motion:reduce){*,*::before,*::after{animation:none!important;transition:none!important}')) { [void]$defauts.Add('c4.css : arret des animations en reduced-motion absent') }
  if ($css -match '(?i)@import|url\(\s*["'']?(https?:|//|data:)') { [void]$defauts.Add('c4.css : ressource externe, @import ou data URI') }
  $sansCom = [regex]::Replace($css, '/\*.*?\*/', '', 'Singleline')
  foreach ($m in [regex]::Matches($sansCom, '([^{};]+)\{display:none\}')) {
    $sel = $m.Groups[1].Value.Trim()
    if ($cachesPermisC4 -notcontains $sel) { [void]$defauts.Add('c4.css : element cache non permis par le banc : ' + $sel) }
  }
  if ([regex]::Matches($sansCom, 'display:none').Count -ne [regex]::Matches($sansCom, '\{display:none\}').Count) { [void]$defauts.Add('c4.css : display:none dans une regle composee (a lire a la main)') }
  if ($sansCom -match '(?i)visibility:hidden|font-size:\s*([0-9]|10)(\.\d+)?px') { [void]$defauts.Add('c4.css : visibility:hidden ou police fixe sous 11 px (' + $Matches[0] + ')') }
}

# essaim.css (page d accueil en CSS seul, v1.1.0)
$cssP = Join-Path $envoi 'essaim.css'
if (Test-Path -LiteralPath $cssP -PathType Leaf) {
  $css = [IO.File]::ReadAllText($cssP, [Text.Encoding]::UTF8)
  if (-not $css.Contains('@media (prefers-reduced-motion:reduce){.ej{animation:none}')) { [void]$defauts.Add('essaim.css : arret du rejeu en reduced-motion absent (l arret general vient de c4.css)') }
  if ($css -match '(?i)@import|url\(\s*["'']?(https?:|//|data:)') { [void]$defauts.Add('essaim.css : ressource externe, @import ou data URI') }
  $sansCom = [regex]::Replace($css, '/\*.*?\*/', '', 'Singleline')
  foreach ($m in [regex]::Matches($sansCom, '([^{};]+)\{display:none\}')) {
    $sel = $m.Groups[1].Value.Trim()
    if ($cachesPermisEs -notcontains $sel) { [void]$defauts.Add('essaim.css : element cache non permis par le banc : ' + $sel) }
  }
  if ([regex]::Matches($sansCom, 'display:none').Count -ne [regex]::Matches($sansCom, '\{display:none\}').Count) { [void]$defauts.Add('essaim.css : display:none dans une regle composee (a lire a la main)') }
  if ($sansCom -match '(?i)visibility:hidden|font-size:\s*([0-9]|10)(\.\d+)?px') { [void]$defauts.Add('essaim.css : visibility:hidden ou police fixe sous 11 px (' + $Matches[0] + ')') }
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
  $sansCase = $tx.Replace('<input class="ej-pz" id="pz" type="checkbox"', '')
  if (($rel -eq 'index.html' -or $rel -eq 'fr.html') -and ([regex]::Matches($tx, '<input').Count -ne 1)) { [void]$defauts.Add($rel + ' : la case pause doit etre la seule entree') }
  if ($sansCase -match '(?i)<script|<form|<input|<button|<textarea|<iframe|<object|<embed') { [void]$defauts.Add($rel + ' : script, formulaire ou objet') }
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
  Write-Output 'VERT : 35 fichiers, rien d autre, manifeste et empreintes conformes, CSP de site_ecran3, 0 script, liens valides. Rendu : banc du PC (9 tailles, debordement interne et chevauchements).'
  exit 0
}
foreach ($d in $defauts) { Write-Output ('  - ' + $d) }
Write-Output ('ROUGE : ' + $defauts.Count + ' defaut(s). Ne rien envoyer.')
exit 1
