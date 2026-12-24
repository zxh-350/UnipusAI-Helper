@echo off
chcp 65001 >nul
title 取消 UnipusAI-Helper 本地免费 TTS 开机自启
set "VBS_FILE=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\UnipusLocalTTS.vbs"

if exist "%VBS_FILE%" (
  del /f /q "%VBS_FILE%"
  echo 已删除开机自启项：%VBS_FILE%
) else (
  echo 未检测到开机自启项。
)

powershell -NoProfile -Command "Get-NetTCPConnection -LocalPort 18765 -ErrorAction SilentlyContinue | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force -ErrorAction SilentlyContinue }"
echo 已停止当前后台运行的本地 TTS 服务（端口 18765）。
pause
