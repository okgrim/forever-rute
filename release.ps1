# Lager en ny utgivelse: .\release.ps1 0.2.0
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d+\.\d+\.\d+$')]
    [string]$Version
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$toc = Join-Path $root 'ForeverRute\ForeverRute.toc'
$addons = 'C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\ForeverRute'

# Sett versjonen i TOC-filen. Skriv uten BOM, ellers leser ikke spillet første linje.
$text = [IO.File]::ReadAllText($toc)
$text = $text -replace '(?m)^## Version:.*$', "## Version: $Version"
[IO.File]::WriteAllText($toc, $text, (New-Object Text.UTF8Encoding($false)))

# Oppdater din egen installasjon.
if (Test-Path (Split-Path $addons)) {
    New-Item -ItemType Directory -Force $addons | Out-Null
    Copy-Item (Join-Path $root 'ForeverRute\*') $addons -Force
}

git -C $root add -A
git -C $root commit -m "Versjon $Version"
if ($LASTEXITCODE -ne 0) { throw 'commit feilet' }
git -C $root tag "v$Version"
if ($LASTEXITCODE -ne 0) { throw 'taggen finnes fra før' }
git -C $root push origin main --tags
if ($LASTEXITCODE -ne 0) { throw 'push feilet' }

Write-Host "Versjon $Version er sendt. GitHub lager utgivelsen i løpet av et minutt."
