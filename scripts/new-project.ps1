param(
    [Parameter(Mandatory = $true)]
    [string]$Name
)

$ErrorActionPreference = "Stop"

if ($Name -notmatch '^[a-z0-9]+(-[a-z0-9]+)*$') {
    Write-Error "Ten du an phai la ASCII kebab-case khong dau (vi du: shop-online)."
}

$root = Split-Path -Parent $PSScriptRoot
$templateDir = Join-Path $root "02-projects\_template"
$targetDir = Join-Path $root "02-projects\$Name"

if (Test-Path $targetDir) {
    Write-Error "Thu muc du an '$targetDir' da ton tai."
}

Copy-Item -Path $templateDir -Destination $targetDir -Recurse
$today = Get-Date -Format "yyyy-MM-dd"

Get-ChildItem -Path $targetDir -Filter "*.md" | ForEach-Object {
    $content = Get-Content $_.FullName -Raw -Encoding UTF8
    $content = $content -replace '<TÊN DỰ ÁN>', $Name
    $content = $content -replace 'YYYY-MM-DD', $today
    Set-Content -Path $_.FullName -Value $content -Encoding UTF8 -NoNewline
}

Write-Host "Da tao du an moi tai: $targetDir" -ForegroundColor Green
Write-Host "Nho them 1 dong vao 02-projects/README.md va cap nhat overview.md!" -ForegroundColor Yellow
