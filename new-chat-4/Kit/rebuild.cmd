@echo off
setlocal
set "ROOT=%~dp0"
set "OUT=%ROOT%trial-%RANDOM%-%RANDOM%"
set "PYTHONPATH=%ROOT%lib"
set "PYTHONDONTWRITEBYTECODE=1"
set "D=%~1"
if not defined D set "D=0.35"
set "B=E:\tools\blender-5.2.4-windows-x64\blender.exe"
if not exist "%B%" set "B=blender"
mkdir "%OUT%" || exit /b 1
"C:\py\python.exe" -X utf8 "%ROOT%build.py" "%OUT%" "%D%" || goto bad
"C:\py\python.exe" -X utf8 "%ROOT%fit.py" "%OUT%" || goto bad
"%B%" -b -t 8 --factory-startup --python-exit-code 1 -P "%ROOT%studio.py" -- "%OUT%" || goto bad
echo Verified: "%OUT%"
if not defined HEAD_TEST pause
exit /b 0
:bad
echo Unverified. Do not print.
if not defined HEAD_TEST pause
exit /b 1
