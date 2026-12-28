param(
    [string]$ClientModsSource = "E:\backup\PrismLauncher\instances\Manosaba25MOD\minecraft\mods",
    [string]$Version = ""
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$ModsDir = Join-Path $Root "mods"

if (-not (Test-Path $ModsDir)) {
    New-Item -ItemType Directory -Force -Path $ModsDir | Out-Null
}

# 自動從本機實例同步最新的 manosabaplus-client-*.jar
if (Test-Path $ClientModsSource) {
    $latest = Get-ChildItem -Path $ClientModsSource -Filter "manosabaplus-client-*.jar" -File |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($latest) {
        Get-ChildItem -Path $ModsDir -Filter "manosabaplus-client-*.jar" -File | Remove-Item -Force
        Copy-Item -Path $latest.FullName -Destination $ModsDir -Force
        Write-Host "[Packwiz] 已同步最新客戶端模組：$($latest.Name)" -ForegroundColor Cyan
        if ([string]::IsNullOrWhiteSpace($Version)) {
            if ($latest.Name -match "manosabaplus-client-(.+)\.jar$") {
                $Version = $Matches[1]
            }
        }
    } else {
        Write-Warning "在 $ClientModsSource 找不到 manosabaplus-client-*.jar，將保留現有 mods/ 內容。"
    }
}

if ([string]::IsNullOrWhiteSpace($Version)) {
    $existing = Get-ChildItem -Path $ModsDir -Filter "manosabaplus-client-*.jar" -File |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($existing -and $existing.Name -match "manosabaplus-client-(.+)\.jar$") {
        $Version = $Matches[1]
    } else {
        $Version = "0.1.0"
    }
}

# 產生 index.toml（掃描 mods/ 與 config/ 內需要透過 Packwiz 同步的檔案）
$entries = @()
foreach ($sub in @("mods", "config")) {
    $dir = Join-Path $Root $sub
    if (-not (Test-Path $dir)) { continue }
    Get-ChildItem -Path $dir -Recurse -File | Sort-Object FullName | ForEach-Object {
        $rel = $_.FullName.Substring($Root.Length + 1).Replace("\", "/")
        $hash = (Get-FileHash -Path $_.FullName -Algorithm SHA256).Hash.ToLower()
        $entries += "[[files]]`nfile = `"$rel`"`nhash = `"$hash`"`n"
    }
}

$indexContent = "hash-format = `"sha256`"`n`n" + ($entries -join "`n")
$indexPath = Join-Path $Root "index.toml"
[System.IO.File]::WriteAllText($indexPath, $indexContent, [System.Text.UTF8Encoding]::new($false))
$indexHash = (Get-FileHash -Path $indexPath -Algorithm SHA256).Hash.ToLower()

$packContent = @"
name = "Manosaba25MOD"
author = "komiha0802"
version = "$Version"
pack-format = "packwiz:1.1.0"

[index]
file = "index.toml"
hash-format = "sha256"
hash = "$indexHash"

[versions]
fabric = "0.18.1"
minecraft = "1.21.10"
"@ + "`n"

$packPath = Join-Path $Root "pack.toml"
[System.IO.File]::WriteAllText($packPath, $packContent, [System.Text.UTF8Encoding]::new($false))

Write-Host "[Packwiz] 已重建 index.toml 與 pack.toml" -ForegroundColor Green
Write-Host "  版本：$Version"
Write-Host "  index.toml SHA-256：$indexHash"
Write-Host "  同步檔案數：$($entries.Count)"
Write-Host ""
Write-Host "下一步推送至 GitHub Pages：" -ForegroundColor Yellow
Write-Host "  cd `"$Root`""
Write-Host "  git add pack.toml index.toml mods/ config/"
Write-Host "  git commit -m `"chore: update modpack to $Version`""
Write-Host "  git push"
