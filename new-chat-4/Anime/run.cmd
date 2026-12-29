@echo off
setlocal
set "dst=%~dp0trial-%RANDOM%-%RANDOM%"
set "exe=E:\tools\blender-5.2.4-windows-x64\blender.exe"
if not exist "%exe%" set "exe=blender"
mkdir "%dst%" || exit /b 1
copy /b "%~dp0Anime.blend" "%dst%\Anime.blend" >nul || goto failed
for %%x in (test face) do "%exe%" -b -t 8 --factory-startup --python-exit-code 1 -P "%~dp0%%x.py" -- "%dst%" || goto failed
echo Verified "%dst%"
if not defined HEAD_TEST pause
exit /b 0
:failed
echo Unverified
if not defined HEAD_TEST pause
exit /b 1
