[Back to main README](../README.md) | [Docs Guide](README.md) | [Architecture](architecture.md) | [Security](security.md) | [Roadmap](project-roadmap.md)

# Trader Copilot Deployment Overview

## Scope

This document explains the runtime shape that is confirmed by the public-safe artifacts.

It is not a production runbook.

## What A Working Runtime Needs

The published workflows and schema show that Trader Copilot needs:

- an `n8n` instance;
- a PostgreSQL database;
- a Telegram credential for delivery;
- an OpenAI credential for the Daily Brief step;
- outbound HTTP access to the public data sources used by the workflows.

## Safe Setup Order

1. Create the PostgreSQL schema from `db/sprint2_mvp_tables.sql`.
2. Create the needed credentials inside `n8n`.
3. Import the sanitized workflows from `n8n/`.
4. Replace the public placeholders in a private local environment.
5. Test database writes and Telegram delivery.

## What This Public Repo Does Not Include

- Docker or Compose files
- infrastructure-as-code
- CI/CD workflows
- deployment scripts
- production environment variables
- private endpoints or live settings

## Important Note

The workflow files in this repository are sanitized.

That means they are useful for review, learning, and controlled import work. They are not ready for direct production use without private local setup.

## Best Next Improvement

The most useful next step for deployment quality would be a safe setup checklist with placeholders only.

That would improve repeatability without exposing secrets.