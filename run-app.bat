@echo off
setlocal

cd /d "%~dp0"

where python >nul 2>nul
if %errorlevel%==0 (
    set "PYTHON_CMD=python"
) else (
    where py >nul 2>nul
    if %errorlevel%==0 (
        set "PYTHON_CMD=py"
    ) else (
        echo Python tidak ditemukan. Silakan pasang Python terlebih dahulu.
        pause
        exit /b 1
    )
)

start "" "http://localhost:8000/Sumbar.html"

echo Menjalankan Peta Choropleth Sumatera Barat...
echo Buka http://localhost:8000/Sumbar.html jika browser tidak terbuka otomatis.
echo Tekan Ctrl+C untuk menghentikan server.

if "%PYTHON_CMD%"=="python" (
    python -m http.server 8000
) else (
    py -m http.server 8000
)

pause
