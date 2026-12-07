@echo off
rem Opens MePass as a standalone app window (Edge or Chrome). Keep this file next to index.html.
set "APP=file:///%~dp0index.html"
set "APP=%APP:\=/%"
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" ( start "" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" --app="%APP%" & exit /b )
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" ( start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --app="%APP%" & exit /b )
start "" "%~dp0index.html"
