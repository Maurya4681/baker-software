@echo off
title BakeFlow Pro - Local Server
echo Starting BakeFlow Pro...
where node >nul 2>nul
if %errorlevel%==0 (
  node server.mjs
  goto :end
)
where python >nul 2>nul
if %errorlevel%==0 (
  echo Opening BakeFlow Pro at http://127.0.0.1:4173 ...
  start "" "http://127.0.0.1:4173"
  python -m http.server 4173 --bind 127.0.0.1 --directory dist
  goto :end
)
echo.
echo Neither Node.js nor Python was found on this PC.
echo Opening dist\index.html directly. Note: some browsers restrict
echo local storage on file:// URLs, so export JSON backups regularly
echo in Settings or install Node.js / Python for full local server mode.
echo.
start "" "%~dp0dist\index.html"
:end
pause
