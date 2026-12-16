@echo off
title SkyTrace Flight Route Map
cd /d "%~dp0"
where python >nul 2>nul
if %errorlevel%==0 (
  echo Starting SkyTrace on http://127.0.0.1:8765/index.html ...
  start "" "http://127.0.0.1:8765/index.html"
  python -m http.server 8765 --bind 127.0.0.1
) else (
  echo Python not found. Opening index.html directly in your default browser...
  start "" "index.html"
)
