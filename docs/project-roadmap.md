# Trader Copilot Roadmap

## Purpose

This roadmap is designed for the public repository version of Trader Copilot. It separates what is already confirmed by real artifacts from the work that would make the project stronger as a long-term engineering portfolio.

## Confirmed Baseline

The current repository already provides:

- a real PostgreSQL schema;
- two sanitized `n8n` workflows;
- a public-safe project README;
- architecture, security, and deployment documentation.

## Recommended Development Priorities

### Phase 1: Public Repository Hardening

Goal: make the current repository easier to evaluate quickly by employers and clients.

- keep documentation aligned with the real workflow exports and schema;
- maintain a strict public-safe boundary for all future additions;
- add release tags when the public repository reaches stable milestones;
- document any future sanitization decisions in a repeatable way.

### Phase 2: Engineering Depth

Goal: make the repository more valuable as an engineering artifact, not just a workflow export.

- document source contracts and the role of each external feed;
- document expected report structure and report lifecycle states;
- add a migration strategy for schema evolution instead of keeping a single SQL snapshot only;
- externalize reusable Code-node logic into testable modules if the project continues to grow.

### Phase 3: Deployment Repeatability

Goal: reduce setup ambiguity without exposing infrastructure details.

- add a safe environment variable template with placeholders only;
- add an import checklist for the `n8n` workflows;
- add a reproducible local or VPS deployment path only when it can be documented without leaking sensitive information;
- document backup and restore expectations for PostgreSQL and workflow exports.

### Phase 4: Portfolio Strengthening

Goal: help non-technical reviewers understand business value faster.

- add sanitized screenshots after a dedicated review;
- add a short case-study narrative around the Daily Brief workflow;
- add change logs for major public milestones;
- add a concise before-and-after explanation of the partial-data reliability improvement.

## What To Avoid

To keep the repository strong and focused, avoid these traps:

- adding speculative features that are not backed by real project work;
- publishing raw runtime exports just to make the repository look bigger;
- mixing confidential infrastructure material into public documentation;
- expanding scope before the current pipeline is clearly documented and repeatable.

## Best Next Steps

If the goal is maximum portfolio impact with minimum extra complexity, the best next steps are:

1. keep the current public-safe repository clean and well documented;
2. add one or two more real sanitized artifacts only after security review;
3. improve repeatability and testing before adding new product scope.
