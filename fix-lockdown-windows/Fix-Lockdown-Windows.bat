@echo off
setlocal DisableDelayedExpansion
set "PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if not exist "%~dp0Fix-Lockdown.ps1" exit /b 2
if /i "%~1"=="--check" goto check
"%PS%" -NoLogo -NoProfile -File "%~dp0Fix-Lockdown.ps1"
set "rc=%errorlevel%"
pause
exit /b %rc%
:check
"%PS%" -NoLogo -NoProfile -NonInteractive -File "%~dp0Fix-Lockdown.ps1" -CheckOnly
exit /b %errorlevel%
