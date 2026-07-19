#!/bin/bash

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}"
echo "╔════════════════════════════════════════════════════════╗"
echo "║   Multi-Agent AI Deep Research System - Setup          ║"
echo "║                                                        ║"
echo "║   🔬 Research Assistant with LLM Orchestration         ║"
echo "╚════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# Check Python version
echo -e "${YELLOW}[1/5]${NC} Checking Python version..."
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}❌ Python 3 not found. Please install Python 3.10 or higher.${NC}"
    exit 1
fi

PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
echo -e "${GREEN}✓ Python $PYTHON_VERSION found${NC}"

# Create virtual environment
echo -e "${YELLOW}[2/5]${NC} Creating virtual environment..."
python3 -m venv venv
source venv/bin/activate
echo -e "${GREEN}✓ Virtual environment created${NC}"

# Install dependencies
echo -e "${YELLOW}[3/5]${NC} Installing dependencies..."
pip install --upgrade pip > /dev/null 2>&1
pip install -r requirements.txt
echo -e "${GREEN}✓ Dependencies installed${NC}"

# Create .env file
echo -e "${YELLOW}[4/5]${NC} Setting up environment file..."
if [ ! -f .env ]; then
    cp .env.example .env
    echo -e "${YELLOW}⚠️  Created .env file - please edit and add your ANTHROPIC_API_KEY${NC}"
    echo -e "${YELLOW}   Run: nano .env (or your preferred editor)${NC}"
else
    echo -e "${GREEN}✓ .env file already exists${NC}"
fi

# Verify setup
echo -e "${YELLOW}[5/5]${NC} Verifying setup..."
if python3 -c "import anthropic, langgraph, flask" 2>/dev/null; then
    echo -e "${GREEN}✓ All dependencies verified${NC}"
else
    echo -e "${RED}❌ Some dependencies missing${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}"
echo "╔════════════════════════════════════════════════════════╗"
echo "║   ✅ Setup Complete!                                   ║"
echo "╚════════════════════════════════════════════════════════╝"
echo -e "${NC}"

echo "Next steps:"
echo ""
echo "1️⃣  Edit your API key:"
echo "   nano .env"
echo "   (Add your ANTHROPIC_API_KEY)"
echo ""
echo "2️⃣  Start the backend server:"
echo "   python app.py"
echo ""
echo "3️⃣  Test the API (in another terminal):"
echo "   curl -X POST http://localhost:5000/api/research -F 'question=Your question here'"
echo ""
echo "4️⃣  Open the UI:"
echo "   Copy the React HTML component to a file and open in browser"
echo ""
echo "📖 Read QUICKSTART.md for a 5-minute demo guide"
echo ""
