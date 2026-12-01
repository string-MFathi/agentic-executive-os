# 05 — Production Engineering Post-Mortems & Trade-Offs

## 1. Context Bleeding & Token Bloat (`-80%` Token Reduction)
* **Incident:** During a live CEO-Only delegation test asking for a single specialist's 24h feed, the CEO correctly delegated via `delegate_to_agent` (`tr_64d0d9d81cac431e`), yet mixed a previous day's email-sync summary into the final report.
* **Diagnosis via `agent_traces`:** The root CEO span logged **39,296 tokens** and **42.8 seconds** because the router injected a 40-turn chat history (`up to 8,000 chars/turn`).
* **Resolution:** Bounded chat history injection to a **6-turn sliding window** (`max 1,500 chars/turn`) and committed an explicit strict-scope invariant to `ceo.md`. Token cost dropped ~80% and responses stayed tightly scoped.

## 2. Idempotent 81-Draft IMAP HTML Pipeline & Arabic `str.lstrip()` Bug
* **Incident:** A 3-agent sequential workflow (`outreach → crm_manager → ceo`) personalized and uploaded **81/81** RTL HTML drafts to an IMAP/SSL webmail server and incremented CRM counters. Post-run QA review of sample output revealed stripped leading Arabic `ن` letters (e.g., `نقدّر` → `قدّر`).
* **Root Cause:** Python's `str.lstrip("لأن ")` strips any character in the set rather than matching an exact prefix.
* **Resolution:** Replaced `.lstrip()` with an anchored regex, added Arabic verb-connector agreement, and leveraged a custom MIME tracking header (`X-AgentOS-Campaign`) to atomically expunge and re-upload all **81/81** corrected drafts without duplicating CRM outreach counters.

## 3. Separating Interactive Latency from Long-Running Agent Graphs
* **Insight:** Aggregating raw `AVG(latency_ms)` across all 50 invocations yielded a misleading `503s` figure because `11` multi-step **LangGraph** discovery runs (`scout-profiler-langgraph`, out of `13` total `scout` invocations) intentionally run for ~30 minutes each, while interactive specialists answer in **0.85s – 9.91s**.
* **Resolution:** Instrumented separate latency reporting for interactive orchestration vs. asynchronous discovery graphs.

## 4. Zero-Idle Local Footprint
* **Trade-Off:** Eliminated continuous 5-second background polling and Docker overhead in favor of browser `visibilitychange` dynamic polling (3s in-shift / 25s idle / 0 hidden) and a 51-checkpoint macOS `launchd` schedule strictly inside shift hours—achieving **~0.1% idle CPU**.
