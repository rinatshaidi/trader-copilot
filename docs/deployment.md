# Trader Copilot Deployment Notes

## Scope

This document describes the deployment shape that is directly implied by the public-safe artifacts in this repository.

It is intentionally not a production runbook. The goal is to explain how the project fits together operationally without exposing secrets or private infrastructure.

## Confirmed Runtime Components

The included workflow exports and schema show that a working Trader Copilot runtime requires:

- an `n8n` instance;
- a PostgreSQL database;
- a Telegram credential for outbound delivery;
- an OpenAI credential for the Daily Brief generation step;
- outbound HTTP access to the public data sources used by the workflows.

## Confirmed Deployment Sequence

Based on the artifacts in this repository, the deployment flow looks like this:

1. create the PostgreSQL schema from `db/sprint2_mvp_tables.sql`;
2. create the required credentials inside `n8n`;
3. import the sanitized workflows from `n8n/`;
4. replace public placeholders with environment-specific private values locally;
5. activate the workflows and validate database writes plus Telegram delivery.

## What Is Intentionally Missing

This repository does not currently include:

- Docker or Compose files;
- infrastructure-as-code;
- deployment scripts;
- CI/CD workflows;
- production environment variables;
- private endpoint configuration.

That omission is intentional. The current public repository is meant to document the real application shape first, then add repeatable automation only when it can be done safely.

## Deployment Considerations

- The public workflow files are sanitized, so they are not drop-in production files.
- Placeholder credential references must be mapped to real local credentials in a private environment.
- Placeholder webhook values must be replaced locally and should not be copied into a live system as-is.
- The Daily Brief workflow is designed to tolerate missing market instruments, but deployment validation should still confirm source availability and downstream delivery.

## Recommended Next Improvement

The highest-value next deployment improvement would be a safe bootstrap layer with placeholders only:

- an environment variable template without secrets;
- an import checklist for `n8n`;
- a deployment checklist for PostgreSQL setup and workflow validation.

That would improve repeatability without weakening the current security boundary.
