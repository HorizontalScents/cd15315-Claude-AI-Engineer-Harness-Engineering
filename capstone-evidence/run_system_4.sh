#!/bin/bash
# Run System 4: Multi-Shift Quality Monitoring
# Usage: bash run_system_4.sh (NO API KEY NEEDED - uses recorded response)

REPO_ROOT="/workspaces/cd15315-Claude-AI-Engineer-Harness-Engineering"

echo "=================================================="
echo "SYSTEM 4: Multi-Shift Quality Monitoring"
echo "=================================================="
echo ""
echo "Note: This system uses recorded responses (no API calls needed)"
echo ""
echo "Step 1: Running pytest"
echo ""

cd "$REPO_ROOT/Build a Multi-Shift Quality Monitoring System with Claude Orchestration/04-fork-scratchpad/solution"
source .venv/bin/activate
pytest tests/ -v

echo ""
echo "Step 2: Initializing warm store"
echo ""

python -c "import json; from pathlib import Path; from shift_monitor.warm import WarmStore; \
w=WarmStore(Path('data/warm.sqlite')); w.initialize(); \
w.insert_many(json.load(open('fixtures/defects.json')))"

echo "✓ Warm store initialized"
echo ""
echo "Step 3: Running shift analysis"
echo ""

python -m shift_monitor run-shift --shift C --warm-db data/warm.sqlite \
  --since 2026-04-01T00:00:00Z \
  --recorded-response fixtures/recorded_responses/shift_C_2026-04-30.json

echo ""
echo "✓ System 4 complete!"
echo ""
echo "Evidence collected in:"
echo "  - Shift output (printed above)"
echo "  - data/hot_state.json (state management)"
echo "  - data/shift_scratchpad.jsonl (shift record)"
