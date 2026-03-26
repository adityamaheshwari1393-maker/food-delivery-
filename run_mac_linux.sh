#!/bin/bash
# ─────────────────────────────────────────────────────────
# Smart Food Delivery Dashboard — Launch Script (Mac/Linux)
# ─────────────────────────────────────────────────────────

echo "======================================"
echo "  Food Delivery Validation Dashboard"
echo "======================================"

# Check Python
if ! command -v python3 &>/dev/null && ! command -v python &>/dev/null; then
    echo "ERROR: Python not found. Please install Python 3.8+ first."
    exit 1
fi

PY=$(command -v python3 || command -v python)
echo "Python: $PY"

# Install dependencies
echo ""
echo "Installing dependencies..."
$PY -m pip install -r requirements.txt --quiet

echo ""
echo "Launching dashboard..."
echo "Open your browser at: http://localhost:8501"
echo "Press Ctrl+C to stop."
echo ""
$PY -m streamlit run app.py --server.port 8501
