@echo off
chcp 65001 >nul
setlocal

set "ROOT_DIR=%~dp0.."
set "PY_BIN=%ROOT_DIR%\python_embed\python.exe"
if not exist "%PY_BIN%" set "PY_BIN=python"

rem --- Inject embedded FFmpeg + Domestic Mirrors ---
if exist "%ROOT_DIR%\ffmpeg_bin" set "PATH=%ROOT_DIR%\ffmpeg_bin;%PATH%"
set "HF_ENDPOINT=https://hf-mirror.com"
set "MODELSCOPE_CACHE=%ROOT_DIR%\models_asr"
set "PIP_INDEX_URL=https://mirrors.aliyun.com/pypi/simple/"

if not exist "%ROOT_DIR%\models_asr" mkdir "%ROOT_DIR%\models_asr"
if not exist "%ROOT_DIR%\output" mkdir "%ROOT_DIR%\output"

echo ============================================================
echo   OpenPack-CN SubFlow-OneClick - Subtitle & VideoLingo Launcher
echo ============================================================
echo   Python  : %PY_BIN%
echo   Models  : %MODELSCOPE_CACHE%
echo   Output  : %ROOT_DIR%\output
echo ============================================================
echo.
echo [1] Launch VideoLingo Streamlit WebUI (browser interface on :8501)
echo [2] Quick Offline ASR (drag & drop local audio/video for Faster-Whisper SRT)
echo.
set /p "MODE=Choose mode (1 or 2, default 1): "
if "%MODE%"=="" set "MODE=1"

if "%MODE%"=="1" (
    if exist "%ROOT_DIR%\VideoLingo\st.py" (
        cd /d "%ROOT_DIR%\VideoLingo"
        "%PY_BIN%" -m streamlit run st.py --server.port 8501
    ) else (
        echo [INFO] Launching Streamlit WebUI from current root...
        cd /d "%ROOT_DIR%"
        "%PY_BIN%" -m streamlit run st.py --server.port 8501
    )
    pause
    exit /b %errorlevel%
)

set /p "MEDIA_IN=Drag audio/video file here and press Enter: "
set "CLEAN_IN=%MEDIA_IN:"=%"
if not exist "%CLEAN_IN%" (
    echo [ERROR] File not found: %CLEAN_IN%
    pause
    exit /b 1
)

echo Running Faster-Whisper offline transcription (int8_float16)...
"%PY_BIN%" -c "from faster_whisper import WhisperModel; m = WhisperModel('large-v3-turbo', device='auto', compute_type='int8_float16', download_root=r'%ROOT_DIR%\models_asr'); segs, info = m.transcribe(r'%CLEAN_IN%', vad_filter=True); out = open(r'%ROOT_DIR%\output\transcript.srt', 'w', encoding='utf-8'); [out.write(f'{i}\n{int(s.start//3600):02}:{int((s.start%3600)//60):02}:{s.start%60:06.3f} --> {int(s.end//3600):02}:{int((s.end%3600)//60):02}:{s.end%60:06.3f}\n{s.text.strip()}\n\n'.replace('.', ',')) for i, s in enumerate(segs, 1)]; out.close(); print('Done! Language:', info.language)"
echo Saved SRT to: %ROOT_DIR%\output\transcript.srt
pause
