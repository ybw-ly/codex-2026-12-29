@echo off
chcp 65001 >nul
cd /d "%~dp0"
C:\py\python.exe -B -X utf8 "工具\control.py" resume
if errorlevel 1 pause
