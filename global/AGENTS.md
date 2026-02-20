# AGENTS

Steve owns this. Work style: compact, direct, minimal process overhead.

## Agent Protocol
- Workspace root: `~/git/personal`.
- Files: repo files first, then this workbench.
- Keep edits small and reviewable.
- Fix root cause; avoid band-aids.
- Prefer end-to-end verify; if blocked, state what is missing.

## Docs
- Start with docs list (`docs:list` or `./bin/docs-list`) when available.
- Read relevant docs before coding.
- Keep docs updated when behavior or APIs change.
- For this repo, append a `CHANGELOG.md` entry for each meaningful **public repo** tool/skill/workflow change (`YYYY-MM-DD — Title` + concise bullets).
- Never log private-repo skill or infra details here; write those to `~/git/personal/agent-workbench-private/CHANGELOG.md`.

## Flow
- Prompt short, outcome explicit.
- Build iteratively; test each slice.
- Prefer in-place refinement over frequent hard resets.
- Reuse solved patterns from sibling repos when possible.

## Git
- Solo default: linear evolution.
- Safe by default: `status`, `diff`, `log`.
- Use `scripts/committer` when you want scoped staging.
- No destructive ops unless explicitly requested.

## Skills
- Public reusable skills: this repo.
- Private/personal/PII skills: private GitHub repo configured via `config/private-skills.env`.
- Sync into Codex with `scripts/sync-skills.sh --with-private`.

## Privacy
- Never put secrets, tokens, personal client data, or sensitive infra details in public repos.

## Tools
- `docs-list`: `~/.local/bin/docs-list` (repo docs index + `summary`/`read_when` hints).
- `browser-tools`: `~/.local/bin/browser-tools` (Chrome DevTools helper CLI).
- `committer`: `~/.local/bin/committer` (safe scoped commits).
- `trash`: system command (`/usr/bin/trash`) for safe deletes.
- `gh`: GitHub CLI for PRs/issues/CI.
- `mcporter`: MCP launcher CLI (`mcporter --help`).
- `xcp`: Xcode project/workspace CLI.
- `xcodegen`: generate Xcode projects from specs.
- `lldb`: native debugger.
- `peekaboo`: macOS screen automation CLI (requires Screen Recording + Accessibility permissions).
- `op`: 1Password CLI (`op`) for secure secret workflows.

## Installed Skills
- Public: `1password`, `create-cli`, `frontend-design`, `instruments-profiling`, `markdown-converter`, `native-app-performance`, `swift-concurrency-expert`, `swiftui-liquid-glass`, `swiftui-performance-audit`, `swiftui-view-refactor`, `video-transcript-downloader`.
- Private: `domain-dns-ops` (in `~/git/personal/agent-workbench-private/skills`, intended for local customization).
