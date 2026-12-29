@echo off
setlocal
set "root=%~dp0"
set "dest=%root%run-%RANDOM%-%RANDOM%"
set "dia=%~2"
if not defined dia set "dia=6.4"
set "src=%~1"
if not defined src set "src=%root%Master.blend"
set "exe=E:\tools\blender-5.2.4-windows-x64\blender.exe"
if not exist "%exe%" set "exe=blender"
if /i "%src%"=="build" (
 "%exe%" -b -t 6 --factory-startup --python-exit-code 1 -P "%root%build.py" -- "%dest%" || goto failed
) else (
 "%exe%" -b -t 6 --factory-startup --python-exit-code 1 -P "%root%export.py" -- "%src%" "%dia%" "%dest%" || goto failed
)
"%exe%" -b --factory-startup --python-exit-code 1 -P "%root%check.py" -- "%dia%" "%dest%" || goto failed
"%exe%" -b --factory-startup --python-exit-code 1 -P "%root%proof.py" -- "%dest%" || goto failed
echo Verified: "%dest%"
if not defined HEAD_TEST pause
exit /b 0
:failed
echo Unverified - do not print
if not defined HEAD_TEST pause
exit /b 1
