# 🎭 Playwright MCP 實踐工作坊

> **主題：智慧網頁資料擷取** — 一句 Prompt 讓 AI 自動爬網站、整理資料、生成報告

---

## ⚡ 三步驟快速開始

### 步驟 1：用 Bob 開啟這個資料夾

在 Bob 中選擇「Open Folder」→ 選取 `bob_workshop/`

Bob 會自動讀取 `.bob/mcp.json`，啟動 Playwright MCP 伺服器。

> 首次啟動需約 **10-30 秒** 下載 `@playwright/mcp`，之後會快取。

---

### 步驟 2：確認 MCP 連線狀態

Bob 介面左下角 → 確認 `playwright` 伺服器圖示為 **綠色**（已連線）。

---

### 步驟 3：傳送驗證 Prompt

```
請用 Playwright MCP 打開瀏覽器，前往 https://example.com，
告訴我頁面標題，並截圖存到 screenshots/test.png。
完成後關閉瀏覽器。
```

**預期結果**：Bob 回報頁面標題為「Example Domain」，且 `screenshots/test.png` 出現截圖。

---

## 📁 工作區結構說明

```
bob_workshop/
├── .bob/
│   └── mcp.json              ← MCP 設定（已預設，不需修改）
│
├── teaching-material/
│   └── index.html            ← 完整互動教材 ← 從這裡開始！
│
├── output/
│   └── report-example.html   ← 開場展示用的預製成品報告
│
├── screenshots/              ← 截圖自動輸出到這裡
└── browser-profile/          ← 瀏覽器 Profile（隔離，不影響個人瀏覽器）
```

---

## 🎓 開啟教材

用瀏覽器打開：

```
teaching-material/index.html
```

教材包含 9 個單元，建議按順序學習：

| 單元 | 內容 | 預估時間 |
|------|------|---------|
| 0 | 開場成品展示（講師展示用） | 5 分鐘 |
| 1 | 什麼是 MCP？ | 5 分鐘 |
| 2 | 環境設置 | 5 分鐘 |
| 3 | 核心工具清單 | 5 分鐘 |
| 4 | Lab 1：擷取書籍資料 | 10 分鐘 |
| 5 | Lab 2：擷取 Hacker News | 10 分鐘 |
| 6 | Lab 3：生成 HTML 報告 | 10 分鐘 |
| 7 | Prompt 工程技巧 | 5 分鐘 |
| ★ | 完整 Prompt 速查表 | 參考用 |

---

## 🚀 開場展示 Prompt（講師用）

直接將以下 Prompt 貼入 Bob，現場示範：

```
請幫我做一個完整的網頁資料擷取示範。

1. 打開瀏覽器，前往 https://books.toscrape.com
2. 擷取首頁所有書籍的：書名、價格、評分（星級）、庫存狀態
3. 再前往 Hacker News（https://news.ycombinator.com），擷取前 10 則新聞的：標題、來源網站、點數、留言數
4. 將所有資料整合，生成一份漂亮的 HTML 報告，存到 output/demo-report.html

報告要有表格、顏色分類、以及一個簡短的資料摘要說明。
```

> 備用方案：如果網路不穩，直接開啟 `output/report-example.html` 展示預製報告。

---

## ⚙️ MCP 設定說明

`.bob/mcp.json` 的設定已針對工作坊最佳化：

| 設定項目 | 值 | 說明 |
|---------|-----|------|
| `--headless` | 開啟 | 背景執行，不跳出視窗 |
| `--output-dir` | `./screenshots` | 截圖存在工作區內 |
| `--user-data-dir` | `./browser-profile` | 瀏覽器資料隔離在工作區 |
| `alwaysAllow` | 所有常用工具 | 操作不需要每次確認 |

**如果想看到瀏覽器視窗**（有頭模式），移除 `--headless` 參數即可。

---

## 🎯 目標網站

| 網站 | URL | 適合練習 |
|-----|-----|---------|
| Books to Scrape | https://books.toscrape.com | 結構化資料擷取、分頁翻頁 |
| Hacker News | https://news.ycombinator.com | 即時資料、數字欄位、深度擷取 |

兩個網站均為**公開資料**，Books to Scrape 更明確標示「We love being scraped!」。

---

## 🛡️ 隔離性說明

此工作坊設計為**完全自包含**：

- ✅ MCP 設定只影響 `bob_workshop/` 專案
- ✅ 瀏覽器 Profile 儲存在工作區，不混入個人瀏覽器
- ✅ 截圖和報告都輸出到工作區資料夾
- ✅ 刪除 `bob_workshop/` 即可完全清除所有痕跡

---

*Made with IBM Bob × Playwright MCP*
