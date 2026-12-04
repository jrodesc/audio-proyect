@echo off
setlocal
cd /d "%~dp0"

set "VENV_PYTHON=%~dp0venv\Scripts\python.exe"
if not exist "%VENV_PYTHON%" (
    echo Run run.bat once first to set up the project environment.
    pause
    exit /b 1
)

if not exist "C:\mpv\mpv.exe" (
    echo mpv.exe was not found at C:\mpv\mpv.exe.
    exit /b 1
)
if not exist "C:\mpv\libmpv-2.dll" (
    echo libmpv-2.dll was not found at C:\mpv\libmpv-2.dll.
    exit /b 1
)

"%VENV_PYTHON%" -m pip install -q -r requirements-dev.txt
if errorlevel 1 goto failed

"%VENV_PYTHON%" -m PyInstaller --noconfirm --clean --windowed --onedir ^
    --name "YouTube Audio Player" ^
    --paths src ^
    --hidden-import mpv ^
    --collect-all yt_dlp ^
    --add-binary "C:\mpv\mpv.exe;." ^
    --add-binary "C:\mpv\libmpv-2.dll;." ^
    --add-binary "C:\mpv\vulkan-1.dll;." ^
    src\main.py
if errorlevel 1 goto failed

echo.
echo Built: %~dp0dist\YouTube Audio Player\YouTube Audio Player.exe
exit /b 0

:failed
echo Build failed. Review the error above.
pause
exit /b 1
