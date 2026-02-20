---
summary: "How to keep private skills in a separate private GitHub repository."
read_when:
  - You need private/personal skill instructions across multiple devices.
  - You are setting up a new machine for Codex workflows.
---
# Private Skills Repo

Use a dedicated private GitHub repo for sensitive or personal skills.

## Recommended private repo structure

```text
agent-skills-private/
└── skills/
    ├── mac-studio-ops/
    │   └── SKILL.md
    ├── personal-finance-ops/
    │   └── SKILL.md
    └── private-client-playbook/
        └── SKILL.md
```

## Bootstrap steps

1. Create a private repo on GitHub (for example: `agent-skills-private`).
2. Copy env template and fill in values:

```bash
cp config/private-skills.env.example config/private-skills.env
$EDITOR config/private-skills.env
```

3. Clone or update private repo locally:

```bash
./scripts/bootstrap-private-skills.sh
```

4. Sync public + private skills into Codex:

```bash
./scripts/sync-skills.sh --with-private
```

## Why this pattern

- One source of truth for private skills across all machines.
- No private context in public git history.
- Public repo still contains setup logic and repeatable bootstrap instructions.

