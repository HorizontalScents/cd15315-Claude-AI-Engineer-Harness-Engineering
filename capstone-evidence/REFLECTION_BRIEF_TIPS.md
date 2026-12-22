# Reflection Brief Writing Tips

## Understanding Each Question

The reflection brief has 20 questions across 3 parts. Here's what each section tests:

### Part 1: Per-System Deep Dives

Each system has 4 questions targeting specific architectural patterns:

#### System 1 — Agentic Loop (Q1-4)
- **Q1 - Loop Control**: Understand `stop_reason` as the heartbeat of agentic systems
  - Look for: Turn-by-turn `stop_reason` changes in your trace files
  - File to check: `claims_intake/loop.py` for the continue condition
  
- **Q2 - Anti-pattern**: Tests prevent bad implementations
  - Look at: `tests/test_antipatterns.py` for what not to do
  - Your answer should explain the failure mode
  
- **Q3 - Tool Design**: Overlapping tool descriptions prevent misrouting
  - Compare tools in your trace that have similar inputs
  - Cite the structured `ToolUseBlock` with error messages
  
- **Q4 - Your Numbers**: Every run is different
  - Compare YOUR turn counts/costs to the README examples
  - Explain variance (claim complexity, model variation)

#### System 2 — Context Strategy (Q5-7)
- **Q5 - The Reduction**: Budget accounting proves the strategy works
  - Number to cite: `budget.json` → `reduction_percent`
  - Identify the section that takes the most tokens
  
- **Q6 - Summarize vs Preserve**: The rule determines what gets compressed
  - Look at `assembly.py` or run logs for the logic
  - Cite your per-section token numbers from the run
  
- **Q7 - Facts Block**: Control run shows what breaks without context
  - Compare side-by-side: same question in `eval.jsonl` vs `eval_control.jsonl`
  - Find where the model fails without facts

#### System 3 — Claude Code Config (Q8-10)
- **Q8 - Path-Scoped Rules**: Glob patterns replace directory-level config
  - Open `.claude/rules/*.md` and quote the glob header
  - Explain why this scales better than one CLAUDE.md per folder
  
- **Q9 - Forked Skill**: Isolation + read-only = safety + determinism
  - Quote from `skills/deploy-check/SKILL.md`
  - Explain what breaks: missing context, write operations fail
  
- **Q10 - Scope**: Hierarchy has levels
  - Look at validator output or `.claude/` structure
  - Examples: "Rules apply to glob paths" (project-level), 
           "Standards are reference docs" (user-level guidance)

#### System 4 — Orchestration (Q11-13)
- **Q11 - Push Work Down**: SQL query filters defects before the model sees them
  - Cite from `run.py` or logs: "X defects returned, Y total in warm tier"
  - Look for indexed query name (e.g., "query_recent_indexed_defects")
  
- **Q12 - Crash Recovery**: State staleness vs. complexity tradeoff
  - File: `recovery.py` → staleness threshold (e.g., 6 hours)
  - Why: resuming stale state = wrong decisions; fresh + summary = safer
  
- **Q13 - Small State**: Byte budget enforces constraints indefinitely
  - Cite from your run: `ls -lh data/hot_state.json` → size
  - Explain: accumulation over months/years → budget prevents unbounded growth

---

### Part 2: Synthesis (Q14-18)

These require connecting **two or more systems**. Use file paths and numbers as evidence.

- **Q14 - Three Layers**: Model | Harness | Orchestration
  - Examples:
    - Model: Claude API call in System 1 (`claims_intake.run`)
    - Harness: Loop control (`loop.py`) or tool definitions (`tools.py`)
    - Orchestration: Multi-system scheduling (System 4 `shift_monitor.run_shift`)

- **Q15 - Deterministic vs Prompt**: Code guarantees vs. guidance
  - **Code guarantee**: Tool allowlist (System 3), read-only flag (System 3), atomic write (System 4), byte budget enforcement (System 4)
  - **Prompt guidance**: System 1 prompt tells agent to route claims, System 2 prompt asks LLM to summarize
  - When each: Code when failure is unacceptable; prompt for flexibility

