#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
ROOT_DIR=$(cd "$SCRIPT_DIR/.." && pwd)
ENV_FILE="$ROOT_DIR/config/private-skills.env"
RUN_SYNC=false

usage() {
  cat <<'EOF'
Usage: scripts/bootstrap-private-skills.sh [options]

Options:
  --env-file <path>   Path to env file (default: config/private-skills.env)
  --sync              Run sync-skills.sh --with-private after clone/pull
  -h, --help          Show this help
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --env-file)
      ENV_FILE="$2"
      shift 2
      ;;
    --sync)
      RUN_SYNC=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [ ! -f "$ENV_FILE" ]; then
  echo "Missing env file: $ENV_FILE" >&2
  echo "Create it from template: cp config/private-skills.env.example config/private-skills.env" >&2
  exit 1
fi

# shellcheck source=/dev/null
source "$ENV_FILE"

if [ -z "${PRIVATE_SKILLS_REPO:-}" ]; then
  echo "PRIVATE_SKILLS_REPO is required in $ENV_FILE" >&2
  exit 1
fi

PRIVATE_SKILLS_PATH="${PRIVATE_SKILLS_PATH:-$HOME/git/personal/agent-skills-private}"

if [ -d "$PRIVATE_SKILLS_PATH/.git" ]; then
  echo "Updating existing private skills repo: $PRIVATE_SKILLS_PATH"
  if git -C "$PRIVATE_SKILLS_PATH" ls-remote --exit-code --heads origin main >/dev/null 2>&1; then
    if git -C "$PRIVATE_SKILLS_PATH" rev-parse --verify HEAD >/dev/null 2>&1; then
      git -C "$PRIVATE_SKILLS_PATH" pull --ff-only
    else
      echo "Local repo has no commits yet; fetching origin/main."
      git -C "$PRIVATE_SKILLS_PATH" fetch origin main
      git -C "$PRIVATE_SKILLS_PATH" checkout -B main --track origin/main
    fi
  else
    echo "Remote has no main branch yet; skipping pull."
    echo "Create your first commit in $PRIVATE_SKILLS_PATH and push to origin."
  fi
else
  echo "Cloning private skills repo to: $PRIVATE_SKILLS_PATH"
  mkdir -p "$(dirname "$PRIVATE_SKILLS_PATH")"
  git clone "$PRIVATE_SKILLS_REPO" "$PRIVATE_SKILLS_PATH"
fi

echo "Private skills repo is ready at: $PRIVATE_SKILLS_PATH"

if [ "$RUN_SYNC" = true ]; then
  "$ROOT_DIR/scripts/sync-skills.sh" --with-private --env-file "$ENV_FILE"
fi
