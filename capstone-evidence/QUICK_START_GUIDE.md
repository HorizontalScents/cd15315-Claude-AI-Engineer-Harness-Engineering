# Quick Start Guide - Harness Engineering Capstone Completion

## Current Status Summary

### ✅ System 3 — Claude Code Configuration  
**Status**: FULLY COMPLETE ✓
- Pytest: 35 passed
- Validator: OK
- Evidence collected and ready for submission

### ⏳ Systems 1, 2, 4 — Waiting for API Key
- **System 1** (Claims Intake): Tests pass ✓, awaiting `python -m claims_intake.run --all`
- **System 2** (Retail Context): Not yet set up
- **System 4** (Shift Monitoring): Not yet set up

---

## What You Need to Do

### Step 1: Get Your API Key
1. Go to [https://console.anthropic.com/](https://console.anthropic.com/)
2. Navigate to API Keys section
3. Create or copy your API key (format: `sk-ant-...`)
4. Keep it safe and don't share it

### Step 2: Set the API Key in Your Terminal
```bash
export ANTHROPIC_API_KEY=sk-ant-YOUR-KEY-HERE
```

Verify it's set:
```bash
echo $ANTHROPIC_API_KEY  # Should print your key
```

### Step 3: Run Each System

**Run these commands from the course repository root** (where you have all 4 project folders):

```bash
# Navigate to course repo
cd /workspaces/cd15315-Claude-AI-Engineer-Harness-Engineering
```

#### System 1 — Insurance Claims Intake Agent
```bash
cd "Build a Claims Intake Agent with a stop_reason-Driven Loop/exercises/03-dynamic-decomposition/solution"
source .venv/bin/activate  # Already set up
python -m claims_intake.run --all
```

**Expected output**: 
- Directory: `runs/20261221_HHMMSS/`
- Files: `summary.md`, `traces/`, `queues/`, `escalations.jsonl`

**Capture for submission**:
- Screenshot or paste: `summary.md` table
- One trace file (e.g., `traces/claim_01_kitchen_fire.jsonl`)
- Pytest output (already saved)

---

#### System 2 — Retail Support Context Strategy
```bash
cd "Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/04-assemble-and-locate/solution"
python -m venv .venv && source .venv/bin/activate
pip install -e ".[dev]"
pytest tests/ -v  # Run 1 - before run artifacts
python -m retail_context.run --all
pytest tests/ -v  # Run 2 - after run artifacts (save this output)
```

**Expected output**:
- Directory: `runs/[run_id]/`
- Files: `context.md`, `budget.json`, `eval.jsonl`, `eval_control.jsonl`

**Capture for submission**:
- Screenshot: `budget.json` (shows token counts and reduction %)
- JSON files: `eval.jsonl`, `eval_control.jsonl`
- Pre-run and post-run pytest outputs

---

#### System 3 — E-Commerce Claude Code Config
✅ **ALREADY COMPLETE** — See `System-3-Claude-Code-Config/` folder

No additional work needed; evidence is ready.

---

#### System 4 — Multi-Shift Quality Monitoring
```bash
cd "Build a Multi-Shift Quality Monitoring System with Claude Orchestration/04-fork-scratchpad/solution"
python -m venv .venv && source .venv/bin/activate
pip install -e ".[dev]"
pytest tests/ -v  # Expect 33 passed

# Initialize the warm store
python -c "import json; from pathlib import Path; from shift_monitor.warm import WarmStore; \
w=WarmStore(Path('data/warm.sqlite')); w.initialize(); \
w.insert_many(json.load(open('fixtures/defects.json')))"

# Run the shift (uses recorded response - no additional API cost)
python -m shift_monitor run-shift --shift C --warm-db data/warm.sqlite \
  --since 2026-04-01T00:00:00Z \
  --recorded-response fixtures/recorded_responses/shift_C_2026-04-30.json
```

**Expected output**: Shift summary printed to console, files updated in `data/`

**Capture for submission**:
- Screenshot: Shift output summary
- File size: `data/hot_state.json` (note the bytes)
- Pytest output

---

### Step 4: Collect Evidence

Create these folders in your evidence collection:
```
capstone-submission/
├── System-1-Claims-Intake/
│   ├── PYTEST_OUTPUT.txt
│   ├── summary.md
│   └── traces/claim_01_kitchen_fire.jsonl
├── System-2-Retail-Support/
│   ├── PYTEST_OUTPUT_BEFORE.txt
│   ├── PYTEST_OUTPUT_AFTER.txt
│   ├── budget.json
│   ├── eval.jsonl
│   └── eval_control.jsonl
├── System-3-Claude-Code-Config/
│   ├── PYTEST_OUTPUT.txt
│   ├── VALIDATOR_OUTPUT.txt
│   └── CONFIG_STRUCTURE.txt
├── System-4-Shift-Monitoring/
│   ├── PYTEST_OUTPUT.txt
│   ├── shift_output.txt
│   └── hot_state_info.txt
└── reflection-brief-template.md  (completed)
```

---

### Step 5: Complete the Reflection Brief

Open: `Project-Harness Engineering with Claude and Claude Code/reflection-brief-template.md`

For each system, write your analysis and **cite your evidence files**. Example:
> "In System 1 (Claims Intake), the agentic loop uses tool calls and stop_reason to route claims dynamically. As shown in `System-1-Claims-Intake/traces/claim_01_kitchen_fire.jsonl`, turn 1 stops with `stop_reason: tool_use`, indicating the agent called the determination tool..."

---

### Step 6: Create Submission ZIP

Package everything:
```bash
zip -r capstone-submission.zip capstone-submission/
```

**Checklist before uploading** (from SUBMISSION_CHECKLIST.md):
- [ ] Do you see 4 evidence folders + reflection brief at ZIP top level (no wrapper)?
- [ ] Can you cite a specific line/count from your evidence for each system?
- [ ] Did you complete the brief in your own words?

---

## Troubleshooting

### "ANTHROPIC_API_KEY is not set"
Make sure you exported it:
```bash
export ANTHROPIC_API_KEY=sk-ant-...
# In the SAME terminal session, run the system commands
```

### "invalid x-api-key" or 401 error
Your API key is incorrect or expired. Check:
- Is it in the right format? (should start with `sk-ant-`)
- Did you copy it correctly? (no extra spaces)
- Is it still active in your Anthropic console?

### Tests fail or systems don't run
Run the setup commands again in a fresh terminal:
```bash
python -m venv .venv && source .venv/bin/activate
pip install -e ".[dev]"
pytest tests/ -v
```

---

## Need Help?

Refer to the original README in `Project-Harness Engineering with Claude and Claude Code/README.md` for detailed system descriptions.

---

## Estimated Costs & Time

| System | Setup | Run Time | API Cost | Notes |
|--------|-------|----------|----------|-------|
| System 1 | 5 min | 2-3 min | ~$1-2 | 8 claims processed |
| System 2 | 10 min | 3-5 min | ~$0.5-1 | 6 evals + control |
| System 3 | 5 min | <1 min | $0 | Validator only |
| System 4 | 5 min | 1 min | $0 | Recorded response |
| **Total** | **25 min** | **6-10 min** | **~$1-5** | First run per system |

---

**You're almost there!** Once you have an API key, you can complete all systems in under 30 minutes total.