- **Q16 - Context, Two Faces**: Intra-session (System 2) vs cross-session (System 4)
  - Compare token budgets: "System 2 reduces 47k → ~20k (token cleanup per session)"
  - vs. "System 4 keeps hot_state.json < 5KB (state summary across shifts)"
  - Same principle (remove/compress old data), different scope (session vs. shift)

- **Q17 - Reliability from Tests**: What a test guarantees that a single run won't show
  - Examples: "test_antipatterns.py prevents infinite loops" (single run never shows the bug)
  - "Test coverage for edge cases (100 claims, rare routing)" (single run won't trigger all branches)

- **Q18 - Blast Radius**: If this system breaks, what breaks?
  - **System 1 example**: Tool misrouting → claims escalated incorrectly → customer support overload
    - Kill switch: `tool_error_budget` stops the agent if errors pile up
  - **System 4 example**: State corruption → wrong decisions for shifts
    - Kill switch: Fresh start + injected summary (don't resume corrupted state)

---

### Part 3: Honest Assessment (Q19-20)

Write in your own voice. The reviewers want to know you actually ran the systems and thought about them.

- **Q19 - What Broke**: Environment issues, missing dependencies, API failures
  - Be specific: "pip install failed for anthropic==0.39.0 (Python version conflict); fixed by..."
  - Or: "Nothing broke; I verified X and Y to be sure"

- **Q20 - What You'd Change**: Reflect on trade-offs you observed
  - Example: "System 1 routes based on tool selection, but misrouting isn't caught until execution. I'd add a pre-call router to validate intent."
  - Ground it in your run artifacts: "In trace `claim_03_*.jsonl`, the agent called tool X when it should have called Y, only caught after execution."

---

## Citing Your Evidence

**Format**: Point to files or values from YOUR runs

✅ **Good citations**:
- "In `runs/20261221_235313/summary.md`, claim 02 took 3 turns and cost $0.015"
- "From `budget.json`: baseline 47,382 tokens, assembled 19,284 tokens (59% reduction)"
- "The pytest output shows `35 passed in 0.18s`, confirming the config hierarchy"
- "Traces show `stop_reason: tool_use` in turns 1 and 3, then `stop_reason: end_turn` in turn 4"

❌ **Bad citations**:
- "The system uses agentic loops" (no evidence)
- "Tools have descriptions" (needs a quote from YOUR tools)
- "The README says..." (cite your run, not the docs)

---

## Writing Tips

1. **Be concise**: 3–6 sentences per answer
2. **Quote first**: Include a snippet from your evidence, then explain it
3. **Explain why**: Don't just describe what happens; explain the design intent
4. **Connect systems**: Part 2 is worth more because it shows deeper understanding
5. **Be honest**: If something surprised you or didn't match the docs, say so

---

## Example Answers

### Good Example (Q1 - Loop Control)
> "In trace `System-1-Claims-Intake/traces/claim_01_kitchen_fire.jsonl`, the sequence is `stop_reason: tool_use` → `tool_use` → `end_turn` → route. The function `loop.py:run()` checks `response.stop_reason in [tool_use, end_turn]` and continues if there are tool results to append; it stops and routes when `stop_reason: end_turn` and no pending tools exist. This prevents the loop from continuing after the agent has decided to stop, ensuring each routing decision completes atomically."

### Good Example (Q7 - Facts Block)
> "In `eval.jsonl`, the question 'Can the customer modify their order?' returned [LLM answer], correctly citing fact #4 from the customer record. In `eval_control.jsonl`, the same question returned [different answer or failure]. The fact block was essential: without it, the model had no reference for order modification rules, causing the regression. The `budget.json` shows facts take 2,145 tokens (11% of assembled context), proving their importance."

---

## Checklist Before Submitting

- [ ] Every answer cites a file from YOUR runs (not the README)
- [ ] Every citation includes a path or value (e.g., token count, turn count, test result)
- [ ] Part 1 answers show you read the trace/logs/config
- [ ] Part 2 answers connect two or more systems
- [ ] Part 3 is honest about your experience
- [ ] No answer is longer than 6 sentences
- [ ] You can point to the evidence inside your submission ZIP

---

**You have all the evidence from System 3 already. Once you run Systems 1, 2, and 4, filling in the brief will be straightforward — just follow the trace and cite what you see.**
