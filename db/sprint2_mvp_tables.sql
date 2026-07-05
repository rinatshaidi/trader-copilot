CREATE TABLE IF NOT EXISTS tc_pipeline_runs (
    run_id uuid PRIMARY KEY,
    workflow_name text NOT NULL,
    status text NOT NULL CHECK (status IN ('running', 'success', 'partial_success', 'failed')),
    triggered_by text NOT NULL,
    started_at_utc timestamptz NOT NULL,
    finished_at_utc timestamptz,
    error_message text,
    source_summary_json jsonb NOT NULL DEFAULT '[]'::jsonb,
    created_at_utc timestamptz NOT NULL DEFAULT now(),
    updated_at_utc timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS tc_raw_items (
    raw_id bigserial PRIMARY KEY,
    run_id uuid NOT NULL REFERENCES tc_pipeline_runs(run_id) ON DELETE CASCADE,
    source_name text NOT NULL,
    endpoint text NOT NULL,
    requested_at_utc timestamptz NOT NULL,
    fetched_at_utc timestamptz NOT NULL,
    http_status integer,
    status text NOT NULL CHECK (status IN ('success', 'error')),
    error_message text,
    payload_json jsonb,
    payload_text text,
    checksum_sha256 text NOT NULL,
    metadata_json jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at_utc timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS tc_normalized_facts (
    fact_id bigserial PRIMARY KEY,
    run_id uuid NOT NULL REFERENCES tc_pipeline_runs(run_id) ON DELETE CASCADE,
    source_name text NOT NULL,
    instrument_code text,
    fact_type text NOT NULL,
    fact_key text NOT NULL,
    fact_value_text text,
    fact_value_num numeric,
    event_time_utc timestamptz,
    metadata_json jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at_utc timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS tc_llm_artifacts (
    artifact_id bigserial PRIMARY KEY,
    run_id uuid REFERENCES tc_pipeline_runs(run_id) ON DELETE SET NULL,
    stage text NOT NULL,
    model_name text,
    prompt_text text,
    response_text text,
    metadata_json jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at_utc timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS tc_reports (
    report_id bigserial PRIMARY KEY,
    run_id uuid REFERENCES tc_pipeline_runs(run_id) ON DELETE SET NULL,
    report_date_msk date,
    status text NOT NULL DEFAULT 'draft',
    report_json jsonb NOT NULL DEFAULT '{}'::jsonb,
    telegram_text text,
    created_at_utc timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_tc_pipeline_runs_started_at
    ON tc_pipeline_runs (started_at_utc DESC);

CREATE INDEX IF NOT EXISTS idx_tc_raw_items_run_id
    ON tc_raw_items (run_id);

CREATE INDEX IF NOT EXISTS idx_tc_normalized_facts_run_id
    ON tc_normalized_facts (run_id);

CREATE INDEX IF NOT EXISTS idx_tc_normalized_facts_source_key
    ON tc_normalized_facts (source_name, fact_key);

CREATE INDEX IF NOT EXISTS idx_tc_llm_artifacts_run_id
    ON tc_llm_artifacts (run_id);

CREATE INDEX IF NOT EXISTS idx_tc_reports_run_id
    ON tc_reports (run_id);

