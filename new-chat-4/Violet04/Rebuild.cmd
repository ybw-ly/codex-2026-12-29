@echo off
setlocal
set "EXE=E:\tools\Unity6000.3.31f1\Editor\Unity.exe"
if not "%~1"=="" set "EXE=%~1"
if not exist "%EXE%" exit /b 3
for %%i in (Prepare Player) do (
 start "" /wait /b "%EXE%" -batchmode -force-d3d11 -quit -projectPath "%~dp0Unity" -executeMethod VioletBuild.%%i -logFile "%~dp0%%i.log"
 if errorlevel 1 exit /b 1
)
call "%~dp0TestPlayer.cmd"
