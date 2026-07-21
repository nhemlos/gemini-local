# Gemini CLI - Offline Local Setup

## One-Click Start
Double-click `gemini-local.bat`

## What It Does
1. Starts Ollama (local model runner)
2. Loads qwen3.6 model (23GB)
3. Starts LiteLLM proxy
4. Launches Gemini CLI pointing to your local model

## Requirements
- Ollama installed (https://ollama.com/download)
- qwen3.6 model pulled (`ollama pull qwen3.6`)
- Python 3.10+ with litellm (`pip install litellm`)
- Gemini CLI installed (`npm install -g @google/gemini-cli`)

## First Time Setup
1. Install Ollama from https://ollama.com/download
2. Open terminal and run: `ollama pull qwen3.6`
3. Install litellm: `pip install litellm`
4. Double-click `gemini-local.bat`

## Files
- `gemini-local.bat` - One-click launcher
- `litellm_config.yaml` - Proxy configuration

## Troubleshooting
- If "gemini" command not found, install: `npm install -g @google/gemini-cli`
- If proxy fails, check `litellm.log` in this folder
- Model responses are slow due to 23GB model on CPU/GPU
