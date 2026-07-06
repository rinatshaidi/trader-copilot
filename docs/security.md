[Back to main README](../README.md) | [Docs Guide](README.md) | [Architecture](architecture.md) | [Deployment](deployment.md) | [Roadmap](project-roadmap.md)

# Trader Copilot Security Notes

## Main Rule

This public repository shows project structure, not private operations.

If there is any doubt about a value, it should stay out of the public repo.

## Safe To Publish

- sanitized workflow structure;
- sanitized SQL schema;
- public source endpoints that are part of the real workflow logic;
- documentation based on confirmed artifacts.

## Not Safe To Publish

- tokens, API keys, passwords, or secret payloads;
- real chat IDs;
- real webhook URLs or webhook IDs;
- live database connection strings;
- `.env` contents;
- private infrastructure details;
- production-only configuration.

## What Was Removed Or Hidden

The current public version uses these protections:

- credential references were replaced with public placeholders;
- webhook identifiers were replaced with public placeholders;
- Telegram chat IDs were redacted;
- production-specific configuration was not included;
- historical project folders stay outside this repo and remain read-only.

## Current Review Result

At the time of the latest review, this repository did not expose:

- personal email addresses;
- real chat IDs;
- secret values;
- connection strings;
- `.env` contents;
- production host or infrastructure credentials.

Public source URLs remain visible because they are part of the real workflow behavior and are not private secrets.

## Review Checklist For Future Changes

Before publishing any new file, confirm all of the following:

1. no credentials or tokens are present;
2. no real webhook value is present;
3. no live connection string is present;
4. no personal or client data is present;
5. no internal infrastructure detail is exposed;
6. every kept value is needed for technical understanding.