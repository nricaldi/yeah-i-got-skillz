#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_SKILLS="$REPO_ROOT/skills"

TARGETS=(
  "$HOME/.agents/skills"
  "$HOME/.claude/skills"
)

if [ ! -d "$REPO_SKILLS" ]; then
  echo "Skills directory not found: $REPO_SKILLS" >&2
  exit 1
fi

linked=0
for target in "${TARGETS[@]}"; do
  mkdir -p "$target"
  for skill in "$REPO_SKILLS"/*/; do
    [ -f "$skill/SKILL.md" ] || continue
    skill_path="${skill%/}"
    name="$(basename "$skill_path")"
    dest="$target/$name"

    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
      echo "Skipping $dest (exists and is not a symlink)" >&2
      continue
    fi

    ln -sfn "$skill_path" "$dest"
    echo "Linked $dest -> $skill_path"
    linked=$((linked + 1))
  done
done

if [ "$linked" -eq 0 ]; then
  echo "No skills found in $REPO_SKILLS (add skills/<name>/SKILL.md and re-run)."
fi

GEMINI_CONFIG_DIR="$HOME/.gemini/config"
GEMINI_SKILLS_JSON="$GEMINI_CONFIG_DIR/skills.json"

mkdir -p "$GEMINI_CONFIG_DIR"
if [ ! -f "$GEMINI_SKILLS_JSON" ]; then
  cat > "$GEMINI_SKILLS_JSON" <<'EOF'
{
  "entries": [
    { "path": "~/.agents/skills" }
  ]
}
EOF
  echo "Created $GEMINI_SKILLS_JSON"
elif ! grep -q "~/.agents/skills" "$GEMINI_SKILLS_JSON"; then
  echo "Note: $GEMINI_SKILLS_JSON already exists. Add { \"path\": \"~/.agents/skills\" } to its \"entries\" array if not already configured."
else
  echo "Verified $GEMINI_SKILLS_JSON already includes ~/.agents/skills"
fi
