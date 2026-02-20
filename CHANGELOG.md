---
summary: Timeline of workflow, tooling, and skill changes for this repo.
---

# Changelog

## 2026-02-20 — Remove Paid Image Tooling
- Removed `nanobanana` from the public workbench:
  - deleted `scripts/nanobanana`
  - deleted `bin/nanobanana`
  - removed install wiring from `scripts/install-global.sh`
  - removed mention from `global/AGENTS.md`
- Kept the rest of the workflow/tooling intact.

## 2026-02-19 — Initial Workbench Setup
- Bootstrapped the repo structure to mirror Pete's lean workflow style.
- Added global AGENTS flow, helper scripts (`browser-tools`, `committer`, `docs-list`, `trash.ts`), and installer/sync scripts.
- Added private skills repo pointer workflow for cross-device setup.
- Added public skills set plus private skill sync support.
