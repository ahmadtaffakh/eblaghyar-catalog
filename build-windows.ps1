$ErrorActionPreference = 'Stop'

Push-Location -LiteralPath $PSScriptRoot
try {
    python -c 'import tkinter; tkinter.Tcl()'
    if ($LASTEXITCODE -ne 0) {
        throw 'Building the catalog requires a working Python installation with Tcl/Tk.'
    }

    python -m PyInstaller --clean --noconfirm --onefile --windowed --name EblaghyarCatalog `
        --paths src --hidden-import pystray._win32 `
        --icon src/eblaghyar_catalog/assets/app-icon.ico `
        --add-data 'src/eblaghyar_catalog/assets:eblaghyar_catalog/assets' `
        packaging/catalog_gui.py
    if ($LASTEXITCODE -ne 0) {
        throw "PyInstaller exited with code $LASTEXITCODE."
    }
} finally {
    Pop-Location
}
