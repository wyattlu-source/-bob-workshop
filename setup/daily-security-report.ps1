# ============================================================
# daily-security-report.ps1
# 每日資安情資報告 — 自動化排程腳本
# 由 Windows 工作排程器每天 09:00 呼叫
# 作法：啟動 Bob（IBM Bob），貼入 Prompt，讓 Bob 透過
#        Playwright MCP 爬資安網站並產生當日 HTML 報告
# ============================================================

param(
    [string]$WorkspaceDir = $PSScriptRoot + "\.."  # 預設為腳本所在目錄的上一層（workspace root）
)

# ── 路徑設定 ──────────────────────────────────────────────
$WorkspaceDir  = Resolve-Path $WorkspaceDir
$OutputDir     = Join-Path $WorkspaceDir "output"
$LogDir        = Join-Path $WorkspaceDir "logs"
$TodayStr      = Get-Date -Format "yyyyMMdd"
$LogFile       = Join-Path $LogDir "schedule-$TodayStr.log"

# ── 建立需要的目錄 ────────────────────────────────────────
foreach ($dir in @($OutputDir, $LogDir)) {
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
}

function Write-Log {
    param([string]$Msg)
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $line = "[$ts] $Msg"
    Write-Host $line
    Add-Content -Path $LogFile -Value $line -Encoding UTF8
}

Write-Log "===== 每日資安情資報告排程啟動 ====="
Write-Log "工作區路徑：$WorkspaceDir"
Write-Log "輸出目錄：$OutputDir"

# ── 組合今日 Bob Prompt ───────────────────────────────────
$Prompt = @"
請用 Playwright MCP 完成今日資安情資自動化收集任務，產生報告存為 output/security-report-$TodayStr.html。

【第一步：收集 CISA 最新漏洞警示】
前往 https://www.cisa.gov/known-exploited-vulnerabilities-catalog
擷取今日（或最近 3 天內）新增的漏洞記錄，包含：CVE 編號、受影響廠商、產品名稱、漏洞描述、收錄日期
若當日無新增，記錄「今日無新增 KEV 漏洞」

【第二步：收集 The Hacker News 頭條】
前往 https://thehackernews.com
擷取首頁前 5 篇文章的標題、摘要（前 2 句）、發布時間、文章連結
只取資安相關內容（漏洞、攻擊事件、修補公告）

【第三步：收集 BleepingComputer 重要新聞】
前往 https://www.bleepingcomputer.com/news/security/
擷取今日資安版塊前 5 篇文章的標題、摘要、時間、連結

【第四步：AI 整理與分析】
根據以上收集的資料：
1. 寫一段 150 字以內的「今日資安威脅摘要」（繁體中文）
2. 列出今日最需要關注的 Top 3 威脅，每項說明「受影響對象」和「建議行動」
3. 整體威脅等級評估：低 / 中 / 高 / 緊急（附理由一句話）

【第五步：產生 HTML 報告】
將以上所有資料整合成 output/security-report-$TodayStr.html，報告格式：
- 深色主題介面（#0f1117 背景）
- 標題列顯示日期與「由 Bob × Playwright MCP 自動生成」
- AI 摘要區塊（放最上方）
- CISA 漏洞警示卡片（每筆含嚴重性色標：Critical=紅、High=橘、Medium=黃）
- 今日資安新聞列表（含可點擊原文連結，target="_blank"）
- 頁尾顯示資料來源網址與生成時間

完成後告訴我報告的檔案路徑，並說明今日整體威脅等級。
"@

# ── 將 Prompt 寫入暫存檔（供使用者複製或未來整合用）────
$PromptFile = Join-Path $WorkspaceDir "output\prompt-$TodayStr.txt"
$Prompt | Out-File -FilePath $PromptFile -Encoding UTF8
Write-Log "今日 Prompt 已存至：$PromptFile"

# ── 將 Prompt 複製到剪貼簿 ───────────────────────────────
try {
    Set-Clipboard -Value $Prompt
    Write-Log "✅ Prompt 已複製到剪貼簿！請切換到 Bob 視窗按 Ctrl+V 貼上執行。"
} catch {
    Write-Log "⚠️  無法複製到剪貼簿：$($_.Exception.Message)"
    Write-Log "    請手動開啟 $PromptFile 複製內容"
}

# ── 開啟 Bob（如果尚未開啟）─────────────────────────────
# Bob 是 Electron App，可執行檔路徑因安裝方式不同
$BobPaths = @(
    "$env:LOCALAPPDATA\Programs\ibm-bob\IBM Bob.exe",
    "$env:LOCALAPPDATA\Programs\IBM Bob\IBM Bob.exe",
    "C:\Program Files\IBM Bob\IBM Bob.exe"
)
$BobExe = $BobPaths | Where-Object { Test-Path $_ } | Select-Object -First 1

if ($BobExe) {
    $bobRunning = Get-Process -Name "IBM Bob" -ErrorAction SilentlyContinue
    if (-not $bobRunning) {
        Write-Log "啟動 Bob：$BobExe"
        Start-Process $BobExe -WorkingDirectory $WorkspaceDir
        Start-Sleep -Seconds 4
    } else {
        Write-Log "Bob 已在執行中，略過啟動"
    }
} else {
    Write-Log "⚠️  找不到 Bob 可執行檔，請手動開啟 Bob 後貼上 Prompt"
    Write-Log "    搜尋路徑：$($BobPaths -join ', ')"
}

# ── 顯示今日輸出目錄中的報告 ─────────────────────────────
Write-Log ""
Write-Log "── 今日 output/ 資料夾內容 ──"
Get-ChildItem $OutputDir -Filter "security-report-*.html" |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 5 |
    ForEach-Object { Write-Log "  $($_.Name)  ($([math]::Round($_.Length/1KB, 1)) KB)" }

Write-Log ""
Write-Log "===== 排程腳本執行完成 ====="
Write-Log "下一步：在 Bob 聊天視窗按 Ctrl+V 貼上 Prompt，等待 Bob 完成後開啟報告"
Write-Log ""
