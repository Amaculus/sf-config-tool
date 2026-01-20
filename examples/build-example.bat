@echo off
setlocal enabledelayedexpansion
set /p PATCHES=<"%~dp0sample-patches.json"
"%~dp0..\scripts\run.bat" --build --template "%~1" --output "%~2" --patches "!PATCHES!" --dry-run
