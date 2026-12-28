param(
    [switch]$IncludeBaseMods,
    [string]$SourceInstance = "E:\backup\PrismLauncher\instances\Manosaba25MOD\minecraft"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$TemplateDir = Join-Path $Root "template"
$DownloadsDir = Join-Path $Root "downloads"
$StageDir = Join-Path $env:TEMP "manosaba_prism_stage"
$OutZip = Join-Path $DownloadsDir "Manosaba25MOD-Prism-Template.zip"

if (-not (Test-Path $DownloadsDir)) {
    New-Item -ItemType Directory -Force -Path $DownloadsDir | Out-Null
}
if (Test-Path $StageDir) {
    Remove-Item -Path $StageDir -Recurse -Force
}
New-Item -ItemType Directory -Force -Path (Join-Path $StageDir "minecraft\mods") | Out-Null

Copy-Item (Join-Path $TemplateDir "instance.cfg") $StageDir -Force
Copy-Item (Join-Path $TemplateDir "mmc-pack.json") $StageDir -Force
Copy-Item (Join-Path $TemplateDir "README-FIRST-TIME.txt") $StageDir -Force

# 若 template\minecraft\packwiz-installer-bootstrap.jar 存在，一併包入
$bootstrapSrc = Join-Path $TemplateDir "minecraft\packwiz-installer-bootstrap.jar"
if (Test-Path $bootstrapSrc) {
    Copy-Item $bootstrapSrc (Join-Path $StageDir "minecraft\") -Force
    Write-Host "[Template] 已包含 packwiz-installer-bootstrap.jar" -ForegroundColor Cyan
} else {
    Write-Warning "尚未放入 template\minecraft\packwiz-installer-bootstrap.jar，壓縮包僅含結構與啟動前指令。"
}

# 可選：一併把基礎第三方模組打包進去（排除 manosabaplus-client，讓 Packwiz 開機自動抓最新）
if ($IncludeBaseMods -and (Test-Path (Join-Path $SourceInstance "mods"))) {
    Get-ChildItem -Path (Join-Path $SourceInstance "mods") -Filter "*.jar" -File |
        Where-Object { $_.Name -notlike "manosabaplus-client-*.jar" } |
        ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $StageDir "minecraft\mods") -Force
        }
    Write-Host "[Template] 已包含基礎依賴模組（已排除 manosabaplus-client，由 Packwiz 自動同步）" -ForegroundColor Cyan
}

if (Test-Path $OutZip) {
    Remove-Item $OutZip -Force
}
Compress-Archive -Path (Join-Path $StageDir "*") -DestinationPath $OutZip -CompressionLevel Optimal
Remove-Item $StageDir -Recurse -Force

$sizeMb = [math]::Round((Get-Item $OutZip).Length / 1MB, 2)
Write-Host "[Template] 已產生：$OutZip ($sizeMb MB)" -ForegroundColor Green
