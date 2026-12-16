# ============================================================
# setup-windows-scheduler.ps1
# 一鍵在 Windows 工作排程器建立「每天 09:00 執行」的排程任務
# 以系統管理員身份執行此腳本
# ============================================================

param(
    [string]$Time      = "09:00",   # 每日執行時間
    [string]$TaskName  = "Bob_每日資安情資報告"
)

$ScriptDir  = $PSScriptRoot
$BatFile    = Join-Path $ScriptDir "run-daily-security-report.bat"

# ── 檢查 .bat 是否存在 ──
if (-not (Test-Path $BatFile)) {
    Write-Error "找不到 $BatFile，請確認兩個腳本放在同一個資料夾"
    exit 1
}

# ── 建立觸發器（每天指定時間）──
$trigger = New-ScheduledTaskTrigger -Daily -At $Time

# ── 建立執行動作（呼叫 .bat）──
$action = New-ScheduledTaskAction `
    -Execute "cmd.exe" `
    -Argument "/c `"$BatFile`"" `
    -WorkingDirectory $ScriptDir

# ── 設定：以目前登入使用者執行，不需要密碼，螢幕顯示視窗 ──
$settings = New-ScheduledTaskSettingsSet `
    -ExecutionTimeLimit (New-TimeSpan -Hours 1) `
    -StartWhenAvailable `
    -WakeToRun $false

$principal = New-ScheduledTaskPrincipal `
    -UserId ([System.Security.Principal.WindowsIdentity]::GetCurrent().Name) `
    -LogonType Interactive `
    -RunLevel Limited

# ── 刪除已存在的同名任務（重新建立）──
if (Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue) {
    Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false
    Write-Host "已刪除舊的排程任務：$TaskName"
}

# ── 註冊任務 ──
Register-ScheduledTask `
    -TaskName  $TaskName `
    -Trigger   $trigger `
    -Action    $action `
    -Settings  $settings `
    -Principal $principal `
    -Description "每天 $Time 自動啟動，將今日資安情資 Prompt 複製到剪貼簿，並開啟 Bob" |
    Out-Null

Write-Host ""
Write-Host "✅ 排程任務建立成功！" -ForegroundColor Green
Write-Host ""
Write-Host "  任務名稱：$TaskName"
Write-Host "  執行時間：每天 $Time"
Write-Host "  執行腳本：$BatFile"
Write-Host ""
Write-Host "驗證方式：在工作排程器（taskschd.msc）中可看到此任務"
Write-Host "手動測試：在工作排程器中對任務按右鍵 → 執行"
Write-Host ""
