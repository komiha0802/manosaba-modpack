Manosaba25MOD — Prism Launcher 首次安裝說明
================================================

1. 將此實例壓縮檔匯入 Prism Launcher：
   點選「Add Instance（新增實例）」→「Import from zip」，選擇此壓縮檔。

2. 確認實例內的 minecraft/ 資料夾中已放入：
   - packwiz-installer-bootstrap.jar（用於開機自動同步最新模組）
     下載來源：https://github.com/packwiz/packwiz-installer-bootstrap/releases/latest
   - 基礎依賴模組（Fabric API、Simple Voice Chat、chat_heads 等，見基礎模組包）
   - manosabaplus_assets/ 資料夾（原作音畫與圖鑑資源包，約 332 MB，只需放一次）

3. 點選「Launch（啟動）」！
   每次啟動前，啟動器會自動對比：
   https://komiha0802.github.io/manosaba-modpack/pack.toml
   並自動刪除舊版、下載最新版 manosabaplus-client-*.jar，無需手動覆蓋。

4. 如有更新失敗，可檢查：
   - 網路是否能連線至 komiha0802.github.io
   - Edit（編輯）→ Settings（設定）→ Custom Commands（自訂指令）中的啟動前指令是否正確
