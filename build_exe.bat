@echo off
setlocal EnableDelayedExpansion
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs -Wait"
    exit /b
)
title NetDisruptor v3.0 -- Build
cd /d "%~dp0"
echo ================================================
echo  NetDisruptor v3.0 Build  (PyQt6)
echo ================================================
echo.

:: Find python.exe via py launcher (works with any version)
for /f "tokens=*" %%i in ('py -3.14 -c "import sys; print(sys.executable)" 2^>nul') do set PYTHON=%%i
if not defined PYTHON (
    for /f "tokens=*" %%i in ('py -c "import sys; print(sys.executable)" 2^>nul') do set PYTHON=%%i
)
if not defined PYTHON (
    for /f "tokens=*" %%i in ('where python 2^>nul') do if not defined PYTHON set PYTHON=%%i
)
if not defined PYTHON (
    echo [ERROR] Python not found. Install Python and try again.
    pause & exit /b 1
)

echo Python: %PYTHON%
"%PYTHON%" --version
echo.

echo [1/4] Uninstalling old PyQt6 to fix DLL mismatch...
"%PYTHON%" -m pip uninstall PyQt6 PyQt6-Qt6 PyQt6-sip -y >nul 2>&1
echo   Done.

echo [2/4] Installing packages (fresh)...
"%PYTHON%" -m pip install PyQt6 pillow psutil pyinstaller numpy --quiet
echo   Done.
echo.

echo [3/4] Checking source + icon...
if not exist "%~dp0net_disruptor_backend.py" (
    echo [ERROR] net_disruptor_backend.py not found
    pause & exit /b 1
)

set ICON_ARG=
if exist "%~dp0NetDisruptor.ico" (
    set ICON_ARG=--icon "%~dp0NetDisruptor.ico"
    echo   Icon found: NetDisruptor.ico
) else (
    echo   No icon found - building without icon
)
echo.

echo [4/4] Building exe...
"%PYTHON%" -m PyInstaller ^
    --onefile ^
    --noconsole ^
    --uac-admin ^
    --name "NetDisruptor" ^
    %ICON_ARG% ^
    --hidden-import PyQt6 ^
    --hidden-import PyQt6.QtWidgets ^
    --hidden-import PyQt6.QtCore ^
    --hidden-import PyQt6.QtGui ^
    --hidden-import PIL ^
    --hidden-import PIL.Image ^
    --hidden-import psutil ^
    --collect-all PyQt6 ^
    --clean ^
    "%~dp0net_disruptor_backend.py"

echo.
if %errorLevel% == 0 (
    echo ================================================
    echo  BUILD OK  ^>  dist\NetDisruptor.exe
    echo ================================================
    if exist "%~dp0dist\NetDisruptor.exe" explorer /select,"%~dp0dist\NetDisruptor.exe"
) else (
    echo [ERROR] Build failed - check output above.
)
pause
