@echo off
chcp 65001 >nul
title 设置 UnipusAI-Helper 本地免费 TTS 开机自启
set "STARTUP_DIR=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "VBS_FILE=%STARTUP_DIR%\UnipusLocalTTS.vbs"
set "PY_SCRIPT=%~dp0local_tts_server.py"

(
  echo Set objShell = CreateObject("WScript.Shell"^)
  echo objShell.Run "pyw ""%PY_SCRIPT%""", 0, False
) > "%VBS_FILE%"

echo 已写入开机自启脚本：
echo   %VBS_FILE%
echo.
echo 正在后台静默启动本地免费 TTS 服务 (http://127.0.0.1:18765/tts)...
wscript.exe "%VBS_FILE%"
timeout /t 2 /nobreak >nul
powershell -NoProfile -Command "try { $r = Invoke-RestMethod 'http://127.0.0.1:18765/health' -TimeoutSec 3; Write-Host ('[成功] 本地免费 TTS 服务已运行 (edge_tts=' + $r.edge_tts + ', sapi5=' + $r.sapi5 + ')') -ForegroundColor Green } catch { Write-Host '[提示] 后台启动中或请确认已安装 Python (pyw)' -ForegroundColor Yellow }"
echo.
echo 以后每次开机都会在后台自动静默运行，无需再手动打开黑框窗口！
echo 如需关闭开机自启，双击「取消TTS开机自启.bat」即可。
pause
