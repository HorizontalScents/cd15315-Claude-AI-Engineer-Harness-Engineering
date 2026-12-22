#!/bin/bash
# Harness Engineering Capstone - Run All Systems
# Usage: bash RUN_ALL_SYSTEMS.sh "sk-ant-YOUR-API-KEY-HERE"

set -e

API_KEY="${1:?Error: Please provide API key as argument. Usage: bash RUN_ALL_SYSTEMS.sh 'sk-ant-...'}"

export ANTHROPIC_API_KEY="$API_KEY"
REPO_ROOT="/workspaces/cd15315-Claude-AI-Engineer-Harness-Engineering"

echo "=================================================="
echo "HARNESS ENGINEERING CAPSTONE - RUNNING ALL SYSTEMS"
echo "=================================================="
echo ""

# System 1: Claims Intake
echo "▶ SYSTEM 1: Insurance Claims Intake Agent"
echo "  Running: python -m claims_intake.run --all"
echo ""
cd "$REPO_ROOT/Build a Claims Intake Agent with a stop_reason-Driven Loop/exercises/03-dynamic-decomposition/solution"
source .venv/bin/activate
python -m claims_intake.run --all
echo "✓ System 1 complete"
echo ""

# System 2: Retail Context
echo "▶ SYSTEM 2: Retail Support Context Strategy"
echo "  Running: pytest + python -m retail_context.run --all + pytest"
echo ""
cd "$REPO_ROOT/Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/04-assemble-and-locate/solution"
source .venv/bin/activate
pytest tests/ -v
python -m retail_context.run --all
pytest tests/ -v
echo "✓ System 2 complete"
echo ""

# System 4: Shift Monitor
echo "▶ SYSTEM 4: Multi-Shift Quality Monitoring"
echo "  Running: pytest + initialize warm store + run shift"
echo ""
cd "$REPO_ROOT/Build a Multi-Shift Quality Monitoring System with Claude Orchestration/04-fork-scratchpad/solution"
source .venv/bin/activate
pytest tests/ -v
python -c "import json; from pathlib import Path; from shift_monitor.warm import WarmStore; \
w=WarmStore(Path('data/warm.sqlite')); w.initialize(); \
w.insert_many(json.load(open('fixtures/defects.json')))"
python -m shift_monitor run-shift --shift C --warm-db data/warm.sqlite \
  --since 2026-04-01T00:00:00Z \
  --recorded-response fixtures/recorded_responses/shift_C_2026-04-30.json
echo "✓ System 4 complete"
echo ""

echo "=================================================="
echo "ALL SYSTEMS COMPLETE!"
echo "=================================================="
