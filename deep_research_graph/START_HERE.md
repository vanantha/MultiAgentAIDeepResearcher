# 🚀 START HERE — Complete Setup Guide

Welcome to the **Multi-Agent AI Deep Research System**! This guide will get you up and running in **5 minutes**.

---

## 📁 Files You Received

```

├── research_agent_enhanced.py  ← Core research agent (State Graph / 7 Agents)
├── app.py                      ← Native Asynchronous Flask API server
├── ui.html                     ← Browser-based UI (open directly)
├── requirements.txt            ← Python dependencies (with flask[async])
├── .env.example                ← Copy to .env and add your OpenRouter API key
├── setup.sh                    ← Auto-setup script (Mac/Linux)
├── setup.bat                   ← Auto-setup script (Windows)
├── README.md                   ← Full documentation
├── QUICKSTART.md               ← 5-minute demo guide
└── START_HERE.md               ← This file
```

---

## ⚡ Quick Start (Choose Your OS)

### **Mac / Linux (Auto Setup)**

```bash
# 1. Make setup script executable
chmod +x setup.sh

# 2. Run setup
./setup.sh

# 3. Add your API key
nano .env

# 4. Start the server
python app.py

# 5. Open the UI (in another terminal)
open ui.html
# OR
firefox ui.html
```

### **Windows (Auto Setup)**

```bash
# 1. Run setup
setup.bat

# 2. Add your API key
# Edit .env file in your text editor (Notepad, VS Code, etc.)

# 3. Start the server
python app.py

# 4. Open the UI
# Double-click ui.html to open in your browser
```

### **Manual Setup (Any OS)**

```bash
# 1. Create virtual environment
python3 -m venv venv
source venv/bin/activate          # Mac/Linux
# OR
venv\Scripts\activate.bat          # Windows

# 2. Install dependencies
pip install -r requirements.txt

# 3. Setup .env file
cp .env.example .env               # Mac/Linux
# OR
copy .env.example .env             # Windows

# Then edit .env and add your API key:
# ANTHROPIC_API_KEY=sk-ant-YOUR_KEY_HERE

# 4. Run the server
python app.py

# 5. Open ui.html in your browser
```

---

## 🔑 Get Your API Key

	1.	Go to OpenRouter.ai
	2.	Sign in and ensure your account has usage credits (adding just a small balance clears default free-tier limits).
	3.	Navigate to Keys under your account settings panel.
	4.	Click Create Key.
	5.	Copy the key (it starts with sk-or-v1-).
	6.	Paste it into your .env file using the standard OpenAI environment variable hook:

```env
OPEN_API_KEY=sk-ant-YOUR_KEY_HERE
```

---

## ✅ Verify It's Working

**Terminal 1 — Run the backend:**
```bash
python app.py
```

You should see:
```
╔════════════════════════════════════════════════════════╗
║   Multi-Agent Deep Research System - API Server        ║
║   Research Agent API running on http://127.0.0.1:5000  ║
╚════════════════════════════════════════════════════════╝
```

