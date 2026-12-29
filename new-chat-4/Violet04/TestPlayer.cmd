@echo off
setlocal
set "DEST=%~dp0Run-%RANDOM%-%RANDOM%"
mkdir "%DEST%" || exit /b 1
start "" /wait /b "%~dp0Player\Violet.exe" -batchmode -force-d3d11 -screen-width 900 -screen-height 900 -logFile "%DEST%\Player.log" -violetProof "%DEST%"
set "RC=%errorlevel%"
if exist "%DEST%\Runtime.txt" type "%DEST%\Runtime.txt"
echo Report: "%DEST%"
exit /b %RC%
