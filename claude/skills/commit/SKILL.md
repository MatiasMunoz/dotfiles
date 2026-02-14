---
name: commit
description: Stage changes, commit, and push to the current branch. Follows the project's commit message conventions.
argument-hint: "[optional commit message or scope hint]"
disable-model-invocation: true
allowed-tools: Bash, Read, Glob
---

Stage, commit, and push the current changes following the project conventions.

## Step 1 — Gather context

Run these commands in parallel to understand the current state:

- `git status` — see staged and unstaged changes
- `git diff HEAD` — see all changes
- `git log --oneline -5` — see recent commits to match the message style
- `git branch --show-current` — get the current branch name

## Step 2 — Format the commit message

Use **Conventional Commits** style, matching the project's history:

```
<type>(<optional scope>): <short description>

<optional body — explain the WHY, not the WHAT>
```

**Types**: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`, `perf`

**Rules**:
- First line ≤ 72 characters
- Body optional; use it when the reason behind the change isn't obvious
- **NEVER add a `Co-Authored-By` line** — not in the subject, not in the body, not anywhere

If the user passed `$ARGUMENTS`, treat it as a hint for the scope or message.

## Step 3 — Stage and commit

Stage relevant files (prefer specific paths over `git add -A` to avoid accidental inclusion of `.env` or binary files). Then commit:

```bash
git commit -m "$(cat <<'EOF'
<type>(<scope>): <description>

<optional body>
EOF
)"
```

**Do NOT include `Co-Authored-By` in the commit message.**

## Step 4 — Push

```bash
git push -u origin HEAD
```

## Step 5 — Report back

Print the branch name and confirm the push was successful.
