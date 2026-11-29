@echo off
rem Run start-dev.ps1 with execution policy bypass (double-clickable)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0start-dev.ps1" %*
