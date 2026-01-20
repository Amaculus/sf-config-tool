@echo off
setlocal

rem Detect Screaming Frog installation
set "SF_HOME_ENV=%SF_HOME%"
set "SF_HOME="
if not "%SF_HOME_ENV%"=="" set "SF_HOME=%SF_HOME_ENV%"

if not defined SF_HOME if exist "C:\Program Files (x86)\Screaming Frog SEO Spider\ScreamingFrogSEOSpider.jar" (
    set "SF_HOME=C:\Program Files (x86)\Screaming Frog SEO Spider"
)
if not defined SF_HOME if exist "C:\Program Files\Screaming Frog SEO Spider\ScreamingFrogSEOSpider.jar" (
    set "SF_HOME=C:\Program Files\Screaming Frog SEO Spider"
)

if not defined SF_HOME (
    echo Error: Screaming Frog installation not found.
    echo Set SF_HOME environment variable to your SF installation path.
    exit /b 1
)

set SCRIPT_DIR=%~dp0
set SRC_DIR=%SCRIPT_DIR%..\src
set OUT_DIR=%SCRIPT_DIR%..\bin

if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"

echo Compiling ConfigBuilder...
"%SF_HOME%\jre\bin\javac" -cp "%SF_HOME%\ScreamingFrogSEOSpider.jar;%SF_HOME%\lib\*" -d "%OUT_DIR%" "%SRC_DIR%\ConfigBuilder.java"

if %ERRORLEVEL% equ 0 (
    echo Build successful: %OUT_DIR%\ConfigBuilder.class
) else (
    echo Build failed.
    exit /b 1
)
