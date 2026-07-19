@echo off
REM Multi-Agent AI Deep Research System - Windows Setup Script

cls
echo.
echo ╔════════════════════════════════════════════════════════╗
echo ║   Multi-Agent AI Deep Research System - Setup          ║
echo ║                                                        ║
echo ║   🔬 Research Assistant with LLM Orchestration         ║
echo ╚════════════════════════════════════════════════════════╝
echo.

REM Check Python
echo [1/5] Checking Python version...
python --version >nul 2>&1
if errorlevel 1 (
    color 0C
    echo ❌ Python not found. Please install Python 3.10+ from python.org
    color 07
    pause
    exit /b 1
)

python --version
echo ✓ Python found
echo.

REM Create virtual environment
echo [2/5] Creating virtual environment...
if not exist venv (
    python -m venv venv
    echo ✓ Virtual environment created
) else (
    echo ✓ Virtual environment already exists
)
echo.

REM Activate venv and install dependencies
echo [3/5] Installing dependencies...
call venv\Scripts\activate.bat
pip install --upgrade pip >nul 2>&1
pip install -r requirements.txt
echo ✓ Dependencies installed
echo.

REM Copy .env file
echo [4/5] Setting up environment file...
if not exist .env (
    copy .env.example .env
    color 0E
    echo ⚠️  Created .env file - please edit and add your ANTHROPIC_API_KEY
    echo    Open .env in your text editor and add your key
    color 07
) else (
    echo ✓ .env file already exists
)
echo.

REM Verify setup
echo [5/5] Verifying setup...
python -c "import anthropic, langgraph, flask" >nul 2>&1
if errorlevel 1 (
    color 0C
    echo ❌ Some dependencies missing
    color 07
    pause
    exit /b 1
)
echo ✓ All dependencies verified
echo.

cls
echo.
echo ╔════════════════════════════════════════════════════════╗
echo ║   ✅ Setup Complete!                                   ║
echo ╚════════════════════════════════════════════════════════╝
echo.

echo Next steps:
echo.
echo 1️⃣  Edit your API key:
echo    Open .env in Notepad and add your ANTHROPIC_API_KEY
echo.
echo 2️⃣  Start the backend server:
echo    python app.py
echo.
echo 3️⃣  Test the API (open new Command Prompt):
echo    curl -X POST http://localhost:5000/api/research -F "question=Your question"
echo.
echo 4️⃣  Open the UI:
echo    Open ui.html in your web browser
echo.
echo 📖 Read QUICKSTART.md for a 5-minute demo guide
echo.
pause
