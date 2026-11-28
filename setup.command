#!/bin/bash
# Sets up the Python environment for the MCP course. Double-click to run.
cd "$(dirname "$0")"
exec > >(tee setup.log) 2>&1
PY=""
for p in python3.13 python3.12 python3.11 python3.10 python3; do
  if command -v "$p" >/dev/null 2>&1 && "$p" -c 'import sys; sys.exit(0 if sys.version_info >= (3,10) else 1)'; then PY="$p"; break; fi
done
if [ -z "$PY" ]; then
  echo "ERROR: Python 3.10 or newer is needed. Install it from python.org, then run this again."
  read -p "Press Enter to close"; exit 1
fi
echo "Using $PY ($($PY --version))"
"$PY" -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
python -m ipykernel install --user --name mcp-course --display-name "MCP course (.venv)"
python -c "import anthropic, arxiv, dotenv, mcp, nest_asyncio; print('All packages OK')"
echo "SETUP FINISHED"
read -p "Press Enter to close"
