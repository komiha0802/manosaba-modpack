$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$Pcl2TemplateDir = Join-Path $Root "template\pcl2"
$BootstrapSrc = Join-Path $Root "template\minecraft\packwiz-installer-bootstrap.jar"
$DownloadsDir = Join-Path $Root "downloads"
$StageDir = Join-Path $env:TEMP "manosaba_pcl2_stage"
$OutZip = Join-Path $DownloadsDir "Manosaba25MOD-PCL2-Updater.zip"

if (-not (Test-Path $DownloadsDir)) {
    New-Item -ItemType Directory -Force -Path $DownloadsDir | Out-Null
}
if (Test-Path $StageDir) {
    Remove-Item -Path $StageDir -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $StageDir | Out-Null

if (-not (Test-Path $BootstrapSrc)) {
    throw "找不到 $BootstrapSrc，無法打包 PCL2 一鍵更新包。"
}

Copy-Item -LiteralPath $BootstrapSrc -Destination (Join-Path $StageDir "packwiz-installer-bootstrap.jar") -Force
Copy-Item -LiteralPath (Join-Path $Pcl2TemplateDir "更新Manosaba模組.bat") -Destination $StageDir -Force
Copy-Item -LiteralPath (Join-Path $Pcl2TemplateDir "PCL2-使用說明.txt") -Destination $StageDir -Force

if (Test-Path $OutZip) {
    Remove-Item -LiteralPath $OutZip -Force
}
Compress-Archive -Path (Join-Path $StageDir "*") -DestinationPath $OutZip -CompressionLevel Optimal
Remove-Item -Path $StageDir -Recurse -Force

$sizeKb = [math]::Round((Get-Item $OutZip).Length / 1KB, 1)
Write-Host "[PCL2] 已產生：$OutZip ($sizeKb KB)" -ForegroundColor Green
