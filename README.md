# Trader Copilot

Trader Copilot is an AI automation project for collecting market data, storing raw and normalized artifacts, generating a daily market brief, and delivering the final report to Telegram.

This repository is the new public-safe local foundation for the project. Historical project materials exist separately and remain read-only. This version now includes sanitized copies of real workflow and SQL artifacts prepared for public publication.

## Current Status

This is the first public-safe working repository version.

- The project structure has been created.
- The repository documentation is based on real historical materials.
- Sanitized workflow files are included in `n8n/`.
- A sanitized SQL schema file is included in `db/`.
- Raw historical exports, runtime details, and confidential infrastructure data are not included.

## Included In This Version

The repository currently includes these public-safe artifacts derived from the historical project:

- `db/sprint2_mvp_tables.sql`
- `n8n/trader-copilot-collect-sources.workflow.json`
- `n8n/trader-copilot-daily-brief.workflow.json`

## What Is Confirmed From Historical Materials

The historical project contains two real `n8n` workflows:

1. `Trader Copilot - Collect Sources`
2. `Trader Copilot - Daily Brief`

The source-collection workflow includes these stages:

1. Initialize a run
2. Collect source data
3. Insert raw records into PostgreSQL
4. Insert normalized facts into PostgreSQL
5. Finalize the run
6. Build a Telegram summary message
7. Send the result to Telegram

The daily-brief workflow includes these stages:

1. Initialize a publication run
2. Collect live market and news data
3. Build an analyst prompt
4. Generate the report with an LLM
5. Store the generated artifact and report in PostgreSQL
6. Send the published brief to Telegram
7. Mark the report as published
8. Finalize the workflow run

## Confirmed Data Sources

Historical materials show that the project used these sources in working workflows:

- FRED
- Binance
- Coinbase
- GDELT
- TradingView market snapshot
- Frankfurter fallback FX rates
- Forex Factory calendar
- Google News RSS

## Confirmed Data Model

The historical SQL schema defines these PostgreSQL tables:

- `tc_pipeline_runs`
- `tc_raw_items`
- `tc_normalized_facts`
- `tc_llm_artifacts`
- `tc_reports`

These tables show that the project tracks pipeline runs, stores raw source payloads, normalizes market facts, persists LLM artifacts, and saves final reports.

## Confirmed Engineering Decisions

Historical project evidence also confirms these implementation details:

- The daily brief workflow was updated to continue when some instruments are unavailable instead of failing outright.
- The workflow uses `availability_status` per instrument and an `availability_summary` block to support partial-data publication.
- The `n8n` Code-node HTTP adapter had to normalize object, string, and buffer-like responses before parsing.
- The project reached a verified successful Daily Brief publication after these fixes.

## Repository Layout

This public-safe repository version currently contains:

```text
trader-copilot/
|- README.md
|- .gitignore
|- LICENSE
|- db/
|  `- sprint2_mvp_tables.sql
|- docs/
`- n8n/
   |- trader-copilot-collect-sources.workflow.json
   `- trader-copilot-daily-brief.workflow.json
```

Directory purpose:

- `docs/` will hold additional project documentation prepared from real historical materials
- `n8n/` contains sanitized workflow exports for publication
- `db/` contains the sanitized SQL schema prepared from the historical project

## What Is Intentionally Excluded Right Now

This repository does not include raw historical exports, credentials, webhook details, internal identifiers, runtime dumps, or infrastructure-specific configuration.

Those materials remain outside the public-safe repository and should only be handled through explicit security review before any future publication decision.
