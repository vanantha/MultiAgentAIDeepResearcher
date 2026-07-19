# 🚀 QUICKSTART — AI Deep Research Agent

**5-minute setup for hackathon judges!**

---

## Step 1: Clone & Setup (2 min)

```bash
mkdir research-agent && cd research-agent

# Copy these 3 files into the directory:
# - research_agent_enhanced.py
# - app.py
# - requirements.txt

pip install -r requirements.txt
```

---

## Step 2: Set API Key (30 sec)

```bash
export ANTHROPIC_API_KEY="sk-ant-YOUR-KEY-HERE"
```

Or create `.env`:
```
ANTHROPIC_API_KEY=sk-ant-YOUR-KEY-HERE
```

---

## Step 3: Run Backend (1 min)

```bash
python app.py
```

**Expected output:**
```
 ╔════════════════════════════════════════════════════════╗
 ║   Multi-Agent Deep Research System - API Server        ║
 ║   Research Agent API running on http://localhost:5000  ║
 ╚════════════════════════════════════════════════════════╝
```

---

## Step 4: Test the API (1 min)

**In a new terminal:**

```bash
curl -X POST http://localhost:5000/api/research \
  -F "question=How have LLM inference costs changed since 2023?"
```

**Or use the interactive UI** — copy-paste the React component into a `.html` file:

```html
<!-- Save as index.html and open in browser -->
<html>
<!-- Paste the React UI code from the artifact here -->
</html>
```

---

## Key Features to Demo

### ✅ Contradiction Detection
The system automatically flags conflicting claims across sources and reports them.

### ✅ Source Credibility Scoring
Shows which sources are academic (95% credible), news (85%), or user-uploaded (90%).

### ✅ Fact Checking Loop
Every finding is cross-validated. Claims show **✓ VERIFIED** or **? UNVERIFIED** badges.

### ✅ Adaptive Retrieval
If confidence is low, the system automatically retrieves more sources (multi-hop).

### ✅ Full Execution Trace
Shows every step: retrieval → analysis → fact-check → bias analysis → insights → report.

### ✅ Real LLM Orchestration
Every agent calls Claude API. Not stubbed. Not hardcoded. Real reasoning.

---

## Expected API Response

```json
{
  "status": "success",
  "stats": {
    "sources_count": 12,
    "findings_count": 8,
    "verified_count": 6,
    "hops": 2
  },
  "findings": [
    {
      "claim": "LLM inference costs decreased 40-60% since 2023",
      "supporting_source_ids": ["S1", "S3", "A2"],
      "verified": true,
      "confidence": 0.92,
      "evidence_strength": 0.88
    }
  ],
  "summary": "Analyzed 12 sources across 2 retrieval hops...",
  "report": "# Research Report: How have LLM inference costs changed since 2023?\n\n## Key Findings\n...",
  "trace": [
    {"node": "retriever", "hop": 1, "new_sources": 6},
    {"node": "critical_analysis", "findings": 4},
    {"node": "fact_checker", "verified_findings": 3},
    ...
  ]
}
```

---

## What Judges Will See

1. **Upload a research paper** → System ingests it (highest priority)
2. **Ask a question** → System decomposes into sub-questions
3. **Watch progress** → 6-step execution trace shows real work
4. **Read results** → Formatted report with cited findings
5. **Check stats** → See verification rate, hop count, contradiction count

---

## Customization (2 min)

### Use a Different LLM

Edit `research_agent_enhanced.py`:
```python
MODEL = "claude-opus-4-6"  # Change to sonnet-4-6, haiku-4-5, etc.
```

### Adjust Confidence Threshold

```python
needs_more = avg_conf < 0.65  # Increase to 0.75 for stricter evidence
```

### Add More Agents

Add a new node:
```python
def my_agent(state: ResearchState) -> dict:
    # Read from state, do something, return updates
    return {"new_field": "value"}

g.add_node("my_agent", my_agent)
g.add_edge("previous_node", "my_agent")
```

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `ANTHROPIC_API_KEY not set` | `export ANTHROPIC_API_KEY="sk-ant-..."` |
| Port 5000 already in use | `python app.py --port 5001` |
| JSON parse errors | Upgrade: `pip install --upgrade anthropic` |
| Slow first request | Claude model is cold-starting; normal |

---

## For Judges: What to Ask

**"How does it handle contradictions?"**  
→ Show the `contradictions` field in the report. The system detected where sources disagreed.

**"How do you know findings are true?"**  
→ Show the `verified: true` field and `evidence_strength: 0.88`. System cross-checked against all sources.

**"Can it use research papers?"**  
→ Upload a PDF in the UI. System treats it as highest-priority source.

**"How is this better than Google?"**  
→ It validates every claim, detects bias, flags contradictions, and synthesizes insights across sources. Google just returns links.

---

## Next-Level Features (Show These to Impress)

- ✅ **Multi-hop retrieval** — Adaptive loops based on confidence
- ✅ **Source credibility** — Domain-aware scoring
- ✅ **Bias detection** — Flags vendor affiliations, conflicts
- ✅ **Fact checking** — Cross-validates every claim
- ✅ **Execution tracing** — Full observability
- ✅ **PDF upload** — Process uploaded research papers
- ✅ **Real LLM** — Claude API calls in every agent (not stubs)

---

## Final Demo Flow (3 min)

```bash
# Terminal 1: Start backend
python app.py

# Terminal 2: Make a request
curl -X POST http://localhost:5000/api/research \
  -F "question=What are the latest advances in diffusion models?" \
  -F "files=@your_paper.pdf"

# Copy the response and show judges:
# 1. Stats (sources, findings, verification rate)
# 2. A few findings with ✓ VERIFIED badges
# 3. The execution trace showing all 6 agent steps
# 4. The contradiction detection in action
```

---

**You're ready to wow the judges!** 🎉

Ask in chat if you need help with anything.
