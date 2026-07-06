# Trader Copilot Security Notes

## Scope

This document defines the publication boundary for the public repository version of Trader Copilot.

It does not describe private infrastructure in full detail. Its purpose is to explain what is safe to publish, what is intentionally excluded, and how future repository updates should be reviewed.

## Public-Safe Boundary

The repository is intended to expose engineering structure without exposing operational secrets.

Safe to publish in this repository:

- sanitized workflow structure;
- sanitized SQL schema;
- confirmed external public source endpoints used by the workflows;
- documentation derived from those artifacts.

Not safe to publish:

- tokens, API keys, passwords, or credential payloads;
- real chat IDs or credential identifiers tied to a live environment;
- real webhook URLs, webhook IDs, execution IDs, or run IDs;
- database connection strings or `.env` contents;
- production configuration files;
- internal infrastructure details that are not required for portfolio understanding.

## Confirmed Sanitization Approach

The current public-safe repository uses these protections:

- credential references are replaced with public placeholders;
- webhook identifiers are replaced with public placeholders;
- Telegram chat IDs are redacted;
- production-specific configuration is excluded;
- historical folders remain separate and are treated as read-only source material.

## Current Review Result

A repository-level review was performed before this documentation update.

At the time of review, the repository did not expose:

- secret values;
- personal email addresses;
- real chat IDs;
- connection strings;
- `.env` contents;
- production host or infrastructure credentials.

Public external source URLs remain visible because they are part of the real workflow behavior and are not private secrets.

## Review Checklist For Future Changes

Before publishing any new artifact, verify all of the following:

1. no credentials or tokens are present;
2. no real webhook URL or webhook ID is present;
3. no production connection string is present;
4. no personal data or client-specific data is present;
5. no internal infrastructure detail is exposed unless explicitly approved for publication;
6. every retained value is necessary for technical understanding.

## Practical Rule

If there is doubt about whether a value is safe, treat it as confidential and keep it out of the public repository until a dedicated review confirms otherwise.
