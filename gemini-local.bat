@echo off
title Gemini CLI - 100%% Offline with Ollama (qwen3.6)
color 0A

echo ============================================
echo   GEMINI CLI - OFFLINE LOCAL SETUP
echo   Using Ollama + qwen3.6
echo ============================================
echo.

:: Set environment variables for this session
set GOOGLE_GEMINI_BASE_URL=http://localhost:4000
set GEMINI_API_KEY=sk-dummy-key

:: Check if Ollama is running
echo [1/4] Checking Ollama...
curl -s --max-time 2 http://localhost:11434/api/tags >nul 2>&1
if errorlevel 1 (
    echo       Starting Ollama...
    start "" ollama serve
    timeout /t 4 /nobreak >nul
    echo       Ollama started.
) else (
    echo       Ollama already running.
)

:: Check if qwen3.6 is installed
echo [2/4] Checking qwen3.6 model...
ollama list | findstr /C:"qwen3.6" >nul 2>&1
if errorlevel 1 (
    echo       qwen3.6 not found! Downloading (23GB)...
    ollama pull qwen3.6:latest
    echo       Download complete.
) else (
    echo       qwen3.6 found.
)

:: Check if LiteLLM is installed
echo [3/4] Checking LiteLLM...
python -c "import litellm" >nul 2>&1
if errorlevel 1 (
    echo       Installing LiteLLM...
    pip install litellm -q
    echo       LiteLLM installed.
) else (
    echo       LiteLLM found.
)

:: Kill any existing proxy on port 4000
echo [4/4] Starting proxy...
curl -s --max-time 2 http://localhost:4000/health >nul 2>&1
if not errorlevel 1 (
    echo       Proxy already running.
    goto :start
)

:: Start LiteLLM proxy
start "" /B python -m litellm --config "%~dp0litellm_config.yaml" --port 4000
echo       Waiting for proxy to start...

:: Wait for proxy
set /a count=0
:waitloop
timeout /t 1 /nobreak >nul
set /a count+=1
curl -s --max-time 2 http://localhost:4000/health >nul 2>&1
if errorlevel 1 (
    if %count% lss 15 goto :waitloop
    echo       ERROR: Proxy failed to start!
    echo       Check: %~dp0litellm.log
    pause
    exit /b 1
)
echo       Proxy ready on port 4000.

:start
echo.
echo ============================================
echo   READY! Starting Gemini CLI...
echo   Model: qwen3.6 (23GB local)
echo   All responses stay on your machine
echo ============================================
echo.

:: Launch Gemini CLI
gemini --sandbox=false

:: If gemini command not found, try npx
if errorlevel 1 (
    echo Trying with npx...
    npx @google/gemini-cli
)

pause
