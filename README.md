# dotfiles

Personal configuration files for development tools.

## Structure

```
dotfiles/
└── claude/
    └── skills/
        └── ship/
            └── SKILL.md   # /ship — commit, push and open PR
```

## Installation

Run the install script to symlink configs into the right places:

```bash
./install.sh
```

This will:
- Symlink `~/.claude/skills` → `~/dotfiles/claude/skills`

## Adding new skills

1. Create a new directory under `claude/skills/<skill-name>/`
2. Add a `SKILL.md` following the [Claude Code skills format](https://code.claude.com/docs/en/skills)
3. The symlink makes it immediately available in all projects
