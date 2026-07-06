[Back to main README](../README.md) | [Docs Guide](README.md) | [Deployment](deployment.md) | [Security](security.md) | [Roadmap](project-roadmap.md)

# Trader Copilot Architecture

## Scope

This document uses only what is confirmed by the public-safe artifacts in this repository:

- `n8n/trader-copilot-collect-sources.workflow.json`
- `n8n/trader-copilot-daily-brief.workflow.json`
- `db/sprint2_mvp_tables.sql`

## System In One View

```mermaid
flowchart LR
    A[Collect Sources workflow] --> B[Public sources: FRED, Binance, Coinbase, GDELT]
    B --> C[(PostgreSQL)]
    D[Daily Brief workflow] --> E[Public sources: TradingView, Frankfurter, Forex Factory, Google News, Binance]
    E --> D
    C --> D
    D --> F[OpenAI model node]
    F --> G[(tc_llm_artifacts)]
    D --> H[(tc_reports)]
    H --> I[Telegram]
```

Text version:

1. `Collect Sources` pulls market and macro data and writes it to PostgreSQL.
2. `Daily Brief` builds a daily report from live inputs.
3. The LLM output is stored, not only sent.
4. Telegram is the final delivery step.

## Main Components

- `n8n` runs both workflows.
- PostgreSQL stores runs, raw items, normalized facts, LLM artifacts, and reports.
- An OpenAI model node is used in the Daily Brief workflow.
- Telegram is the confirmed output channel.
- Public HTTP sources provide the external data.

## Workflow 1: Collect Sources

Confirmed stages:

1. start from manual trigger or test webhook;
2. create a run record;
3. collect source data;
4. insert raw payloads into `tc_raw_items`;
5. insert normalized facts into `tc_normalized_facts`;
6. finalize the run in `tc_pipeline_runs`;
7. send a short Telegram summary.

Why it matters:

- the workflow stores both evidence and structured data;
- it tracks run status, not only business output;
- it supports `success`, `partial_success`, and `failed` states.

## Workflow 2: Daily Brief

Confirmed stages:

1. start from schedule or test webhook;
2. create a publication run;
3. collect live market, news, and calendar context;
4. build the analyst prompt;
5. generate the report with the OpenAI node;
6. store the prompt and output in `tc_llm_artifacts`;
7. store the report in `tc_reports`;
8. send the final brief to Telegram;
9. mark the run as finished.

Why it matters:

- the LLM is part of a controlled pipeline;
- the project stores output for later review;
- delivery happens after storage, which is safer and easier to track.

## Reliability Choice: Partial Data

One confirmed design choice is especially important.

The Daily Brief does not stop just because one or more instruments are missing.

Instead, the workflow:

- marks instruments as `available` or `unavailable`;
- passes `availability_status` and `availability_summary` into the prompt;
- lets the report continue with clear missing-data language.

This is a good example of practical automation engineering.

## Database Role

The SQL schema shows a clear split of responsibilities:

- `tc_pipeline_runs` - run status and timestamps
- `tc_raw_items` - raw source payloads
- `tc_normalized_facts` - cleaned facts for reuse
- `tc_llm_artifacts` - prompts and generated output
- `tc_reports` - final report records

## Why This Architecture Is Strong

- It separates ingestion, storage, generation, and delivery.
- It keeps an audit trail.
- It does not depend on one big black-box prompt.
- It handles partial data in a practical way.
- It is useful for both operators and end readers.

## Public Limits

This repository does not include:

- live credentials;
- infrastructure provisioning scripts;
- Docker or CI/CD files;
- runtime dashboards;
- internal environment details.

That limit is intentional for the public version.