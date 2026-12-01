# 04 — Closed-Loop Prompt Optimization via `git diff`

Treating agent personas as version-controlled Markdown artifacts (`agents/personas/*.md`) decoupled from Python orchestration turns prompt engineering into a reproducible software lifecycle:

```mermaid
flowchart LR
    A["Live Shift Execution"] --> B["agent_traces (Errors & Latency)"]
    B --> C["Daily agent_evals (< 80/100 Trigger)"]
    C --> D["CEO invokes propose_prompt_upgrade"]
    D --> E["Generate Unified git diff"]
    E --> F["Fail-Closed pending_actions Queue"]
    F -->|"Human Approves"| G["Write File + Audited Git Commit"]
    F -->|"Human Rejects"| H["Discard with Zero Side Effects"]
```

### Key Architectural Guarantees
* **Zero-Idle / On-Demand Execution:** The optimizer never runs speculative background loops; it activates only on explicit operator request or an Evals score drop.
* **Instant Rollback:** Every approved persona patch produces an audited Git commit (`chore(persona): optimize <agent> (<proposal_id>)`), allowing one-command rollback via `git revert`.
