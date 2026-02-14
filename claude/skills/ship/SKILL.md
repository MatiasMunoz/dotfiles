---
name: ship
description: Stage changes, commit, push, and open a Pull Request on GitHub. Follows the project's commit message conventions and PR template.
argument-hint: "[optional commit message or scope hint]"
disable-model-invocation: true
allowed-tools: Bash, Read, Glob
---

Commit, push, and open a Pull Request for the current branch following the project conventions.

## Step 1 — Gather context

Run these commands in parallel to understand the current state:

- `git status` — see staged and unstaged changes
- `git diff HEAD` — see all changes
- `git log --oneline -5` — see recent commits to match the message style
- `git branch --show-current` — get the current branch name
- `git log main..HEAD --oneline` — see all commits that will be included in the PR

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

## Step 5 — Create the Pull Request

Use `gh pr create` with the following body template. Use a HEREDOC to preserve formatting:

```bash
gh pr create --title "<type>(<scope>): <short description>" --body "$(cat <<'EOF'
## Summary

- <bullet: what changed and why>
- <bullet: what changed and why>

## Closes

- Closes #<issue-number>  ← omit this section if no related issue

## Notes

<optional: migration steps, breaking changes, TODOs still pending, etc.>
EOF
)"
```

**Rules for the PR**:
- Title matches the commit subject (or summarises all commits if there are several)
- Body bullets focus on the **why**, not a repeat of the diff
- **NEVER add a `Co-Authored-By` or `Generated with Claude Code` line** anywhere in the PR title or body
- If the branch name contains an issue number (e.g. `41-refactor-…`), link it in the Closes section
- Keep the body concise — two to five bullets is ideal

## Step 6 — Report back

Print the PR URL so the user can review it immediately.
