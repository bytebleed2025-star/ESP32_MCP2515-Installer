@echo off
setlocal
title ESP32_MCP2515 Firmware Installer
echo.
echo  ============================================
echo   ESP32_MCP2515  -  Firmware Installer v1.4
echo  ============================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-windows.ps1" %*
echo.
pause
