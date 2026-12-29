@echo off
setlocal
set "MMD=E:\tools\Violet04-MMD932\MikuMikuDance.exe"
if not exist "%MMD%" exit /b 1
start "" /D "E:\tools\Violet04-MMD932" "%MMD%" "%~dp0MMD\Portrait.pmm"
