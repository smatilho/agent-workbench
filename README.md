# Agent Workbench

This repo mirrors the lean `agent-scripts` workflow:

- one shared AGENTS file
- a small set of helper scripts
- optional `docs:list` habit
- skills as reusable building blocks

Only major extension: private skills repo pointer for cross-device use.

## Changelog

- `CHANGELOG.md` is maintained in reverse-chronological order.
- This public changelog is only for changes inside `agent-workbench` (public repo).
- Private skill/infrastructure updates belong in `~/git/personal/agent-workbench-private/CHANGELOG.md`.
- Add one entry per meaningful tool/skill/workflow change using:
  - `## YYYY-MM-DD — Title`
  - concise bullet points describing what changed and why it matters.

## Components and whether you need them

1. `global/AGENTS.md`  
Purpose: global behavior contract for your agent.
Need: yes.

2. `scripts/docs-list.ts` + `bin/docs-list`  
Purpose: force docs-first context in larger repos.
Need: yes for medium/large projects, optional for tiny throwaway projects.

3. `scripts/committer`  
Purpose: safe scoped commits (stage only listed files).
Need: optional, useful safety guard.

4. `scripts/install-global.sh`  
Purpose: sync global AGENTS to `~/AGENTS.md`.
Need: yes once per machine.

5. `scripts/bootstrap-private-skills.sh`  
Purpose: clone/update your private skills repo on any device.
Need: yes (your requested feature).

6. `scripts/sync-skills.sh`  
Purpose: copy public skills and optionally private skills into `~/.codex/skills`.
Need: yes if you use custom skills.

7. `config/private-skills.env.example`  
Purpose: machine-local pointer to your private GitHub repo.
Need: yes for private skills.

8. `docs/private-skills-repo.md`  
Purpose: minimal setup reference.
Need: optional.

TypeScript note: `bin/docs-list` runs via `tsx` (fallbacks: `bunx`, `npx`).

## Setup (complete)

1. Install global instructions:

```bash
./scripts/install-global.sh
```

2. Configure private repo pointer:

```bash
cp config/private-skills.env.example config/private-skills.env
$EDITOR config/private-skills.env
```

3. Clone/update private repo:

```bash
./scripts/bootstrap-private-skills.sh
```

4. Sync skills into Codex:

```bash
./scripts/sync-skills.sh --with-private
```

## Recommended private repo layout

```text
agent-skills-private/
└── skills/
    └── your-skill-name/
        └── SKILL.md
```
