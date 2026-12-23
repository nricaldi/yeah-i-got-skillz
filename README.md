# yeah-i-got-skillz

Personal cross-agent skills repository following the [Agent Skills](https://agentskills.io) standard (`skills/<skill-name>/SKILL.md`).
Influenced by https://github.com/t3dotgg/tstack

## Install

```bash
chmod +x install.sh
./install.sh
```

What `install.sh` does:
- Symlinks each `skills/<name>` directory into:
  - `~/.agents/skills/<name>`
  - `~/.claude/skills/<name>`
- Creates `~/.gemini/config/skills.json` (if missing) pointing to `~/.agents/skills` for Antigravity (`agy`).

Because per-skill symlinks are used, third-party skills in `~/.agents/skills` and
`~/.claude/skills` are left untouched, and edits in this repo take effect immediately everywhere.

## Creating a New Skill

Create `skills/<skill-name>/SKILL.md`:

```markdown
---
name: my-skill
description: Describe what this skill does and when the agent should use it.
---

# My Skill

Step-by-step instructions...
```

Then re-run `./install.sh` to symlink the new skill.
