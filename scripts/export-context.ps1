param(
    [string]$Project = ""
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

$files = @(
    "AGENTS.md",
    "00-core/profile.md",
    "00-core/working-rules.md",
    "00-core/preferences.md",
    "00-core/tech-stack.md",
    "01-tools/tools.md",
    "01-tools/reusable-templates.md",
    "02-projects/README.md",
    "protocols/update-protocol.md"
)

if ($Project -ne "") {
    $projDir = Join-Path $root "02-projects\$Project"
    if (Test-Path $projDir) {
        $files += @(
            "02-projects/$Project/overview.md",
            "02-projects/$Project/status.md",
            "02-projects/$Project/decisions.md"
        )
    } else {
        Write-Warning "Khong tim thay du an '$Project' trong 02-projects/."
    }
}

$sb = [System.Text.StringBuilder]::new()
[void]$sb.AppendLine("# NGU CANH NAO THU 2 CUA LE NHAT QUYNH (BAN DONG GOI CHO WEB AI)")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("> Huong dan: Hay doc toan bo noi dung duoi day, xac nhan ngan gon bang tieng Viet (3-5 gach dau dong) va tuan thu moi quy tac trong AGENTS.md.")
[void]$sb.AppendLine("")

foreach ($rel in $files) {
    $full = Join-Path $root $rel
    if (Test-Path $full) {
        [void]$sb.AppendLine("--- FILE: $rel ---")
        [void]$sb.AppendLine((Get-Content $full -Raw -Encoding UTF8))
        [void]$sb.AppendLine("")
    }
}

$bundle = $sb.ToString()
$bundle | Set-Clipboard
Write-Host "[OK] Da copy toan bo ngu canh Nao Thu 2 vao Clipboard ($([Math]::Round($bundle.Length / 1024, 1)) KB)!" -ForegroundColor Green
Write-Host "Ban chi can mo ChatGPT / Gemini / Claude web va nhan Ctrl+V de dan." -ForegroundColor Cyan
if ($Project -ne "") {
    Write-Host "Da kem theo chi tiet du an: $Project" -ForegroundColor Yellow
}
