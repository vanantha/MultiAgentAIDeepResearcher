"""
Flask API server for Multi-Agent Deep Research System
Serves the enhanced LangGraph research agent as REST endpoints
"""

from flask import Flask, request, jsonify
from flask_cors import CORS
import json
import os
from dotenv import load_dotenv
from research_agent_enhanced import run_research
import asyncio
from werkzeug.utils import secure_filename

app = Flask(__name__)
# Upgraded CORS to explicitly handle cross-origin routing cleanly
CORS(app, resources={r"/api/*": {"origins": "*"}})

# Configuration
UPLOAD_FOLDER = 'uploads'
ALLOWED_EXTENSIONS = {'txt', 'pdf', 'md'}
MAX_CONTENT_LENGTH = 16 * 1024 * 1024  # 16MB max

os.makedirs(UPLOAD_FOLDER, exist_ok=True)
app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER

load_dotenv()

def allowed_file(filename):
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS


def extract_text_from_file(filepath, filename):
    """Extract text from uploaded file."""
    try:
        if filename.lower().endswith('.txt') or filename.lower().endswith('.md'):
            with open(filepath, 'r', encoding='utf-8') as f:
                return f.read()
        elif filename.lower().endswith('.pdf'):
            try:
                from pypdf import PdfReader
                reader = PdfReader(filepath)
                text = ""
                for page in reader.pages:
                    text += page.extract_text()
                return text
            except ImportError:
                return "[PDF parsing requires pypdf - install with: pip install pypdf]"
    except Exception as e:
        return f"[Error reading file: {str(e)}]"


@app.route('/api/health', methods=['GET'])
def health():
    """Health check endpoint."""
    return jsonify({"status": "ok", "service": "Research Agent API"})


@app.route('/api/research', methods=['POST'])
async def start_research():
    """
    Start a research query asynchronously.
    Supports optional file attachments via multipart form-data.
    """
    try:
        data = request.form.to_dict()
        question = data.get('question', '')
        
        if not question:
            return jsonify({"error": "Missing research question"}), 400

        # Process uploaded files with structural fallback mechanisms
        uploaded_papers = []
        file_targets = []
        
        # Check both explicit 'files' key and any general fields packed by the browser
        if 'files' in request.files:
            file_targets = request.files.getlist('files')
        elif request.files:
            for key in request.files:
                file_targets.extend(request.files.getlist(key))

        for file in file_targets:
            if file and file.filename and allowed_file(file.filename):
                filename = secure_filename(file.filename)
                filepath = os.path.join(app.config['UPLOAD_FOLDER'], filename)
                file.save(filepath)
                
                # Extract text content
                content = extract_text_from_file(filepath, filename)
                print(f"📄 [FILE INGESTION] successfully extracted {len(content)} chars from '{filename}'")
                
                uploaded_papers.append({
                    "title": filename,
                    "content": content,
                    "source": "uploaded"
                })

        # Natively await the graph pipeline execution without thread blocks
        result = await run_research(question, uploaded_papers)

        return jsonify({
            "status": "success",
            "question": question,
            "report": result.get("report_md", ""),
            "summary": result.get("executive_summary", ""),
            "stats": {
                "sources_count": len(result.get("sources", [])),
                "findings_count": len(result.get("findings", [])),
                "verified_count": sum(1 for f in result.get("findings", []) if f.get("verified")),
                "hops": result.get("hop", 1),
            },
            "findings": result.get("findings", []),
            "trace": result.get("history", []),
        })

    except Exception as e:
        import traceback
        print(f"❌ [SERVER EXCEPTION]: {str(e)}")
        traceback.print_exc()
        return jsonify({"error": str(e), "status": "failed"}), 500


@app.route('/api/research/stream', methods=['POST'])
def stream_research():
    """
    Stream research results placeholder.
    """
    return jsonify({"note": "Use regular /api/research endpoint. WebSocket streaming coming soon."}), 200


if __name__ == '__main__':
    print("""
    ╔════════════════════════════════════════════════════════╗
    ║   Multi-Agent Deep Research System - API Server        ║
    ║   Research Agent API running on http://localhost:5000  ║
    ║                                                        ║
    ║   Endpoints:                                           ║
    ║   - GET  /api/health                                  ║
    ║   - POST /api/research                                ║
    ╚════════════════════════════════════════════════════════╝
    """)
    app.run(debug=True, port=5000, threaded=True)