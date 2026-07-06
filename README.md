# Trader Copilot

Trader Copilot is an AI automation project that collects market data from multiple external sources, stores raw and normalized artifacts in PostgreSQL, generates a daily market brief with an LLM, and delivers the final result to Telegram.

This repository is a public-safe portfolio version of the project. It is built from real workflow exports and the real Sprint 2 SQL schema, while historical project folders remain separate and read-only.

## Why This Project Matters

Based on the confirmed workflows and schema included here, Trader Copilot is not just an AI text-generation demo. It is an end-to-end automation pipeline with four business-relevant goals:

- reduce manual market monitoring;
- consolidate fragmented data sources into one repeatable workflow;
- preserve an auditable trail of runs, source pulls, artifacts, and reports;
- turn structured inputs into a Telegram-ready daily brief.

For employers and clients, the stronger signal is the system design behind the output: orchestration, data normalization, persistence, resilience to partial data, and controlled AI-assisted report generation.

## Confirmed Scope

The current public-safe repository confirms the existence of two real `n8n` workflows:

1. `Trader Copilot - Collect Sources`
2. `Trader Copilot - Daily Brief`

The included SQL schema confirms the PostgreSQL tables used by the project:

- `tc_pipeline_runs`
- `tc_raw_items`
- `tc_normalized_facts`
- `tc_llm_artifacts`
- `tc_reports`

Together, these artifacts show that the project tracks pipeline runs, stores raw source payloads, normalizes reusable facts, saves LLM artifacts, and persists final report records.

## Confirmed Capabilities

The public-safe workflow exports show that Trader Copilot currently does all of the following:

- initializes and tracks workflow runs in PostgreSQL;
- collects market and macro data from multiple external sources;
- stores raw payloads and normalized facts separately;
- builds a structured analyst prompt for an LLM;
- generates a Russian-language Telegram-ready daily brief;
- stores generated artifacts and final report records;
- sends workflow outcomes to Telegram;
- finalizes workflow status with success, partial success, or failure states.

## Confirmed Data Sources

The workflow artifacts show usage of these real external sources:

- FRED
- Binance
- Coinbase
- GDELT
- TradingView market snapshot
- Frankfurter fallback FX rates
- Forex Factory calendar
- Google News RSS

## Engineering Highlights

The repository also captures several confirmed engineering decisions:

- The Daily Brief workflow was adapted to continue when some instruments are unavailable instead of failing outright.
- The workflow carries `availability_status` per instrument and an `availability_summary` block into the analyst prompt.
- The Daily Brief prompt is constrained to use only the provided JSON context and to state clearly when data is unavailable.
- The LLM output is stored alongside pipeline metadata instead of being treated as an ephemeral message only.

These are useful portfolio signals because they show reliability thinking, prompt discipline, and traceability rather than only API wiring.

## Architecture

High-level project documentation is available in:

- [Architecture](docs/architecture.md)
- [Roadmap](docs/project-roadmap.md)
- [Security](docs/security.md)
- [Deployment](docs/deployment.md)

## Repository Structure

```text
trader-copilot/
|- README.md
|- .gitignore
|- LICENSE
|- db/
|  `- sprint2_mvp_tables.sql
|- docs/
|  |- architecture.md
|  |- deployment.md
|  |- project-roadmap.md
|  `- security.md
`- n8n/
   |- trader-copilot-collect-sources.workflow.json
   `- trader-copilot-daily-brief.workflow.json
```

Directory purpose:

- `db/` contains the public-safe SQL schema derived from the historical project.
- `n8n/` contains sanitized workflow exports prepared for publication.
- `docs/` contains architecture, security, deployment, and roadmap documentation for the public portfolio version.

## What Is Included In This Version

This repository currently includes only the materials that are both real and safe to publish:

- sanitized workflow exports;
- sanitized SQL schema;
- documentation derived from confirmed historical artifacts.

## What Is Intentionally Excluded

This repository does not include:

- secrets, tokens, passwords, or credential values;
- real chat IDs, webhook IDs, or production connection strings;
- `.env` files or production-specific configuration;
- historical runtime dumps or internal infrastructure details;
- unsanitized exports from the working environment.

It also does not yet include containerization, CI/CD, infrastructure-as-code, or local bootstrap automation in this public-safe version.

## Portfolio Positioning

This repository is best read as a real automation case study in progress: a business-facing AI workflow that combines orchestration, data pipelines, persistence, prompt design, and outbound delivery.

The current public-safe version is intentionally narrow. It favors verifiable engineering evidence over polished demo claims.
