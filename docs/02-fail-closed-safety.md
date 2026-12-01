# 02 — Fail-Closed Governance, HITL & RBAC Safety

Agents connected to real databases, email servers, and version-controlled prompts must fail closed by design.

## 1. Atomic Proposal State Machine (`pending_actions`)
Every high-impact mutation (changing agent runtime state, committing daily shift plans, indexing intelligence feeds, or applying a persona `git diff`) passes through an atomic SQLite state machine:

```mermaid
stateDiagram-v2
    [*] --> PENDING: Propose action (/api/actions/propose)
    PENDING --> CLAIMED: Atomic UPDATE WHERE status='PENDING' (rowcount == 1)
    CLAIMED --> EXECUTED: Handler succeeds + Audit logged
    CLAIMED --> FAILED: Exception caught (No silent auto-retry)
    PENDING --> REJECTED: Operator rejects (Close & rollback proposal)
```

### Live Governance Proof (13-Day Run)
Out of **25 gated proposals** recorded in `pending_actions`:
* **16 executed** after human verification (`11 DONE` + `5 EXECUTED`).
* **8 explicitly rejected (`32%`)** by the operator before touching production state.
* **1 pending** awaiting review.

## 2. Mandatory `DRY_RUN` & RBAC Tool Scoping
* **Zero Autonomous Outbound Sends:** Outreach and Response agents operate strictly in `DRY_RUN` mode—uploading formatted MIME drafts into IMAP `Drafts` rather than sending live external emails.
* **Reconciling Dashboard Mail Counters:** The `454` sent emails visible in the Isometric HQ dashboard were **dispatched manually by the human operator** via webmail and synced back from `INBOX.Sent` via IMAP so agents never double-contact leads. The `486` drafts counter reflects cumulative historical drafts in the mailbox/CRM (including the verified `81`-draft automated HTML batch).
* **Least-Privilege Tool Scoping:** Tool availability is enforced server-side per `office_key`. Only the `ceo` can invoke `delegate_to_agent`, `delegate_to_team`, `save_full_day_plan`, or `propose_prompt_upgrade`; external operators or integrations never receive destructive super-admin privileges, protecting against indirect prompt injection.
