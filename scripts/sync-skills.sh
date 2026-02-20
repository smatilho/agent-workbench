#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
ROOT_DIR=$(cd "$SCRIPT_DIR/.." && pwd)

WITH_PRIVATE=false
DRY_RUN=false
ENV_FILE="$ROOT_DIR/config/private-skills.env"
TARGET_DIR="${CODEX_HOME:-$HOME/.codex}/skills"
PRIVATE_PATH_OVERRIDE=""

usage() {
  cat <<'EOF'
Usage: scripts/sync-skills.sh [options]

Options:
  --with-private           Include private skills from private repo config.
  --env-file <path>        Path to private skills env file.
  --private-path <path>    Override private repo path.
  --target <path>          Override Codex skills target path.
  --dry-run                Show actions without copying.
  -h, --help               Show this help.
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --with-private)
      WITH_PRIVATE=true
      shift
      ;;
    --env-file)
      ENV_FILE="$2"
      shift 2
      ;;
    --private-path)
      PRIVATE_PATH_OVERRIDE="$2"
      shift 2
      ;;
    --target)
      TARGET_DIR="$2"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=true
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

copy_skill_root() {
  local source_root="$1"
  local label="$2"
  if [ ! -d "$source_root" ]; then
    echo "Skipping $label (missing directory): $source_root"
    return
  fi

  local copied=0
  for skill_dir in "$source_root"/*; do
    [ -d "$skill_dir" ] || continue
    [ -f "$skill_dir/SKILL.md" ] || continue

    local skill_name
    skill_name=$(basename "$skill_dir")
    local dest="$TARGET_DIR/$skill_name"

    if [ "$DRY_RUN" = true ]; then
      echo "[dry-run] $label: $skill_name -> $dest"
    else
      mkdir -p "$dest"
      rsync -a "$skill_dir/" "$dest/"
      echo "$label: synced $skill_name"
    fi
    copied=$((copied + 1))
  done

  if [ "$copied" -eq 0 ]; then
    echo "No skills found in $source_root"
  fi
}

mkdir -p "$TARGET_DIR"

copy_skill_root "$ROOT_DIR/skills/public" "public"

if [ "$WITH_PRIVATE" = true ]; then
  if [ -f "$ENV_FILE" ]; then
    # shellcheck source=/dev/null
    source "$ENV_FILE"
  fi

  PRIVATE_SKILLS_PATH="${PRIVATE_PATH_OVERRIDE:-${PRIVATE_SKILLS_PATH:-}}"
  PRIVATE_SKILLS_SUBDIR="${PRIVATE_SKILLS_SUBDIR:-skills}"

  if [ -z "$PRIVATE_SKILLS_PATH" ]; then
    echo "Private path not set. Configure $ENV_FILE or use --private-path." >&2
    exit 1
  fi

  copy_skill_root "$PRIVATE_SKILLS_PATH/$PRIVATE_SKILLS_SUBDIR" "private"
fi

echo "Skill sync complete. Target: $TARGET_DIR"

