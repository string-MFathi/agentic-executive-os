# 01 — Hierarchical Control Plane, LangGraph & `FreeLLMAPI` Routing

## 1. CEO-Only Control Plane Pattern
Direct chat access to every specialist fragments state and turns the human into a manual message broker. In **Agentic Executive OS**:
* **Single Entry Point:** All operator instructions go to the Chief of Staff (`ceo`), which holds live system summaries, shift schedules, and the latest `agent_evals`.
* **Bounded Team Delegation:** Single-specialist requests invoke `delegate_to_agent`, while compound multi-department requests invoke `delegate_to_team` while enforcing a hard recursion cap (`depth < 2`) and recording every handoff in `agent_messages` (`240` messages logged over 13 days).
* **Live Desk State Sync:** Delegating to an agent atomically transitions its control record to `RUNNING` on the Isometric HQ dashboard and guarantees restoration to `PAUSED` inside a `finally` block.

## 2. Hybrid Execution: Interactive Tool Loops + LangGraph Pipelines
Production workloads fall into two distinct latency profiles:
* **Interactive Orchestration (0.85s – 9.91s):** Multi-step structured tool-calling loops (`[[TOOL:name]]{json}[[/TOOL]]`, up to 8 rounds) powering `archivist`, `social`, `watchdog`, `crm_manager`, and `ceo`.
* **Long-Running Stateful Graphs (`scout-profiler-langgraph`):** Autonomous multi-stage web discovery, extraction, contact verification, and profiling pipelines that run asynchronously during scheduled shifts without blocking the interactive UI.

## 3. Zero-Cost Multi-Model Routing (`FreeLLMAPI`)
To keep pilot costs at **$0.00** while avoiding vendor lock-in:
* A local **`FreeLLMAPI`** gateway exposes an OpenAI-compatible API over rate-limited free-tier providers (theoretical upstream pool advertised at ~1B+ tokens; **actual 13-day pilot usage: `253,148` tokens across `50` calls**).
* Traffic dynamically splits across `auto` (`32` calls / `238,922` tokens), `scout-profiler-langgraph` (`11` runs / `12,730` tokens), `agnes-3.0-flash` (`5` calls / `1,496` tokens), and `freellmapi-default` (`2` fallback checks).
* **Note on Free Tiers:** Free-tier routing is ideal for local pilots and evaluation, not guaranteed commercial SLAs; switching to paid providers requires only updating the gateway URL and API key.

## 4. Why Delimiter-Based Tool Calling (`[[TOOL:...]]`)?
Free-tier models exposed behind multi-provider proxies frequently lack reliable native OpenAI `tool_calls` support. Using an explicit text-delimiter protocol (`[[TOOL:name]]{json}[[/TOOL]]`) paired with strict JSON parsing and hallucination verification ensures portability across heterogeneous models, trading native schema enforcement for cross-provider resilience.
