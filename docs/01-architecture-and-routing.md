# 01 — Hierarchical Control Plane, LangGraph & `FreeLLMAPI` Routing

## 1. CEO-Only Control Plane Pattern
Direct chat access to every specialist fragments state and turns the human into a manual message broker. In **Agentic Executive OS**:
* **Single Entry Point:** All operator instructions go to the Chief of Staff (`ceo`), which holds live system summaries, shift schedules, and the latest `agent_evals`.
* **Bounded Team Delegation:** Compound requests invoke `delegate_to_team`, orchestrating multiple specialists while enforcing a hard recursion cap (`depth < 2`) and recording every handoff in `agent_messages` (`240` messages logged over 13 days).
* **Live Desk State Sync:** Delegating to an agent atomically transitions its control record to `RUNNING` on the Isometric HQ dashboard and guarantees restoration to `PAUSED` inside a `finally` block.

## 2. Hybrid Execution: Interactive Tool Loops + LangGraph Pipelines
Production workloads fall into two distinct latency profiles:
* **Interactive Orchestration (0.85s – 9.91s):** Multi-step structured tool-calling loops (`[[TOOL:name]]{json}[[/TOOL]]`, up to 8 rounds) powering `archivist`, `social`, `watchdog`, `crm_manager`, and `ceo`.
* **Long-Running Stateful Graphs (`scout-profiler-langgraph`):** Autonomous multi-stage web discovery, extraction, contact verification, and profiling pipelines that run asynchronously during scheduled shifts without blocking the interactive UI.

## 3. Zero-Cost Multi-Model Routing (`FreeLLMAPI`)
To avoid single-vendor lock-in and eliminate API spend during continuous daily shifts:
* A local **`FreeLLMAPI`** gateway exposes an OpenAI-compatible API backed by **~1B+ free-tier token capacity** across multiple providers.
* Production traffic dynamically splits across `auto` (`238,922` tokens), `scout-profiler-langgraph` (`12,730` tokens), and low-latency flash tiers (`agnes-3.0-flash`, `1,496` tokens) with graceful fallback logging.