Terminal 2 — Verify the endpoints manually:
curl -X POST [http://127.0.0.1:5000/api/research]
(http://127.0.0.1:5000/api/research) \
  -F "question=What is quantum computing?"

## Browser — Run the Application Interface:
	1.	Open ui.html in your web browser.
	2.	Enter a research topic or question.
	3.	Click Start Research.
	4.	Watch your backend terminal print live agent telemetry interceptors (📡 [1/6 RETRIEVER AGENT], etc.) in real time.

## 🎯 Using the System
## From the Browser UI (Easiest)
	1.	Ask a Question
•	Type: "How have LLM inference costs changed since 2023?"
	2.	Upload Papers (Optional)
•	Drag & drop text or PDF files (.txt, .md, .pdf).
•	The backend includes robust structural fallback parsing to handle variations in browser multi-part uploads seamlessly.
	3.	Watch the Agent Progress
•	The UI maps out the 6-stage LangGraph execution sequence:
•	🔍 Retrieve: Multi-hop lookup across web resources, academic repositories, and uploaded files.
•	📊 Analyze: Extract foundational claims and calculate confidence matrix limits.
•	✓ Validate: Run target statements through the Fact Checker engine gate.
•	🔍 Detect Bias: Assess source domains for potential corporate/academic slant.
•	💡 Generate Insights: Synthesize long-context hypotheses and document research gaps.
•	📄 Build Report: Compile the raw metadata indices into a structured report.
	4.	Read Results
•	View your detailed report complete with markdown tables, formatting, and ✓ VERIFIED badges.

## From Command Line (Power Users)
curl -X POST [http://127.0.0.1:5000/api/research](http://127.0.0.1:5000/api/research) \
  -F "question=Your research question here" \
  -F "files=@paper1.pdf" \
  -F "files=@paper2.txt"

## Response includes:
•	report_md — Formatted markdown report string.
•	findings — Array of claims paired with verification status indicators.
•	stats — Core telemetry tracking: sources evaluated, findings, verification rate, and hops.
•	trace — Full graph node execution history.
From Python (Developers)
from research_agent_enhanced import run_research
import asyncio

papers = [
    {"title": "My Paper.txt", "content": "..."}
]

result = asyncio.run(run_research(
    "Your research question",
    uploaded_papers=papers
))

print(result["report_md"])

## 🔧 Configuration
Adjust Model & Retrieval Behavior
Open research_agent_enhanced.py to change parameters:
# Maximum number of iterative search loops before forcing summary compilation
MAX_HOPS = 3  

# Unified model routing slug catalog matched to OpenRouter's index
MODEL = "openai/gpt-4o"  # Alternative choices: "google/gemini-2.5-pro", "anthropic/claude-3.5-sonnet"

# Confidence threshold for routing back into search iterations
needs_more = avg_conf < 0.65  # Lower = faster processing, Higher = stricter retrieval

## Change Upload Folder
Edit app.py:
UPLOAD_FOLDER = 'uploads'  # Change to your preferred server path

## 🐛 Troubleshooting
## Common Issue	Immediate Solution
RuntimeError: Install Flask with the 'async' extra...	Run pip install asgiref "flask[async]" inside your active virtual environment.
NameError: name 'os' is not defined	Ensure import os is added to the top headers of your script files.
Error code: 429 - insufficient_quota	Your OpenRouter account requires credits. Top up your balance page on the platform dashboard.
Port 5000 already in use	Change the port binding address inside app.py: app.run(port=5001)
ModuleNotFoundError: No module named 'research_agent_enhanced'	Make sure your command terminal path is set exactly inside the directory folder containing app.py.

## 📊 What the System Does
## The 7 Agents Running on LangGraph
	1.	Retriever — Dynamically breaks down questions and pulls across files, academic profiles, and web data.
	2.	Critical Analyzer — Extracts structural claims and highlights direct source contradictions.
	3.	Fact Checker — Serves as a validation gate, cross-verifying claims directly against primary content.
	4.	Bias Analyzer — Inspects metadata to flag institutional slants and conflicts of interest.
	5.	Insight Generator — Evaluates verified trends, proposals, and highlights market knowledge gaps.
	6.	Report Builder — Assembles all variables cleanly into a structured Markdown document layout.
	7.	Loop Controller — A conditional edge evaluator checking confidence metrics to step back into retrieval hops.

## Key Features
✅ Real LLM Reasoners — Every agent maps operational intents via an active OpenRouter API connection.
✅ Contradiction Detection — Cross-examines conflicting arguments dynamically.
✅ Fact Checking Validation — Validates claims with clear confidence rating outputs.
✅ Asynchronous Stack — Flask runtime combined with ainvoke structures ensures non-blocking parallel execution loops.
🎓 Learning Resources
•	README.md — Detailed architectural deep dives.
•	QUICKSTART.md — 5-minute sandbox test patterns.
•	LangGraph Documentation
•	OpenRouter Catalog
🚀 Deployment (For Judges)
The system is completely decoupled and designed to deploy natively using standard environment variables:
Docker Containerization:
docker build -t deep-research-agent .
docker run -e OPENAI_API_KEY=sk-or-v1-... -p 5000:5000 deep-research-agent

## 🎉 Ready to Go!
You are now running a production-grade multi-agent research workflow utilizing cyclic graph state machines. Time to impress the hackathon judges! 🚀