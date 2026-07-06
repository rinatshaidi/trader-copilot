# Trader Copilot

Trader Copilot is an AI automation project for market data collection and daily brief delivery.

It collects data from public sources, stores raw and structured records in PostgreSQL, builds a daily market brief with an LLM, and sends the final text to Telegram.

This public repository is a safe portfolio version of the project. It is small on purpose. It includes only real project artifacts that were reviewed for public release.

## Quick Facts

- Focus: AI automation for market data and daily reporting
- Main tools: `n8n`, `PostgreSQL`, `OpenAI`, `Telegram`
- Public repo includes: sanitized workflows, real SQL schema, focused docs
- Public repo excludes: secrets, live infrastructure details, raw runtime data

## Why This Project Matters

This project is more than a prompt demo.

It shows a full automation flow:

- data collection from several public sources;
- raw and normalized storage in PostgreSQL;
- LLM-based report generation;
- final delivery to Telegram;
- run tracking and report persistence.

It also shows an important engineering choice: the Daily Brief can continue even when some market instruments are missing. The workflow marks them as unavailable instead of failing too early.

## What The System Does

### 1. Collect Sources

The `Trader Copilot - Collect Sources` workflow:

- starts a pipeline run;
- pulls data from public market and macro sources;
- stores raw payloads;
- stores normalized facts;
- finalizes the run;
- sends a short Telegram summary.

### 2. Daily Brief

The `Trader Copilot - Daily Brief` workflow:

- starts on schedule or webhook;
- collects live market, calendar, and news context;
- builds a structured analyst prompt;
- generates the report with an LLM;
- stores the artifact and final report;
- sends the final brief to Telegram.

## Architecture At A Glance

```mermaid
flowchart LR
    A[Collect Sources workflow] --> B[Public market sources]
    B --> C[(PostgreSQL)]
    D[Daily Brief workflow] --> E[Public market, calendar, and news sources]
    E --> D
    C --> D
    D --> F[OpenAI model node]
    F --> G[(LLM artifacts)]
    D --> H[(Reports)]
    H --> I[Telegram delivery]
```

Simple flow:

1. One workflow collects and stores source data.
2. Another workflow builds the daily brief.
3. PostgreSQL keeps runs, facts, artifacts, and reports.
4. Telegram is the final delivery channel.

## Confirmed Data Sources

The public-safe workflow files confirm these real sources:

- FRED
- Binance
- Coinbase
- GDELT
- TradingView market snapshot
- Frankfurter fallback FX rates
- Forex Factory calendar
- Google News RSS

## Confirmed Data Model

The SQL schema confirms these PostgreSQL tables:

- `tc_pipeline_runs`
- `tc_raw_items`
- `tc_normalized_facts`
- `tc_llm_artifacts`
- `tc_reports`

These tables show a clear split between run tracking, raw inputs, normalized facts, LLM output, and final reports.

## Real Artifacts In This Repo

- [Collect Sources workflow](n8n/trader-copilot-collect-sources.workflow.json)
- [Daily Brief workflow](n8n/trader-copilot-daily-brief.workflow.json)
- [Sprint 2 SQL schema](db/sprint2_mvp_tables.sql)
- [Docs guide](docs/README.md)

## Documentation

Recommended reading order:

1. [Docs Guide](docs/README.md)
2. [Architecture](docs/architecture.md)
3. [Deployment](docs/deployment.md)
4. [Security](docs/security.md)
5. [Roadmap](docs/project-roadmap.md)

## Repository Structure

```text
trader-copilot/
|- README.md
|- .gitignore
|- LICENSE
|- db/
|  `- sprint2_mvp_tables.sql
|- docs/
|  |- README.md
|  |- architecture.md
|  |- deployment.md
|  |- project-roadmap.md
|  `- security.md
`- n8n/
   |- trader-copilot-collect-sources.workflow.json
   `- trader-copilot-daily-brief.workflow.json
```

## Public-Safe Scope

This repository includes only materials that are both real and safe to publish:

- sanitized workflow exports;
- sanitized SQL schema;
- focused documentation based on confirmed artifacts.

This repository does not include:

- tokens, passwords, or API keys;
- real chat IDs, webhook IDs, or connection strings;
- `.env` files or production configuration;
- raw runtime dumps or internal infrastructure details.

## Why This Repo Works As A Portfolio Piece

For a hiring manager, the value is not only the final brief.

The value is the system around it:

- multi-step workflow design;
- separation between raw data and normalized facts;
- stored LLM artifacts and stored final reports;
- safe public packaging of a real project;
- a clear example of reliability work around partial data.

## Current Boundaries

This public repository does not claim more than the current artifacts prove.

It does not yet include local bootstrap automation, Docker files, CI/CD, or full infrastructure setup. Those parts should be added only when they can be published safely.