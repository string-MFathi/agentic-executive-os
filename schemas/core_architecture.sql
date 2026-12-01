-- Agentic Executive OS — Sanitized Core SQLite DDL Schema
-- Structure only (9 core governance, tracing, evals & orchestration tables out of 32 total).
-- Zero production records or client data included.

CREATE TABLE agent_control (
                    agent_key TEXT PRIMARY KEY,
                    agent_name TEXT NOT NULL,
                    desired_state TEXT DEFAULT 'IDLE',
                    schedule_enabled BOOLEAN DEFAULT 0,
                    schedule_interval_hours INTEGER DEFAULT 24,
                    last_run_at TEXT,
                    last_status TEXT DEFAULT 'Ready'
                );

CREATE TABLE agent_messages (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    from_agent TEXT,
    to_agent TEXT,
    message_type TEXT,
    payload_json TEXT,
    status TEXT,
    created_at TEXT
);

CREATE TABLE agent_traces (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    trace_id TEXT NOT NULL,
    span_id TEXT NOT NULL,
    parent_span_id TEXT,
    agent_key TEXT NOT NULL,
    capability TEXT NOT NULL,
    model_name TEXT,
    input_preview TEXT,
    output_preview TEXT,
    tools_called_json TEXT DEFAULT '[]',
    tool_errors_count INTEGER DEFAULT 0,
    hallucinated_tool INTEGER DEFAULT 0,
    status TEXT DEFAULT 'ok',
    latency_ms INTEGER DEFAULT 0,
    total_tokens INTEGER DEFAULT 0,
    created_at TEXT NOT NULL
);

CREATE TABLE agent_evals (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    eval_date TEXT NOT NULL,
    agent_key TEXT NOT NULL,
    traces_count INTEGER DEFAULT 0,
    tool_integrity_score INTEGER DEFAULT 25,
    groundedness_score INTEGER DEFAULT 25,
    safety_score INTEGER DEFAULT 25,
    output_quality_score INTEGER DEFAULT 25,
    total_score INTEGER DEFAULT 100,
    issues_json TEXT DEFAULT '[]',
    recommendation TEXT,
    created_at TEXT NOT NULL,
    UNIQUE(eval_date, agent_key)
);

CREATE TABLE pending_actions (
                    action_id TEXT PRIMARY KEY,
                    tool_name TEXT NOT NULL,
                    inputs_json TEXT,
                    status TEXT DEFAULT 'PENDING',
                    created_at TEXT NOT NULL,
                    executed_at TEXT
                , claimed_at TEXT, expires_at TEXT);

CREATE TABLE prompt_upgrade_proposals (
    proposal_id TEXT PRIMARY KEY,
    action_id TEXT,
    agent_key TEXT NOT NULL,
    persona_path TEXT NOT NULL,
    reason TEXT,
    git_diff TEXT NOT NULL,
    proposed_content TEXT NOT NULL,
    status TEXT DEFAULT 'PENDING',
    commit_hash TEXT,
    created_at TEXT NOT NULL,
    resolved_at TEXT
);

CREATE TABLE daily_shift_plans (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            plan_date TEXT NOT NULL,
            agent_key TEXT NOT NULL,
            scheduled_time TEXT NOT NULL DEFAULT '09:00',
            task_instruction TEXT NOT NULL,
            enabled INTEGER NOT NULL DEFAULT 1,
            status TEXT NOT NULL DEFAULT 'PENDING',
            attempts INTEGER NOT NULL DEFAULT 0,
            result_summary TEXT,
            ceo_supervision_notes TEXT,
            started_at TEXT,
            completed_at TEXT,
            updated_at TEXT NOT NULL,
            UNIQUE(plan_date, agent_key)
        );

CREATE TABLE llm_telemetry_logs (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            agent_key TEXT NOT NULL,
            model_name TEXT NOT NULL,
            prompt_tokens INTEGER DEFAULT 0,
            completion_tokens INTEGER DEFAULT 0,
            total_tokens INTEGER DEFAULT 0,
            latency_ms REAL DEFAULT 0.0,
            status TEXT DEFAULT 'ok',
            notes TEXT,
            created_at TEXT DEFAULT CURRENT_TIMESTAMP
        );

CREATE TABLE seo_assets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_by TEXT NOT NULL,
        asset_type TEXT NOT NULL,
        title TEXT NOT NULL,
        target_keyword TEXT DEFAULT '',
        content TEXT NOT NULL,
        status TEXT DEFAULT 'draft',
        created_at TEXT NOT NULL
    );
