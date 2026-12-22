#!/bin/bash
# Run System 1: Insurance Claims Intake Agent
# Usage: bash run_system_1.sh "sk-ant-YOUR-API-KEY"

API_KEY="${1:?Error: Please provide API key. Usage: bash run_system_1.sh 'sk-ant-...'}"

export ANTHROPIC_API_KEY="$API_KEY"
REPO_ROOT="/workspaces/cd15315-Claude-AI-Engineer-Harness-Engineering"

echo "=================================================="
echo "SYSTEM 1: Insurance Claims Intake Agent"
echo "=================================================="
echo ""
echo "Running: python -m claims_intake.run --all"
echo "This will process 8 claim fixtures"
echo ""

cd "$REPO_ROOT/Build a Claims Intake Agent with a stop_reason-Driven Loop/exercises/03-dynamic-decomposition/solution"
source .venv/bin/activate
python -m claims_intake.run --all

echo ""
echo "✓ System 1 complete!"
echo ""
echo "Evidence collected in:"
echo "  - runs/<timestamp>/summary.md"
echo "  - runs/<timestamp>/traces/ (trace files)"
echo "  - runs/<timestamp>/queues/ (routed claims)"
