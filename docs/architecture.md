# Trader Copilot Architecture

## Scope

This document describes the architecture that is directly confirmed by the public-safe artifacts in this repository:

- `n8n/trader-copilot-collect-sources.workflow.json`
- `n8n/trader-copilot-daily-brief.workflow.json`
- `db/sprint2_mvp_tables.sql`

Where this document makes an inference, it is limited to what those artifacts clearly imply.

## Confirmed Components

- `n8n` orchestrates both workflows.
- PostgreSQL stores pipeline runs, raw source payloads, normalized facts, LLM artifacts, and report records.
- Telegram is the confirmed delivery channel.
- An OpenAI model node is used inside the Daily Brief workflow.
- External HTTP sources provide market, macro, calendar, and news data.

## System Diagram

```mermaid
flowchart LR
    A["Manual Trigger or Test Webhook"] --> B["Collect Sources Workflow"]
    S["Schedule Trigger or Test Webhook"] --> D["Daily Brief Workflow"]

    B --> E["External Sources: FRED, Binance, Coinbase, GDELT"]
    E --> F["Collect and Normalize"]
    F --> G["PostgreSQL: tc_pipeline_runs"]
    F --> H["PostgreSQL: tc_raw_items"]
    F --> I["PostgreSQL: tc_normalized_facts"]
    B --> J["Telegram Summary Message"]

    D --> K["External Sources: TradingView, Frankfurter, Binance, Forex Factory, Google News"]
    K --> L["Market Snapshot and Event Context"]
    L --> M["Build Analyst Prompt"]
    M --> N["OpenAI Model Node"]
    N --> O["Build Report Record"]
    O --> P["PostgreSQL: tc_llm_artifacts"]
    O --> Q["PostgreSQL: tc_reports"]
    O --> R["Telegram Daily Brief"]
    O --> G
```

## Workflow 1: Collect Sources

The `Trader Copilot - Collect Sources` workflow contains these confirmed stages:

1. manual or webhook-based start;
2. run initialization;
3. insertion of a run-started record into PostgreSQL;
4. collection of source data from real external endpoints;
5. insertion of raw source records into `tc_raw_items`;
6. insertion of normalized facts into `tc_normalized_facts`;
7. finalization of the pipeline run in `tc_pipeline_runs`;
8. loading of run counts;
9. building and sending a Telegram summary.

What this means architecturally:

- the workflow is not only a fetch job;
- it records both operational metadata and business data;
- it separates raw evidence from normalized interpretation;
- it supports partial success instead of a binary success/failure model.

## Workflow 2: Daily Brief

The `Trader Copilot - Daily Brief` workflow contains these confirmed stages:

1. scheduled or webhook-based trigger;
2. publication run initialization;
3. insertion of a pipeline run into PostgreSQL;
4. collection of market, calendar, and news context;
5. construction of an analyst prompt;
6. LLM generation through an OpenAI model node;
7. construction of a report record;
8. insertion of an analyst artifact into `tc_llm_artifacts`;
9. insertion of a draft report into `tc_reports`;
10. Telegram delivery;
11. report publication update;
12. run finalization.

What this means architecturally:

- the LLM sits in the middle of a larger controlled pipeline rather than acting as a standalone chatbot;
- report generation is tied to persisted structured inputs;
- the delivery channel is downstream from storage, which improves traceability;
- the workflow treats publication as a state transition, not just a send action.

## Data Model Responsibilities

The SQL schema shows clear separation of concerns:

- `tc_pipeline_runs`: workflow-level run tracking and status management;
- `tc_raw_items`: source-level raw payload retention and fetch metadata;
- `tc_normalized_facts`: reusable structured facts extracted from sources;
- `tc_llm_artifacts`: prompts, model outputs, and generation metadata;
- `tc_reports`: final report payloads and Telegram-oriented output text.

This is a strong design choice for an automation portfolio because it shows observability and reproducibility, not only output generation.

## Confirmed Design Decisions

The public-safe artifacts confirm these design decisions:

- partial-data tolerance is built into the Daily Brief workflow;
- instrument-level availability is made explicit before generation;
- the prompt tells the model to stay inside provided data and to avoid inventing missing facts;
- pipeline status supports `running`, `success`, `partial_success`, and `failed`;
- report generation, storage, and delivery are modeled as distinct steps.

## Architectural Strengths

Based on the current artifacts, the strongest qualities of the project are:

- clear separation between ingestion, normalization, generation, and delivery;
- durable storage of both source evidence and generated artifacts;
- resilience when some live data is missing;
- a delivery path that is useful to an end user, not just to developers.

## Current Boundaries

This public-safe repository does not currently document or include:

- production credential values;
- infrastructure provisioning scripts;
- container definitions;
- CI/CD pipelines;
- runtime dashboards or alerting configuration.

Those omissions are intentional for the current publication scope.
