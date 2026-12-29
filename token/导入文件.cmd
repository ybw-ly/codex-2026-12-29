@echo off
chcp 65001 >nul
"C:\py\python.exe" -I -X utf8 "%~dp0拆解.py" %*
pause
