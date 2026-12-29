@echo off
setlocal
title Tingchao - PDF reader
echo Local PDF reader - http://127.0.0.1:19281/#read/0/271
echo If this window stays open, keep it open while you read.
echo Use Ctrl+C to stop the local reader.
"H:\Dev\Python\Python312\python.exe" -I -X utf8 "%~dp0..\work\cut\open_reader.py"
if errorlevel 1 pause
endlocal
