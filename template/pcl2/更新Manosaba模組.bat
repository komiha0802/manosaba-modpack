@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ==================================================
echo   Manosaba25MOD - PCL2 一鍵自動更新工具
echo ==================================================
echo.

if not exist "packwiz-installer-bootstrap.jar" (
    echo [錯誤] 找不到 packwiz-installer-bootstrap.jar！
    echo 請確認已將壓縮包內的全部檔案解壓到同一個資料夾。
    echo.
    pause
    exit /b 1
)

if not exist "mods" (
    echo [提醒] 目前資料夾找不到 mods 資料夾！
    echo 請把這組檔案放到「mods 資料夾的上一層」：
    echo   - PCL2 有開版本隔離：.minecraft\versions\^<你的版本名^>\
    echo   - PCL2 沒開版本隔離：.minecraft\
    echo.
    set /p CONT="仍要繼續執行並自動建立 mods 資料夾嗎？(Y/N): "
    if /i not "%CONT%"=="Y" exit /b 0
)

where java >nul 2>nul
if errorlevel 1 (
    echo [錯誤] 系統環境變數中找不到 java！
    echo 請安裝 Java 21，或改將下方指令貼進 PCL2 進階「啟動前執行」並指定 javaw/java 路徑：
    echo   java -jar packwiz-installer-bootstrap.jar https://komiha0802.github.io/manosaba-modpack/pack.toml
    echo.
    pause
    exit /b 1
)

echo [同步] 正在檢查並下載最新版 manosabaplus-client ...
java -jar "packwiz-installer-bootstrap.jar" "https://komiha0802.github.io/manosaba-modpack/pack.toml"
echo.
if errorlevel 1 (
    echo [失敗] 同步過程發生錯誤，請確認網路能否開啟 pack.toml：
    echo   https://komiha0802.github.io/manosaba-modpack/pack.toml
) else (
    echo [完成] 已同步至最新版本！現在可以打開 PCL2 啟動遊戲了。
)
echo.
pause
