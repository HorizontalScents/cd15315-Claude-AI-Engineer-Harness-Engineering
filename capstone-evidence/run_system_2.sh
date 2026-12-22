#!/bin/bash
# Run System 2: Retail Support Context Strategy
# Usage: bash run_system_2.sh "sk-ant-YOUR-API-KEY"

API_KEY="${1:?Error: Please provide API key. Usage: bash run_system_2.sh 'sk-ant-...'}"

export ANTHROPIC_API_KEY="$API_KEY"
REPO_ROOT="/workspaces/cd15315-Claude-AI-Engineer-Harness-Engineering"

echo "=================================================="
echo "SYSTEM 2: Retail Support Context Strategy"
echo "=================================================="
echo ""
echo "Step 1: Running pytest (before run artifacts)"
echo ""

cd "$REPO_ROOT/Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/04-assemble-and-locate/solution"
source .venv/bin/activate
pytest tests/ -v

echo ""
echo "Step 2: Running retail_context.run --all"
echo "This will assemble context and run 6 evaluations"
echo ""

python -m retail_context.run --all

echo ""
echo "Step 3: Running pytest again (after run artifacts)"
echo ""

pytest tests/ -v

echo ""
echo "✓ System 2 complete!"
echo ""
echo "Evidence collected in:"
echo "  - runs/<run_id>/context.md (assembled context)"
echo "  - runs/<run_id>/budget.json (token accounting)"
echo "  - runs/<run_id>/eval.jsonl (evaluation questions)"
echo "  - runs/<run_id>/eval_control.jsonl (control case)"
