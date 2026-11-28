@echo off
setlocal
cd /d "%~dp0"
if exist "%~dp0EblaghyarCatalog.exe" (
    "%~dp0EblaghyarCatalog.exe"
    goto :finished
)
if exist "%~dp0dist\EblaghyarCatalog.exe" (
    "%~dp0dist\EblaghyarCatalog.exe"
    goto :finished
)
set "PYTHONPATH=%~dp0src;%PYTHONPATH%"

py -3.12 -c "import sys" >nul 2>&1
if not errorlevel 1 (
    py -3.12 -m eblaghyar_catalog.ui
    goto :finished
)

py -c "import sys" >nul 2>&1
if not errorlevel 1 (
    py -m eblaghyar_catalog.ui
    goto :finished
)

python -c "import sys" >nul 2>&1
if not errorlevel 1 (
    python -m eblaghyar_catalog.ui
    goto :finished
)

echo EblaghyarCatalog.exe was not found. Use the standalone Windows release.
echo Running from source requires Python 3.11 or newer.
pause
exit /b 1

:finished
if errorlevel 1 (
    echo.
    echo Eblaghyar Catalog could not start.
    pause
    exit /b 1
)
endlocal
