$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

Write-Host "=== KIEM TRA NAO THU 2 ===" -ForegroundColor Cyan

# 1. Quet tu khoa nhay cam co dau hieu chua gia tri that (khong quet ten bien don thuan)
$secretPatterns = @(
    'ghp_[A-Za-z0-9]{20,}',
    'github_pat_[A-Za-z0-9_]{20,}',
    'AIza[0-9A-Za-z\-_]{30,}',
    'sk-[A-Za-z0-9]{20,}',
    '-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----'
)

$mdFiles = Get-ChildItem -Path $root -Recurse -File -Include *.md,*.ps1,*.json,*.yml,*.yaml |
    Where-Object { $_.FullName -notmatch '\\\.git\\' -and $_.Name -ne 'check-brain.ps1' }

$secretHits = 0
foreach ($file in $mdFiles) {
    $text = Get-Content $file.FullName -Raw -Encoding UTF8
    foreach ($pat in $secretPatterns) {
        if ($text -match $pat) {
            Write-Host "[CANH BAO SECRET] $($file.FullName) khop pattern: $pat" -ForegroundColor Red
            $secretHits++
        }
    }
}
if ($secretHits -eq 0) {
    Write-Host "[OK] Khong phat hien token/key that." -ForegroundColor Green
}

# 2. Kiem tra cac file .env vo tinh nam trong repo
$envFiles = Get-ChildItem -Path $root -Recurse -Force -File -Filter ".env*" |
    Where-Object { $_.Name -ne ".env.example" }
if ($envFiles.Count -gt 0) {
    Write-Host "[CANH BAO] Co file .env trong repo:" -ForegroundColor Red
    $envFiles | ForEach-Object { Write-Host "  - $($_.FullName)" -ForegroundColor Red }
} else {
    Write-Host "[OK] Khong co file .env nhay cam." -ForegroundColor Green
}

# 3. Dem TODO con lai trong 00-core, 01-tools, 03-agents
$todoCount = 0
foreach ($dir in @("00-core", "01-tools", "03-agents")) {
    $dirPath = Join-Path $root $dir
    if (Test-Path $dirPath) {
        $matches = Select-String -Path (Join-Path $dirPath "*.md") -Pattern "\bTODO\b" -AllMatches
        $todoCount += $matches.Count
    }
}
Write-Host "[INFO] So muc TODO con trong 00-core / 01-tools / 03-agents: $todoCount" -ForegroundColor Yellow

# 4. Liet ke de xuat cho duyet trong 05-inbox
$inboxDir = Join-Path $root "05-inbox"
$pending = Get-ChildItem -Path $inboxDir -File -Filter "*.md" |
    Where-Object { $_.Name -notin @("README.md", "_template.md") }
Write-Host "[INFO] De xuat dang cho duyet trong 05-inbox/: $($pending.Count)" -ForegroundColor Yellow
$pending | ForEach-Object { Write-Host "  - $($_.Name)" }
