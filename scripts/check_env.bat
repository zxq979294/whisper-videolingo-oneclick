@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ============================================================
echo   OpenPack-CN SubFlow-OneClick - Windows Environment Checker
echo ============================================================
echo.

set "CUR_DIR=%~dp0"
set "ROOT_DIR=%~dp0.."

echo [1/5] Checking install path: %CUR_DIR%
powershell -NoProfile -Command "$p = $env:CUR_DIR; if ($p -match '[^\x00-\x7F]' -or $p -match '\s') { Write-Host '  [FAIL] Path contains Chinese characters or spaces! Move to D:\subflow-pack' -ForegroundColor Red; exit 1 } else { Write-Host '  [PASS] Pure ASCII path without spaces.' -ForegroundColor Green }"
echo.

echo [2/5] Checking NVIDIA GPU / VRAM (6GB+ recommended for Whisper/VideoLingo)...
where nvidia-smi >nul 2>&1
if %errorlevel%==0 (
    for /f "tokens=*" %%i in ('nvidia-smi --query-gpu=name,memory.total,driver_version --format=csv,noheader') do (
        echo   [PASS] Detected GPU: %%i
    )
    echo   [TIP] 6GB-8GB VRAM users: set compute_type=int8_float16 or use turbo/medium model to avoid OOM.
) else (
    echo   [WARN] No NVIDIA GPU detected. CPU transcription works but is significantly slower than GPU.
)
echo.

echo [3/5] Checking FFmpeg binary...
if exist "%ROOT_DIR%\ffmpeg_bin\ffmpeg.exe" (
    echo   [PASS] Embedded FFmpeg found: %ROOT_DIR%\ffmpeg_bin\ffmpeg.exe
) else (
    where ffmpeg >nul 2>&1
    if %errorlevel%==0 (
        echo   [PASS] System FFmpeg detected in PATH.
    ) else (
        echo   [WARN] FFmpeg not found in ffmpeg_bin\ or system PATH. Extract full portable package before running.
    )
)
echo.

echo [4/5] Checking Python interpreter (3.10 - 3.12 recommended)...
if exist "%ROOT_DIR%\python_embed\python.exe" (
    for /f "tokens=*" %%v in ('"%ROOT_DIR%\python_embed\python.exe" --version 2^>^&1') do (
        echo   [PASS] Embedded Python found: %%v
    )
) else (
    where python >nul 2>&1
    if %errorlevel%==0 (
        for /f "tokens=*" %%v in ('python --version 2^>^&1') do (
            echo   [INFO] System Python found: %%v
        )
    ) else (
        echo   [WARN] No embedded or system Python found. Extract the full portable archive first.
    )
)
echo.

echo [5/5] Checking free disk space on current drive (>= 30 GB recommended)...
powershell -NoProfile -Command "$d = (Get-Item $env:CUR_DIR).PSDrive; $freeGB = [math]::Round($d.Free / 1GB, 2); if ($freeGB -lt 30) { Write-Host ('  [WARN] Free space: ' + $freeGB + ' GB (recommend >= 30 GB SSD)') -ForegroundColor Yellow } else { Write-Host ('  [PASS] Free space: ' + $freeGB + ' GB') -ForegroundColor Green }"
echo.

echo ============================================================
echo   Check finished. Next step: run start_webui.bat
echo ============================================================
pause
