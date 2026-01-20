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
    exit /b 1
)

set SCRIPT_DIR=%~dp0
set BIN_DIR=%SCRIPT_DIR%..\bin

if not exist "%BIN_DIR%\ConfigBuilder.class" (
    echo ConfigBuilder not compiled. Run build.bat first.
    exit /b 1
)

"%SF_HOME%\jre\bin\java" -cp "%BIN_DIR%;%SF_HOME%\ScreamingFrogSEOSpider.jar;%SF_HOME%\lib\*" ConfigBuilder %*
