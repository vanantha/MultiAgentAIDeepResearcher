# 🔬 Multi-Agent AI Deep Research System

A sophisticated, production-ready research assistant built with **LangGraph**, **OpenRouter / OpenAI SDK**, and modern web technologies. Demonstrates multi-hop retrieval, source validation, contradiction detection, and intelligent synthesis.

## 🎯 What It Does

The system orchestrates 7 specialized agents working in concert:

1. **Retriever Agent** — Decomposes questions into sub-queries; retrieves from web resources, academic papers, and user uploads
2. **Critical Analysis Agent** — Extracts claims, detects contradictions, flags ambiguous evidence
3. **Fact-Checker Agent** — Cross-validates findings against all sources with confidence scoring
4. **Bias Analyzer Agent** — Detects source bias, slant, and potential conflicts of interest
5. **Insight Generation Agent** — Proposes hypotheses and identifies emerging trends from validated findings
6. **Report Builder Agent** — Compiles structured, cited markdown reports with source credibility scores
7. **Multi-Hop Controller** — Decides whether to retrieve more evidence based on confidence thresholds

**Key Innovations:**
- ✅ Real LLM orchestration (OpenRouter / API engine calls in every agent)
- ✅ Contradiction detection across sources
- ✅ Source credibility scoring by domain type & citation count
- ✅ Uploaded research paper integration (PDF/TXT/MD with robust backend fallback parsing)
- ✅ Configurable retrieval loops with confidence thresholds
- ✅ Full execution tracing for observability

---

## 📋 Prerequisites

- **Python 3.10+** (Fully optimized for modern runtimes up to Python 3.14)
- **OpenRouter API Key** ([get one here](https://openrouter.ai/))

---

## 🚀 Quick Start

### 1. Clone & Install

```bash
# Create project directory
mkdir ai-deep-research && cd ai-deep-research

# Copy the files (or use these exact filenames):
# - research_agent_enhanced.py
# - app.py
# - requirements.txt (create below)

# Install Python dependencies
pip install -r requirements.txt

2. Set API Key
export OPENAI_API_KEY="sk-or-v1-..."

Or create a .env file:
OPENAI_API_KEY=sk-or-v1-YOUR_KEY_HERE

3. Run Backend
python app.py

You'll see:
    ╔════════════════════════════════════════════════════════╗
    ║   Multi-Agent Deep Research System - API Server        ║
    ║   Research Agent API running on http://localhost:5000  ║
    ║                                                        ║
    ║   Endpoints:                                           ║
    ║   - GET  /api/health                                   ║
    ║   - POST /api/research                                 ║
    ╚════════════════════════════════════════════════════════╝

4. Run Frontend
The embedded HTML frontend UI works immediately by opening ui.html directly in any web browser. To host it locally alongside the API backend server:
# Create a simple HTTP server using Python:
python -m http.server 3000

Then visit http://localhost:3000 to see the UI connected to the backend at http://localhost:5000.