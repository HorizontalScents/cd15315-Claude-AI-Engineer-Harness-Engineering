# How to Run the Capstone Systems

All systems have been pre-configured and are ready to run. This guide shows you how.

## ✅ What's Pre-Configured

- ✓ All virtual environments created
- ✓ All dependencies installed
- ✓ Run scripts provided for each system
- ✓ System 3 fully complete (ready to submit)

## 🚀 To Run All Systems at Once

```bash
cd /tmp/capstone-evidence
bash RUN_ALL_SYSTEMS.sh "sk-ant-YOUR-API-KEY-HERE"
```

**Replace** `YOUR-API-KEY-HERE` with your actual API key (the full key starting with sk-ant-)

**Expected time:** ~15-20 minutes for all systems

---

## 🔧 To Run Individual Systems

### System 1 — Insurance Claims Intake Agent

```bash
cd /tmp/capstone-evidence
bash run_system_1.sh "sk-ant-YOUR-API-KEY-HERE"
```

**Expected time:** 2-3 minutes
**Cost:** ~$1-2
**Artifacts:** 
- `runs/<timestamp>/summary.md` — Table of claim outcomes
- `runs/<timestamp>/traces/` — Traces showing stop_reason per turn

---

### System 2 — Retail Support Context Strategy

```bash
cd /tmp/capstone-evidence
bash run_system_2.sh "sk-ant-YOUR-API-KEY-HERE"
```

**Expected time:** 3-5 minutes
**Cost:** ~$0.5-1
**Artifacts:**
- `runs/<run_id>/context.md` — Assembled context
- `runs/<run_id>/budget.json` — Token counts and reduction %
- `runs/<run_id>/eval.jsonl` — 6 evaluation questions
- `runs/<run_id>/eval_control.jsonl` — Control case (stripped facts)

---

### System 3 — Claude Code Configuration

**Already complete!** 
No action needed. Evidence ready in:
- `System-3-Claude-Code-Config/PYTEST_OUTPUT.txt`
- `System-3-Claude-Code-Config/VALIDATOR_OUTPUT.txt`
- `System-3-Claude-Code-Config/CONFIG_STRUCTURE.txt`

---

### System 4 — Multi-Shift Quality Monitoring

```bash
cd /tmp/capstone-evidence
bash run_system_4.sh
```

**Note:** No API key needed! This system uses recorded responses.

**Expected time:** 1 minute
**Cost:** $0
**Artifacts:**
- Shift output (printed to screen)
- `data/hot_state.json` — State management file
- `data/shift_scratchpad.jsonl` — Shift record

---

## 📊 Output Locations

After running each system, artifacts go to these locations:

### System 1
```
Build a Claims Intake Agent with a stop_reason-Driven Loop/
exercises/03-dynamic-decomposition/solution/
  runs/20261222_HHMMSS/
    ├── summary.md              ← Key artifact
    ├── traces/                 ← Trace files
    ├── queues/                 ← Routed claims
    └── escalations.jsonl
```

### System 2
```
Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/
04-assemble-and-locate/solution/
  runs/[run_id]/
    ├── context.md              ← Key artifact
    ├── budget.json             ← Key artifact
    ├── eval.jsonl              ← Key artifact
    ├── eval_control.jsonl      ← Key artifact
    └── ...
```

### System 4
```
Build a Multi-Shift Quality Monitoring System with Claude Orchestration/
04-fork-scratchpad/solution/
  data/
    ├── hot_state.json          ← Key artifact
    └── shift_scratchpad.jsonl  ← Key artifact
  (Shift output printed to screen)
```

---

## 🛠️ Troubleshooting

### "Command not found: bash" or permission denied

Make the scripts executable:
```bash
chmod +x /tmp/capstone-evidence/run_system_*.sh
chmod +x /tmp/capstone-evidence/RUN_ALL_SYSTEMS.sh
```

Then re-run them.

### "ANTHROPIC_API_KEY is not set"

Make sure you're passing the API key to the script:
```bash
bash run_system_1.sh "sk-ant-YOUR-FULL-KEY-HERE"
```

(Replace YOUR-FULL-KEY-HERE with your actual key)

### "invalid x-api-key" or 401 error

Your API key is incorrect or expired. Double-check:
1. The full key (should start with `sk-ant-`)
2. No extra spaces or partial key
3. The key hasn't been revoked in your Anthropic console

### Tests pass but system doesn't run

The environments are ready but the API key may have an issue. Verify the key works by testing it directly:
```bash
export ANTHROPIC_API_KEY="sk-ant-YOUR-KEY"
python -c "from anthropic import Anthropic; c = Anthropic(); print('API key valid!')"
```

---

## 📋 After Running Systems

Once all systems complete:

1. **Collect evidence** from the run directories (see Output Locations above)
2. **Organize into folders** (one per system)
3. **Write the reflection brief** using `REFLECTION_BRIEF_TIPS.md` as a guide
4. **Create submission ZIP** with structure:
   ```
   submission/
   ├── System-1-Claims-Intake/
   ├── System-2-Retail-Support/
   ├── System-3-Claude-Code-Config/
   ├── System-4-Shift-Monitoring/
   └── reflection-brief-template.md (completed)
   ```

---

## ✅ Verification Checklist

After each system runs:

- [ ] System 1: `summary.md` exists and shows claim outcomes
- [ ] System 2: `budget.json` exists and shows token reduction %
- [ ] System 3: Already complete (evidence in folder)
- [ ] System 4: Shift output displayed and `hot_state.json` exists
- [ ] All pytest outputs collected
- [ ] No errors in run logs

---

## 🎯 Quick Reference

| System | Command | Time | Cost | Key File |
|--------|---------|------|------|----------|
| **System 1** | `bash run_system_1.sh "KEY"` | 2-3 min | $1-2 | summary.md |
| **System 2** | `bash run_system_2.sh "KEY"` | 3-5 min | $0.5-1 | budget.json |
| **System 3** | ✓ Done | - | - | CONFIG_STRUCTURE.txt |
| **System 4** | `bash run_system_4.sh` | 1 min | FREE | hot_state.json |

---

**You're all set! Just provide your API key and run the scripts.**
