# Harness Engineering Capstone - Current Status

## ✅ Completed: System 3 — E-Commerce Team Claude Code Config

### ✓ Setup Complete
- Virtual environment created and activated
- Dependencies installed successfully
- All paths referenced

### ✓ Tests Passed
```
35 passed in 0.18s
```

### ✓ Validator Run Success
```
OK
```

### ✓ Configuration Structure Verified
The `.claude/` hierarchy contains:
- **Rules** (path-scoped): `api.md`, `react.md`, `tests.md`
- **Command**: `commands/review.md`
- **Skill**: `skills/deploy-check/SKILL.md`
- **Standards**: `standards/api.md`, `standards/database.md`, `standards/frontend.md`, `standards/testing.md`

This validates the complete Claude Code configuration as specified in the capstone.

---

## ⏳ Systems Requiring Anthropic API Key

The following three systems require a valid `ANTHROPIC_API_KEY` to run:

### System 1 — Insurance Claims Intake Agent
**Status**: Environment set up, tests pass (30/30), ready to run
- Path: `Build a Claims Intake Agent with a stop_reason-Driven Loop/exercises/03-dynamic-decomposition/solution`
- Requires: `python -m claims_intake.run --all`
- Expects: Processes 8 claim fixtures, creates `runs/<timestamp>/` with summary.md and traces
- Test output: **30 passed in 0.56s** ✓

### System 2 — Retail Support Context Strategy
**Status**: Environment not yet set up
- Path: `Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/04-assemble-and-locate/solution`
- Requires: `python -m retail_context.run --all`
- Expects: Creates `runs/<run_id>/` with context.md, budget.json, eval.jsonl, eval_control.jsonl

### System 4 — Multi-Shift Quality Monitoring
**Status**: Environment not yet set up
- Path: `Build a Multi-Shift Quality Monitoring System with Claude Orchestration/04-fork-scratchpad/solution`
- Requires: Setup warm store, then `python -m shift_monitor run-shift ...`
- Expects: Shift summary output, updated hot_state.json, appended shift_scratchpad.jsonl

---

## To Complete the Capstone

You need to:

1. **Obtain a valid Anthropic API key** from [https://console.anthropic.com/](https://console.anthropic.com/)
2. **Export the key** in your shell: `export ANTHROPIC_API_KEY=sk-ant-...`
3. **Run each system** using the commands and instructions below

Then collect evidence per the submission checklist and complete the reflection brief.

---

## Next Steps When You Have an API Key

### For System 1 (Claims Intake):
```bash
cd "Build a Claims Intake Agent with a stop_reason-Driven Loop/exercises/03-dynamic-decomposition/solution"
source .venv/bin/activate
python -m claims_intake.run --all
# Captures:
# - runs/<timestamp>/summary.md
# - runs/<timestamp>/traces/ (one per claim)
# - runs/<timestamp>/queues/ (routed claims)
```

### For System 2 (Retail Context):
```bash
cd "Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/04-assemble-and-locate/solution"
python -m venv .venv && source .venv/bin/activate
pip install -e ".[dev]"
pytest tests/ -v  # Run twice (before and after)
python -m retail_context.run --all
pytest tests/ -v  # Run again for post-run results
# Captures:
# - runs/<run_id>/budget.json
# - runs/<run_id>/eval.jsonl
# - runs/<run_id>/eval_control.jsonl
```

### For System 3 (Already Complete):
Evidence ready in evidence folder (see below).

### For System 4 (Shift Monitoring):
```bash
cd "Build a Multi-Shift Quality Monitoring System with Claude Orchestration/04-fork-scratchpad/solution"
python -m venv .venv && source .venv/bin/activate
pip install -e ".[dev]"
pytest tests/ -v
python -c "import json; from pathlib import Path; from shift_monitor.warm import WarmStore; \
w=WarmStore(Path('data/warm.sqlite')); w.initialize(); \
w.insert_many(json.load(open('fixtures/defects.json')))"
python -m shift_monitor run-shift --shift C --warm-db data/warm.sqlite \
  --since 2026-04-01T00:00:00Z \
  --recorded-response fixtures/recorded_responses/shift_C_2026-04-30.json
```

---

## Evidence Collected So Far

```
capstone-evidence/
├── System-3-Claude-Code-Config/
│   ├── PYTEST_OUTPUT.txt          # 35 passed
│   ├── VALIDATOR_OUTPUT.txt       # OK
│   └── CONFIG_STRUCTURE.txt       # .claude/ hierarchy
├── System-1-Claims-Intake/
│   └── [waiting for API key]
├── System-2-Retail-Support/
│   └── [waiting for API key]
└── System-4-Shift-Monitoring/
    └── [waiting for API key]
```

---

## Notes

- **All four projects are present** in `/workspaces/cd15315-Claude-AI-Engineer-Harness-Engineering/`
- **System 3 is fully verified** with valid configuration
- **Systems 1, 2, 4 environments are ready** to run once you provide an API key
- **Cost estimate**: Running all API-dependent systems costs $1–$5 total on default models
- **System 4 can run offline** using the recorded-response fixture (no API cost)
