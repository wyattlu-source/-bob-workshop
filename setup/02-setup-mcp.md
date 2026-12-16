# Step 2：Playwright MCP 設定與啟動

> 將以下 Prompt 完整複製貼入 Bob，Bob 會自動完成所有 MCP 設定、驗證並啟動 Playwright MCP。

---

## 🤖 Prompt：複製此段貼入 Bob

```
請幫我完成 Playwright MCP 的完整設定與驗證，步驟如下：

【步驟 1：確認工作區結構】
確認目前工作區根目錄中是否有以下資料夾，沒有就建立：
- .bob/        （MCP 設定資料夾）
- screenshots/ （截圖輸出目錄）
- output/      （報告輸出目錄）
- browser-profile/ （瀏覽器資料隔離目錄）

【步驟 2：寫入 MCP 設定檔】
將以下內容寫入 .bob/mcp.json（如已存在則覆蓋）：

{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": [
        "@playwright/mcp@latest",
        "--output-dir", "./screenshots",
        "--user-data-dir", "./browser-profile",
        "--headless"
      ],
      "alwaysAllow": [
        "browser_navigate",
        "browser_snapshot",
        "browser_take_screenshot",
        "browser_click",
        "browser_type",
        "browser_scroll",
        "browser_wait",
        "browser_evaluate",
        "browser_close",
        "browser_go_back",
        "browser_go_forward",
        "browser_select_option"
      ]
    }
  }
}

【步驟 3：確認 npx 可以執行】
執行以下命令確認 npx 存在：
- Windows PowerShell：`npx --version`
- macOS/Linux：`npx --version`

如果 npx 不可用，請說明原因並建議解決方法。

【步驟 4：回報設定狀態】
請告訴我：
1. .bob/mcp.json 是否已成功建立或更新
2. 四個必要資料夾是否都已存在
3. npx 版本（確認可以執行 @playwright/mcp）
4. 下一步操作說明（如何重新載入 Bob 讓 MCP 生效）

【步驟 5：提示重新載入】
告知學員：設定完成後需要重新啟動 Bob（關閉並重新開啟），才能載入新的 MCP 設定。
```

---

## 🤖 Prompt：MCP 連線驗證（重新開啟 Bob 後使用）

```
請幫我驗證 Playwright MCP 是否正常運作：

1. 使用 Playwright MCP 打開瀏覽器
2. 前往 https://example.com
3. 讀取頁面內容並告訴我：
   - 頁面標題是什麼
   - 頁面上有幾個連結
4. 截圖並存到 screenshots/mcp-verify.png
5. 關閉瀏覽器

如果成功，請回報「✅ Playwright MCP 連線正常，可以開始課程」
如果失敗，請說明錯誤訊息（例如：找不到 playwright 工具、瀏覽器無法啟動等）
```

---

## 預期的完整成功流程

```
你輸入 Step 2 MCP 設定 Prompt
   ↓
Bob 建立 .bob/mcp.json
Bob 建立四個資料夾
Bob 確認 npx 可用
Bob 提示你重新啟動
   ↓
你重新啟動 Bob（關閉重開）
   ↓
你輸入驗證 Prompt
   ↓
Bob 自動打開瀏覽器訪問 example.com
Bob 截圖存到 screenshots/mcp-verify.png
Bob 回報「✅ Playwright MCP 連線正常」
   ↓
🎉 環境設置完成，開始課程！
```

---

## 🔧 常見問題排除

### 問題 1：Bob 重啟後 playwright 伺服器沒出現

```
請問你能看到 Playwright MCP 伺服器嗎？
如果看不到，請執行以下排查：
1. 確認 .bob/mcp.json 是否存在（用 ls .bob/ 或 dir .bob/ 確認）
2. 顯示 .bob/mcp.json 的完整內容給我看
3. 確認 Bob 開啟的是正確的工作區資料夾
```

### 問題 2：npx 下載 @playwright/mcp 很慢或失敗

```
npx 下載 Playwright MCP 失敗，請幫我：
1. 確認網路連線是否正常（ping nodejs.org）
2. 如果公司有 Proxy，告訴我如何設定 npm proxy
3. 嘗試手動預先下載：執行 `npx @playwright/mcp@latest --version`
   確認套件可以正常下載
```

### 問題 3：瀏覽器啟動失敗（Linux/無顯示器環境）

```
請將 .bob/mcp.json 中的 args 修改，
在 "--headless" 後面加入 "--no-sandbox"：
"--headless",
"--no-sandbox"
這是在某些 Linux 環境下所需要的額外參數。
```
