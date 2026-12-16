@echo off
chcp 65001 >nul
REM ============================================================
REM run-daily-security-report.bat
REM 雙擊執行，或由工作排程器呼叫
REM 以 PowerShell 執行主腳本 daily-security-report.ps1
REM ============================================================

set "SCRIPT_DIR=%~dp0"
set "PS_SCRIPT=%SCRIPT_DIR%daily-security-report.ps1"

echo.
echo  ========================================
echo   每日資安情資報告 - 啟動中
echo  ========================================
echo.

REM 以 bypass 執行政策執行 ps1（不需要系統管理員權限）
powershell.exe -ExecutionPolicy Bypass -NoProfile -File "%PS_SCRIPT%"

echo.
echo  腳本執行完成，請切換到 Bob 視窗貼上 Prompt。
echo  按任意鍵關閉此視窗...
pause >nul
