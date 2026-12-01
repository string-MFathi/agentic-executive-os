# Agentic Executive OS — Hierarchical Multi-Agent B2B Operations Engine (Live Pilot)

![Python](https://img.shields.io/badge/Python-16%2C917_LOC-3776AB?logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-Control_Plane-009688?logo=fastapi&logoColor=white)
![LangGraph](https://img.shields.io/badge/LangGraph-Multi--Step_Discovery-1C3C3C)
![SQLite](https://img.shields.io/badge/SQLite-32_Tables_%7C_Zero_Docker-003B57?logo=sqlite&logoColor=white)
![Agents](https://img.shields.io/badge/Agents-12_Decoupled_Personas-b8f200?labelColor=0f172a)
![Inference](https://img.shields.io/badge/Inference-Free_Tier_via_FreeLLMAPI-22c55e)
![Safety](https://img.shields.io/badge/Safety-Fail--Closed_HITL-ef4444)

> **Public Architectural Showcase & Case Study:** This repository documents the system architecture, governance primitives, observability schemas, and verified 13-day live pilot telemetry (running in `DRY_RUN` mode) of a proprietary multi-agent operations engine. Source code, client PII, credentials, and proprietary domain prompts are intentionally excluded.

---

## Why I Built This System

Most multi-agent demos break down in real business environments for four reasons: uncontrolled API costs, unverified tool hallucinations, fragmented multi-chat UX, and unsafe autonomous actions.

**Agentic Executive OS** was engineered from scratch as a **local-first hierarchical multi-agent system operated as a 13-day live pilot in `DRY_RUN` mode** (`19,526 LOC` across `113` files and `32` SQLite tables) that automates end-to-end B2B lead discovery, CRM deduplication, 24-hour social & competitor monitoring, Arabic/Technical SEO generation, personalized IMAP HTML drafting, and daily automated QA evaluation—controlled through a **single CEO-Only Command Plane** at **$0.00 observed inference spend** on rate-limited free-tier model pools.

![Agentic Executive OS — Isometric Interactive HQ](assets/01-isometric-hq.png)
*Figure 1: Isometric Interactive HQ OS displaying `9` runtime-controlled desks (`0/9` active off-shift), live state indicators (`RUNNING` / `PAUSED`), active safety mode (`DRY_RUN`), and cumulative telemetry (`253,148` tokens). **Clarification on Mail Counters:** `454` sent reflects human-dispatched emails synced back from `INBOX.Sent` via IMAP (zero autonomous sends); `486` drafts reflects cumulative historical mailbox drafts, including the `81`-draft automated HTML batch.*

---

## Verified 13-Day Live Pilot Telemetry (`2026-11-19` → `2026-12-01`, `DRY_RUN` Mode)

Every figure below is extracted directly from production SQLite telemetry and execution logs—zero synthetic benchmarks:

| Production Dimension | Verified Metric | Engineering Proof |
| :--- | :---: | :--- |
| **Pilot Window & Mode** | **13 days (`DRY_RUN` Pilot)** | Light-to-moderate live operational pilot (`2026-11-19` → `2026-12-01`, `50` LLM calls) |
| **System Codebase Scale** | **19,526 LOC (113 files)** | `96` Python files (`16,917` LOC), `1` JS (`1,286` LOC), `4` HTML/CSS (`1,061` LOC), `12` Persona SOPs (`262` LOC) |
| **Database Architecture** | **32 SQLite tables** | Relational CRM, shift scheduling, inter-agent messaging, tracing, Evals, and Fail-Closed state machine |
| **LLM Tokens Consumed** | **253,148 tokens** | `227,326` prompt + `25,822` completion across `50` invocations (`8` agents logged LLM calls; `90%` `ok`) |
| **Observed Inference Spend** | **$0.00 (Free Tier)** | Local `FreeLLMAPI` proxy (rate-limited free tiers, not an enterprise SLA; `253k` used vs. upstream free-tier ceilings) |
| **Interactive Agent Latency** | **0.85s – 9.91s** | Fast interactive orchestration (`archivist: 848ms`, `social: 1.04s`, `ceo: 9.91s`) |
| **Autonomous Discovery Pipeline** | **11 LangGraph runs** | `11` runs on `scout-profiler-langgraph` (+ `2` router/fallback `scout` calls = `13` total `scout` invocations) |
| **Rule-Based Compliance Evals** | **100.0 / 100 Compliance** | Deduction rubric starting at `100` (`2026-12-01`, `10` agents): verifies **0 tool errors, 0 hallucinations, 0 CRM duplicates** (not an LLM-as-a-Judge quality score) |
| **Fail-Closed Governance Gate** | **25 gated actions** | `16` executed (`11 DONE` + `5 EXECUTED`), **`8 REJECTED (32%)`**, `1 PENDING` — proves active HITL control |
| **B2B CRM Managed** | **539 entities** | `496` verified emails, `45` verified phone numbers, **0% internal duplicates** |
| **Automated IMAP HTML Batch** | **81 / 81 drafts (0 auto-sent)** | Automated RTL HTML drafts uploaded to `INBOX.Drafts`; all `454` sent emails in UI were human-sent & IMAP-synced |
| **Intelligence & Content Output** | **72 social / 78 competitor / 9 SEO** | 24h deduplicated feeds + cumulative Arabic SEO & `JSON-LD` Schema assets |
| **Shift & Bus Execution** | **38 / 45 shifts (84.4%)** | `6` archived executive daily reports + **`240` logged inter-agent messages** |

<details>
<summary><strong>Inspect Full Per-Agent & Per-Route Production Telemetry Breakdown</strong></summary>

### 1. Token & Latency Breakdown by Agent (Interactive vs. Background Pipeline)

| Agent Key | Execution Class | Calls | Total Tokens | Avg Latency |
| :--- | :--- | :---: | :---: | :---: |
| `ceo` | Interactive Orchestrator | 19 | 173,606 | 9,912 ms |
| `seo_tech_pr` | Schema & PR Generator | 3 | 26,063 | 16,307 ms |
| `seo_content` | Long-Form Content Lead | 4 | 25,791 | 18,711 ms |
| `scout` | Long-Running LangGraph Pipeline | 13 | 12,730 | 1,832,259 ms *(batch scrape + profile)* |
| `social` | 24h Social Radar | 6 | 12,065 | 1,039 ms |
| `watchdog` | Competitor Intelligence | 1 | 1,415 | 3,939 ms |
| `creative_studio` | Creative Strategy | 1 | 817 | 8,408 ms |
| `archivist` | Knowledge Vault Retrieval | 3 | 661 | 848 ms |

### 2. Multi-Model Routing Breakdown (`FreeLLMAPI` + LangGraph)

| Routing Path / Model | Invocations | Total Tokens |
| :--- | :---: | :---: |
| `auto` *(Dynamic Multi-Model Router)* | 32 | 238,922 |
| `scout-profiler-langgraph` *(Stateful Graph Agent)* | 11 | 12,730 |
| `agnes-3.0-flash` *(Low-Latency Fast Tier)* | 5 | 1,496 |
| `freellmapi-default` *(Health / Gateway Fallback)* | 2 | 0 |

</details>

---

## Live Production Interface Showcase

*All screenshots are captured directly from the live production environment with proprietary brand identifiers and client PII redacted.*

| Autonomous Shift Scheduler (CEO-Only Control Plane) | Daily Executive Reports & Execution Telemetry |
| :---: | :---: |
| ![Autonomous Shift Plan](assets/02-autonomous-shift-plan.png) | ![Daily Reports & Execution Logs](assets/03-daily-reports-evals.png) |
| *Scheduled daily shifts (`response`, `scout`, `crm_manager`, `outreach`, `social`) orchestrated via the CEO Command Plane under `DRY_RUN=true`.* | *7-day rolling executive summaries showing `COMPLETED` shift status, LangGraph discovery yields across 27 regions, and daily token tracking.* |

### B2B CRM Pipeline & Outreach Hygiene Dashboard
![CRM Pipeline Dashboard](assets/04-crm-pipeline-dashboard.png)
*Live CRM tracking `539` B2B entities (`496` verified emails, `388` high-fit leads ≥75) with outreach send-count badges, multi-axis filtering, and Excel export.*

---

## System Architecture: CEO-Only Hierarchical Control Plane

Instead of forcing the operator to juggle 10+ disconnected chat panes, every human instruction enters through **one Chief of Staff (CEO Agent)**. The CEO inspects live system state, executes direct tools or delegates via `delegate_to_agent` (single specialist) / `delegate_to_team` (multi-specialist) with bounded recursion, wakes specialist desks live (`RUNNING` ↔ `PAUSED`) on the Isometric HQ UI, captures distributed SQLite traces, and returns a single grounded executive report.

```mermaid
flowchart TB
    Operator["Human Operator / Admin (Single Command Interface)"]
    HQ["Isometric Interactive HQ OS (FastAPI + Zero-Idle Dynamic Polling)"]
    CEO["Chief of Staff (CEO Agent) — Orchestrator & Reality Checker"]
    Gateway["FreeLLMAPI Local Proxy (Rate-Limited Free-Tier Multi-Model Router + Fallback)"]

    subgraph Specialists["11 Specialist Personas (12 Total w/ CEO; 8 Logged LLM Calls in Pilot)"]
        direction LR
        A1["Discovery & Profiling (LangGraph)"]
        A2["CRM Hygiene & Deduplication"]
        A3["Social 24h & Competitor Watchdog"]
        A4["IMAP HTML Outreach & Inbox Triage"]
        A5["SEO Content + JSON-LD Tech/PR"]
        A6["Evals/QA Analyst & Archivist"]
    end

    subgraph Governance["Zero-Docker LLMOps & Fail-Closed Safety"]
        DB[("SQLite (32 Tables): CRM + agent_traces + agent_evals")]
        Gate["Fail-Closed State Machine (PENDING -> CLAIMED -> EXECUTED / REJECTED)"]
        Opt["Closed-Loop Prompt Optimizer (git diff -> Manual Git Commit)"]
    end

    Operator <--> HQ
    HQ <--> CEO
    CEO <-->|"OpenAI-Compatible API (Free Tier)"| Gateway
    CEO <-->|"delegate_to_agent / delegate_to_team (depth < 2)"| Specialists
    Specialists <--> Gateway
    CEO --> DB
    Specialists --> DB
    DB -->|"Daily 4-Axis Scorecard"| Opt
    Opt -->|"Propose Unified git diff"| Gate
    Gate -->|"Explicit Human Approval"| Operator
```

---

## Multi-Model Routing (`FreeLLMAPI`) & Why a Text-Based Tool Protocol?

### 1. Free-Tier Routing & Honest Cost Boundaries
To validate the architecture during this 13-day pilot without upfront API bills, the engine connects to a local OpenAI-compatible **`FreeLLMAPI`** proxy aggregating free-tier upstream models (commonly advertised at ~1B+ theoretical aggregate capacity across providers; **actual pilot usage was `253,148` tokens at `$0.00`**).
* **Trade-Off & Production Caveat:** Free-tier pools carry upstream rate limits, variable latency, and no commercial SLA. Because the proxy speaks standard OpenAI APIs, migrating to paid SLA-backed models (OpenAI, Anthropic, Gemini) requires changing only a base URL and API key.
* **Workload Splitting:** Interactive synthesis routes via `auto` (`238,922` tokens), fast retrieval uses `agnes-3.0-flash` (`1,496` tokens), and deep discovery runs on `scout-profiler-langgraph` (`11` runs / `12,730` tokens).

### 2. Architectural Choice: `[[TOOL:name]]{json}[[/TOOL]]` vs. Native Function Calling
Instead of relying exclusively on OpenAI-style native `tool_calls`, the orchestrator uses a structured delimiter protocol (`[[TOOL:name]]{json}[[/TOOL]]`) with strict JSON validation and retry loops.
* **Why:** Heterogeneous free-tier models routed behind `FreeLLMAPI` have inconsistent or missing support for native function-calling schemas. A text-delimiter contract makes every agent **model-agnostic** across any chat-completion model.
* **Known Trade-Off:** Text protocols require stricter output parsing, explicit hallucinated-tool detection (matching text claims against executed calls), and slightly higher prompt-instruction overhead compared to native structured tool schemas. On paid SLA providers, swapping to native structured tool calling is straightforward.

---

## Core AI Agent Engineering Competencies Proven Here

| Competency | Production Implementation |
| :--- | :--- |
| **Multi-Agent Orchestration** | Hierarchical CEO-Only Control Plane (`1` CEO + `11` specialist SOPs; `8` LLM-invoked in pilot), `delegate_to_agent` / `delegate_to_team`, bounded recursion (`depth < 2`), and `240` logged handoffs. |
| **Stateful Agent Graphs** | **LangGraph** discovery & profiling workflow (`scout-profiler-langgraph`) integrated seamlessly with deterministic CRM validation. |
| **Decoupled Prompt Engineering** | `12` version-controlled Markdown SOP personas (`agents/personas/*.md`) enforcing domain invariants, delivery contracts, and anti-patterns. |
| **Fail-Closed HITL Governance** | Atomic SQLite claim transitions (`PENDING → CLAIMED → EXECUTED/REJECTED`), mandatory `DRY_RUN` outbound policy, and role-scoped tool RBAC. |
| **Zero-Docker Observability** | OpenTelemetry-style `trace_id` / `span_id` / `parent_span_id` tracing in SQLite + regex-backed **Hallucinated Tool-Call Detection**. |
| **Rule-Based Compliance Evals** | Daily 4-axis **100-point deduction rubric** (starts at 100, deducts for tool errors, hallucinations, `DRY_RUN` breaches, or CRM/SEO duplicates) — distinct from semantic LLM-as-a-Judge scoring. |
| **Closed-Loop Prompt Optimization** | On-demand optimizer reading failing traces/evals to generate surgical `git diff` patches committed only after human approval. |
| **Real-World Protocol Integration** | Multi-agent IMAP/SSL MIME HTML drafting pipeline (`81/81` idempotent uploads), CRM deduplication, and macOS `launchd` `Zero-Idle` automation. |

---

## Real Production Post-Mortems (Engineering Trade-Offs)

Detailed in [`docs/05-production-engineering-lessons.md`](docs/05-production-engineering-lessons.md):

1. **Eliminating Context Bleeding (`-80%` Token Spend per Turn):** Distributed traces flagged a single CEO delegation consuming **39,296 tokens (42.8s)** and leaking prior-day email sync tasks into an unrelated query due to a 40-turn history window. Constraining chat history to a **6-turn sliding window** + strict-scope persona rules cut token overhead by ~80% and restored surgical focus.
2. **Idempotent 81-Draft IMAP Pipeline & Subtle Arabic Regex Bug:** A 3-agent pipeline (`outreach → crm_manager → ceo`) personalized and uploaded **81/81** RTL HTML drafts. QA inspection caught Python's `str.lstrip()` treating Arabic prefix characters as a set (stripping leading `ن` from verbs). Fixed with an anchored regex, Arabic verb-connector agreement, and custom campaign MIME headers (`X-AgentOS-Campaign`) to expunge and re-upload all 81 drafts without double-counting CRM metrics.
3. **Zero-Idle Local Resource Engineering:** Replaced heavy Docker telemetry stacks (Postgres/ClickHouse) and continuous 5s polling with SQLite indexed tracing, browser `visibilitychange` dynamic polling (3s in-shift / 25s idle / 0 when hidden), and precision macOS `launchd` scheduling (51 in-shift checkpoints, **0% off-shift load**).

---

## Repository Contents

```text
agentic-executive-os/
├── README.md                                  # Executive overview, 13-day verified telemetry & Mermaid architecture
├── LICENSE                                    # All Rights Reserved (Proprietary Showcase)
├── docs/
│   ├── 01-architecture-and-routing.md         # CEO-Only Control Plane, LangGraph & FreeLLMAPI routing
│   ├── 02-fail-closed-safety.md               # Atomic HITL state machine (25 gated actions, 32% rejected) & RBAC
│   ├── 03-observability-and-evals.md          # SQLite OpenTelemetry-style tracing & 4-axis 100-pt QA rubric
│   ├── 04-closed-loop-prompt-optimization.md  # Traces -> Evals -> git diff -> Human-Approved Git commits
│   └── 05-production-engineering-lessons.md   # Production post-mortems & engineering trade-offs
├── schemas/
│   └── core_architecture.sql                  # Sanitized production SQLite DDL (structure only, zero data)
├── templates/
│   └── agent_persona_sop.md                   # Generic decoupled Markdown SOP persona template
└── assets/
    ├── 01-isometric-hq.png                    # Isometric Interactive HQ OS map
    ├── 02-autonomous-shift-plan.png           # CEO Control Plane & daily shift scheduler
    ├── 03-daily-reports-evals.png             # Executive daily reports & shift execution logs
    └── 04-crm-pipeline-dashboard.png          # B2B CRM pipeline, fit scoring & outreach counters
```

---

## Author

**Mohamed Fathi** — AI Agent Engineer | Automation Engineer (Python & n8n) | Technical Product Manager
* **GitHub:** [github.com/string-MFathi](https://github.com/string-MFathi)
* **LinkedIn:** [linkedin.com/in/mohamed-fathi-pm](https://www.linkedin.com/in/mohamed-fathi-pm)
