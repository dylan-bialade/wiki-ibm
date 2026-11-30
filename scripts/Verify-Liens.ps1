# Verify-Liens.ps1 - Verifie le registre des liens stables (liens.json), utilise par les outils exterieurs au wiki.
# Usage : Verify-Liens.ps1              -> controle ; code de sortie 1 si une page ou une ancre est introuvable
#         Verify-Liens.ps1 -Corriger    -> met a jour le chemin d'une page deplacee (meme nom de fichier, un seul candidat)
# Une page renommee n'est pas devinee : corriger "page" a la main, sans changer l'identifiant. ASCII uniquement.
param([string]$Root, [switch]$Corriger)
if (-not $Root) { $Root = Split-Path -Parent $PSScriptRoot }
$utf8 = New-Object Text.UTF8Encoding($false)
$file = Join-Path $Root 'liens.json'
$raw = [IO.File]::ReadAllText($file, $utf8)
try { $registry = $raw | ConvertFrom-Json } catch { Write-Output "ERREUR : liens.json n'est pas un JSON valide ($($_.Exception.Message))"; exit 1 }

# Meme calcul d'ancre que scripts/Add-Toc.ps1
function Get-Anchors([string]$path) {
  $anchors = @{}; $seen = @{}; $fence = $false
  foreach ($line in [IO.File]::ReadAllLines($path, $utf8)) {
    if ($line -match '^\s*(```|~~~)') { $fence = -not $fence; continue }
    if ($fence) { continue }
    $m = [regex]::Match($line, '^(#{1,6})\s+(.+?)\s*#*\s*$')
    if (-not $m.Success) { continue }
    $slug = [regex]::Replace($m.Groups[2].Value, '\[([^\]]*)\]\([^)]*\)', '$1') -replace '[`*]', ''
    $slug = [regex]::Replace($slug.ToLowerInvariant().Trim(), '[^\p{L}\p{Nd}\s\-_]', '') -replace '\s', '-'
    if ($seen.ContainsKey($slug)) { $seen[$slug]++; $slug = $slug + '-' + $seen[$slug] } else { $seen[$slug] = 0 }
    $anchors[$slug] = $true
  }
  return $anchors
}

$errors = 0; $fixed = 0; $total = 0
$docs = @(Get-ChildItem (Join-Path $Root 'docs') -Recurse -File -Filter '*.md')
foreach ($entry in $registry.liens.PSObject.Properties) {
  $total++
  $id = $entry.Name; $page = [string]$entry.Value.page; $anchor = [string]$entry.Value.ancre
  if (-not $page -or -not (Test-Path -LiteralPath (Join-Path $Root $page) -PathType Leaf)) {
    $name = ($page -split '/')[-1]
    $found = @($docs | Where-Object { $_.Name -ceq $name })
    if ($found.Count -eq 1) {
      $new = $found[0].FullName.Substring((Resolve-Path $Root).Path.TrimEnd('\', '/').Length + 1).Replace('\', '/')
      if ($Corriger) {
        $raw = $raw.Replace('"' + $page + '"', '"' + $new + '"'); $page = $new; $fixed++
        Write-Output "CORRIGE : $id -> $new"
      } else { Write-Output "ERREUR : $id : '$page' introuvable, deplace vers '$new' ? (relancer avec -Corriger)"; $errors++; continue }
    } else { Write-Output "ERREUR : $id : '$page' introuvable ($($found.Count) fichier(s) nomme(s) '$name') : corriger liens.json a la main"; $errors++; continue }
  }
  if ($anchor -and -not (Get-Anchors (Join-Path $Root $page)).ContainsKey($anchor)) {
    Write-Output "ERREUR : $id : ancre '#$anchor' absente de $page"; $errors++
  }
}
if ($fixed) { [IO.File]::WriteAllText($file, $raw, $utf8) }
Write-Output "Liens stables : $total | corriges : $fixed | erreurs : $errors"
if ($errors) { exit 1 }
exit 0
