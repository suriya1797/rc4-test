---
name: github
description: Connect to and operate on GitHub using your personal authenticated GitHub CLI (gh). Use whenever a task needs GitHub access — reading/creating issues or PRs, checking CI status, cloning/browsing repos, managing releases — instead of guessing at REST calls or URLs.
---

# GitHub (via `gh` CLI)

This skill uses the **GitHub CLI (`gh`)**, authenticated with your personal GitHub account, as the only way to talk to GitHub. Never call the GitHub REST/GraphQL API directly with raw tokens or curl — `gh` already handles auth and pagination.

## 1. Verify the connection first

Before doing anything else, confirm `gh` is installed and authenticated:

```bash
gh auth status
```

- If it reports **not logged in**, authenticate with your personal account:
  ```bash
  gh auth login
  ```
  Follow the interactive prompts (choose GitHub.com, HTTPS, and authenticate via browser — you can log in with the Gmail address tied to your GitHub account). Do not attempt to script around this — it's an interactive, user-driven step.
- If already authenticated, `gh auth status` prints the logged-in account and token scopes — check the scopes cover what the task needs (e.g. `repo`) before proceeding.

## 2. Common operations

Once authenticated, `gh` works from within any repo directory (or with `--repo owner/name` from anywhere):

```bash
# Issues
gh issue list --repo owner/name
gh issue view 123 --repo owner/name
gh issue create --title "..." --body "..." --repo owner/name

# Pull requests
gh pr list --repo owner/name
gh pr view 456 --repo owner/name
gh pr create --title "..." --body "..." --base main
gh pr checks 456

# Repo info
gh repo view owner/name
gh repo list --limit 50            # your own repos

# Releases
gh release list --repo owner/name
```

## 3. Guidance

- Prefer the purpose-built `gh` subcommand (`gh issue`, `gh pr`, `gh repo`, `gh release`, `gh workflow`) over `gh api` — reserve `gh api` for endpoints with no dedicated subcommand.
- Never print or log the token from `gh auth token` — if a task needs a raw token (e.g. for a non-`gh` tool), fetch it just-in-time with `gh auth token` and pass it directly to that tool's stdin/env without echoing it.
- Destructive actions (`gh pr merge`, `gh release delete`, `gh repo delete`, force-pushing) still require explicit user confirmation per standard safety practice — being authenticated is not the same as being authorized to act.
