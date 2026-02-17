---
name: plan-issue
description: Read a GitHub issue, analyse what it asks for, explore the relevant codebase, and produce a detailed implementation plan ready for approval.
argument-hint: "<github-issue-url>"
allowed-tools: Bash, Read, Glob, Grep
---

Read the GitHub issue at `$ARGUMENTS`, explore the codebase to understand the current state, then produce a complete implementation plan.

## Step 1 — Fetch the issue

Use the `gh` CLI to fetch the issue content (title, body, labels, comments):

```bash
gh issue view <issue-number> --repo <owner>/<repo> --comments
```

Extract from the URL:
- `owner/repo` — e.g. `https://github.com/MatiasMunoz/account_api/issues/50` → `MatiasMunoz/account_api`
- `issue-number` — e.g. `50`

## Step 2 — Understand the issue

Read the issue carefully and identify:
- **What** is broken or missing (root cause if it's a bug; desired behaviour if it's a feature)
- **Which files/packages** are likely involved based on the description
- **Acceptance criteria** listed in the issue
- **Scope** (what's explicitly in and out)
- **Dependencies or risks** mentioned

## Step 3 — Explore the codebase

Based on what the issue mentions, search the codebase for the relevant code. Run searches in parallel where possible:

- Use `Grep` to find the error messages, function names, or types mentioned in the issue
- Use `Glob` to find files in the relevant packages
- Use `Read` to read the key files in full

Focus on:
1. The files that need to change (services, ports, repos, handlers, domain)
2. The files that consume them (so you can predict ripple effects)
3. Existing patterns in the codebase that the solution should follow (e.g. how other repos implement a similar method, how migrations are numbered)

## Step 4 — Produce the implementation plan

Write a structured plan in markdown. The plan must include:

### Title
`# Plan: Issue #<N> — <issue title>`

### Context (2–4 sentences)
What is the current state? What is broken/missing and why?

### Architecture decision (if applicable)
If the issue involves a design choice, explain the chosen approach and why (vs alternatives).

### Changes by file
For **every file that needs to change**, list:
- File path (relative to repo root)
- Whether it's new or modified
- Exactly what changes: new struct fields, new methods, removed methods, updated SQL, etc.
- Include short code snippets where the change is non-obvious

Group files by layer (domain → ports → services → repository → handler → cmd/main.go → tests → migrations → docs).

### Migration (if applicable)
- Migration filename with next sequence number (check existing migrations to determine it)
- The SQL statements needed (CREATE, ALTER, UPDATE for backfill, constraints)

### Tests to add or update
- Which existing test files need updating and what to change
- Which new test files to create and what cases to cover

### Verification steps
```bash
go build ./...
go test ./...
```
Plus any manual curl commands to verify the fix end-to-end.

### Critical files list
A flat list of all files that will be touched, for quick reference.

## Step 5 — Present the plan

Output the full plan as markdown. Be specific — the plan should be detailed enough that it can be implemented without re-reading the issue or re-exploring the codebase.

Do NOT start implementing. Do NOT create branches or edit files. Only plan.
