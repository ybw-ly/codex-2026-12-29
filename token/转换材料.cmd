@echo off
chcp 65001 >nul
"C:\py\python.exe" -I -B -X utf8 "%~dp0材料转换.py" %*
pause
