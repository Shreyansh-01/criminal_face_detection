@echo off
title 🚀 Face Recognition System Startup
echo.
echo 🚀 Starting Face Recognition System...
echo.

:: ============================
:: Check Node.js dependencies
:: ============================
if not exist node_modules (
    echo 📦 Installing Node.js dependencies...
    call npm install
    echo.
)

:: ============================
:: Activate Python venv
:: ============================
if not exist ".venv" (
    echo ❌ Virtual environment not found.
    echo Please create one using:
    echo python -m venv .venv
    pause
    exit /b
)

echo 🐍 Starting Flask API server...
call .venv\Scripts\activate
start cmd /k "python api_service.py"
echo ✅ API started in a new window.
echo.

echo ⏳ Waiting for API to initialize...
timeout /t 5 /nobreak >nul
echo.

echo 📱 Starting WhatsApp Bot...
start cmd /k "node whatsapp_bot.js"
echo ✅ WhatsApp Bot started in a new window.
echo.

echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo ✨ System is running!
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo 📍 API:        http://localhost:5000
echo 📱 WhatsApp:   Scan QR code in the bot window
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo Press Ctrl+C in the opened windows to stop services.
echo.

pause
