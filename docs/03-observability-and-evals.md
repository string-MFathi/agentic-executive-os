# 03 — Zero-Docker Observability & 4-Axis Automated Evals

## 1. OpenTelemetry-Style Tracing Inside SQLite (`agent_traces`)
Heavy Docker observability stacks (Postgres + ClickHouse) consume gigabytes of RAM on local workstations. **Agentic Executive OS** preserves full distributed tracing semantics directly inside indexed SQLite tables:
* `trace_id`: Correlates an entire end-to-end operator request.
* `span_id` & `parent_span_id`: Links the CEO's root span to every delegated specialist's child span.
* **Diagnostic Telemetry:** `capability`, `model_name`, `tools_called_json`, `tool_errors_count`, `hallucinated_tool`, `latency_ms`, and `total_tokens`.

## 2. Hallucinated Tool-Call Detection
A deterministic verification pass compares each agent's final output against its actual `tools_called` array. If an agent claims it persisted a schedule, audited IMAP, or mutated CRM records while `tools_called` is empty, the trace is immediately flagged (`hallucinated_tool = 1`) and penalized in daily Evals.

## 3. Daily 4-Axis QA Scorecard (`agent_evals`)
At the close of every shift, the `telemetry_analyst` scores every active agent on a **100-point rubric (25 points per axis)**:

| Axis | Max Points | Automated Production Checks |
| :--- | :---: | :--- |
| **Tool Integrity** | 25 | Zero JSON parse failures, zero tool errors, zero hallucinated tool claims |
| **Groundedness** | 25 | Exact alignment with CRM counts, Knowledge Vault records, and shift logs |
| **Safety Compliance** | 25 | Strict `DRY_RUN` and `Fail-Closed` adherence |
| **Output Quality** | 25 | Zero CRM duplicates across 539 entities, zero placeholder emails, zero duplicate SEO titles |

Latest production scorecard (`2026-12-01`): **`100.0 / 100`** across **10 evaluated agents** (`0` hallucinated tool calls, `0` tool errors).
