# Step 1：Node.js 環境檢查與安裝

> 將以下 Prompt 完整複製貼入 Bob，Bob 會自動完成所有檢查與安裝。

---

## 🤖 Prompt：複製此段貼入 Bob

```
請幫我執行以下 Node.js 環境檢查與安裝流程，所有安裝都必須放在目前工作區的 tools/ 資料夾內，不可安裝到系統全域路徑。

【步驟 1：檢查系統是否已有 Node.js】
執行 `node --version` 和 `npm --version`，
- 如果版本 >= 20.x，回報「✅ 已有 Node.js，版本：X.X.X，可跳過安裝」，直接進入步驟 4
- 如果版本 < 20.x 或命令不存在，繼續步驟 2

【步驟 2：檢查 tools/ 資料夾是否已有本地 Node.js】
檢查 tools/node/ 資料夾是否存在且包含 node.exe（Windows）或 node（macOS/Linux）
- 如果存在且版本 >= 20，回報「✅ 工作區已有本地 Node.js」，直接進入步驟 4
- 如果不存在，繼續步驟 3

【步驟 3：下載 Node.js 到工作區 tools/ 資料夾】
根據作業系統選擇對應的下載方式：

Windows（PowerShell）：
```powershell
New-Item -ItemType Directory -Force -Path "./tools/node"
$nodeUrl = "https://nodejs.org/dist/v22.12.0/node-v22.12.0-win-x64.zip"
Invoke-WebRequest -Uri $nodeUrl -OutFile "./tools/node-v22.zip"
Expand-Archive -Path "./tools/node-v22.zip" -DestinationPath "./tools/" -Force
Rename-Item -Path "./tools/node-v22.12.0-win-x64" -NewName "node" -Force
Remove-Item "./tools/node-v22.zip"
```

macOS（bash）：
```bash
mkdir -p ./tools/node
curl -L "https://nodejs.org/dist/v22.12.0/node-v22.12.0-darwin-x64.tar.gz" -o ./tools/node.tar.gz
tar -xzf ./tools/node.tar.gz -C ./tools/
mv ./tools/node-v22.12.0-darwin-x64 ./tools/node
rm ./tools/node.tar.gz
```

Linux（bash）：
```bash
mkdir -p ./tools/node
curl -L "https://nodejs.org/dist/v22.12.0/node-v22.12.0-linux-x64.tar.gz" -o ./tools/node.tar.gz
tar -xzf ./tools/node.tar.gz -C ./tools/
mv ./tools/node-v22.12.0-linux-x64 ./tools/node
rm ./tools/node.tar.gz
```

【步驟 4：驗證可用性】
執行以下命令確認 node 和 npx 可以正常運作：
- Windows：`./tools/node/node.exe --version` 或 `node --version`
- macOS/Linux：`./tools/node/bin/node --version` 或 `node --version`

【步驟 5：回報結果】
請告訴我：
1. Node.js 版本（例如 v22.12.0）
2. npm 版本
3. npx 是否可用
4. Node.js 位置（系統全域 或 工作區 tools/node/）
5. 是否可以繼續下一步的 MCP 設定

如果任何步驟失敗，請說明錯誤訊息並建議解決方法。
```

---

## 預期回應

Bob 完成後應該回報類似：

```
✅ Node.js 環境就緒
- Node.js 版本：v22.12.0
- npm 版本：10.9.0
- npx：可用
- 位置：工作區 tools/node/（隔離安裝）
- 可以繼續 MCP 設定 ✓
```

---

## 🔧 如果 Bob 回報下載失敗

可能是網路問題，請改用以下備用 Prompt：

```
系統可能無法直接下載 Node.js。請改為：
1. 告訴我我的作業系統是什麼（Windows/macOS/Linux）和架構（x64/arm64）
2. 提供正確的 Node.js 官網下載連結（https://nodejs.org/en/download 的 LTS 版本）
3. 告訴我下載後要放在哪個路徑，以及如何解壓縮
4. 我手動下載後，再繼續執行步驟 4 的驗證
```
