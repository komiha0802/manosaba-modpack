# Manosaba25MOD 自動更新模組包（Packwiz + GitHub Pages）

本倉庫用於託管 **Manosaba25MOD** 的客戶端自動更新清單（`pack.toml` / `index.toml`）、安裝教學網站（`index.html`）與 Prism Launcher 實例範本。

## 網址規劃（啟用 GitHub Pages 後）
- **安裝教學網站**：`https://komiha0802.github.io/manosaba-modpack/`
- **Packwiz 同步清單**：`https://komiha0802.github.io/manosaba-modpack/pack.toml`
- **Prism 範本下載**：`https://komiha0802.github.io/manosaba-modpack/downloads/Manosaba25MOD-Prism-Template.zip`

## 首次部署至 GitHub Pages
1. 在 GitHub 建立新倉庫 `komiha0802/manosaba-modpack`（Public 才能免費使用 GitHub Pages）。
2. 在 `D:\arcica\manosaba-modpack\` 初始化並推送：
   ```powershell
   git init
   git add .
   git commit -m "init: packwiz + github pages installer site"
   git branch -M main
   git remote add origin https://github.com/komiha0802/manosaba-modpack.git
   git push -u origin main
   ```
3. 到 GitHub 倉庫的 **Settings → Pages → Build and deployment**：
   - Source：`Deploy from a branch`
   - Branch：`main` / `/ (root)`
   - 點擊 Save 等待約 1 分鐘即可開啟網站。

## 日常更新客戶端模組（只需 1 行指令）
每次編譯部署完新的 `manosabaplus-client-*.jar` 後，執行：
```powershell
powershell -ExecutionPolicy Bypass -File "D:\arcica\manosaba-modpack\scripts\refresh-index.ps1"
```
然後 `git add`、`git commit`、`git push` 即可——朋友下次點「啟動遊戲」就會自動同步最新版！

## 打包 Prism 實例範本
- 輕量範本（僅含 `instance.cfg`、`mmc-pack.json` 與說明）：
  ```powershell
  powershell -ExecutionPolicy Bypass -File "D:\arcica\manosaba-modpack\scripts\build-prism-zip.ps1"
  ```
- 含基礎第三方模組（建議放在雲端硬碟或 GitHub Release，避免 repo 肥大）：
  ```powershell
  powershell -ExecutionPolicy Bypass -File "D:\arcica\manosaba-modpack\scripts\build-prism-zip.ps1" -IncludeBaseMods
  ```

> **提示**：請將官方的 `packwiz-installer-bootstrap.jar` 放到 `template/minecraft/` 後再打包，朋友匯入就能直接開機自動更新。
> 體積較大的 `manosabaplus_assets/`（約 332 MB）建議另外壓縮給朋友第一次放進 `minecraft/`，不放進 Packwiz 每次開機比對清單。
