---
name: jira
description: Connect to and operate on your personal Jira (Atlassian) site using your own credentials from environment variables. Use whenever a task needs Jira access — searching, reading, creating, or updating issues, adding comments, transitioning tickets — instead of guessing at endpoints or asking the user to paste ticket data manually.
---

# Jira (REST API, personal account)

This skill talks to Jira Cloud's REST API (`v3`) using your personal credentials supplied via environment variables. Never hardcode credentials, URLs, or tokens in code or files — always read them from the environment at call time.

## 1. Required credentials

| Variable | Meaning |
|---|---|
| `JIRA_URL` | Base URL of your Jira site, e.g. `https://your-site.atlassian.net` |
| `JIRA_EMAIL` | The Gmail address you use to log into Jira |
| `JIRA_API_TOKEN` | API token for that account, generated at https://id.atlassian.com/manage-profile/security/api-tokens (Jira Cloud uses Basic auth with email:token, not a bearer token or your Gmail password) |

Load them automatically — check environment variables first, then fall back to the local credentials file at `.claude/skills/jira/.env` (gitignored, `chmod 600`, never committed):

```bash
if [ -z "$JIRA_URL" ] || [ -z "$JIRA_EMAIL" ] || [ -z "$JIRA_API_TOKEN" ]; then
  [ -f .claude/skills/jira/.env ] && source .claude/skills/jira/.env
fi
[ -n "$JIRA_URL" ] && [ -n "$JIRA_EMAIL" ] && [ -n "$JIRA_API_TOKEN" ] && echo "Jira creds present" || echo "Missing Jira creds"
```

If still missing, stop and tell the user which ones — do not prompt them to paste a raw token into chat. Tell them to either export the three vars in their shell, or create `.claude/skills/jira/.env` themselves with those three lines (`KEY="value"` format, one per line).

## 2. Auth pattern

Jira Cloud REST API uses HTTP Basic auth with `email:api_token`. Build the header per call, never store the encoded value in a file:

```bash
curl -s -u "$JIRA_EMAIL:$JIRA_API_TOKEN" \
  -H "Accept: application/json" \
  "$JIRA_URL/rest/api/3/myself"
```

A successful call to `/rest/api/3/myself` confirms the connection is live — use this as the first sanity check in any Jira task.

## 3. Common operations

```bash
# Search issues (JQL)
curl -s -u "$JIRA_EMAIL:$JIRA_API_TOKEN" -H "Accept: application/json" \
  -G "$JIRA_URL/rest/api/3/search" \
  --data-urlencode "jql=project = ABC AND status = \"In Progress\"" \
  --data-urlencode "maxResults=25"

# Get a single issue
curl -s -u "$JIRA_EMAIL:$JIRA_API_TOKEN" -H "Accept: application/json" \
  "$JIRA_URL/rest/api/3/issue/ABC-123"

# Create an issue
curl -s -u "$JIRA_EMAIL:$JIRA_API_TOKEN" -H "Content-Type: application/json" -X POST \
  "$JIRA_URL/rest/api/3/issue" \
  -d '{
    "fields": {
      "project": {"key": "ABC"},
      "summary": "Issue summary",
      "issuetype": {"name": "Task"},
      "description": {
        "type": "doc", "version": 1,
        "content": [{"type": "paragraph", "content": [{"type": "text", "text": "Description body"}]}]
      }
    }
  }'

# Add a comment
curl -s -u "$JIRA_EMAIL:$JIRA_API_TOKEN" -H "Content-Type: application/json" -X POST \
  "$JIRA_URL/rest/api/3/issue/ABC-123/comment" \
  -d '{"body": {"type": "doc", "version": 1, "content": [{"type": "paragraph", "content": [{"type": "text", "text": "Comment text"}]}]}}'

# Transition an issue (e.g. move to "Done")
curl -s -u "$JIRA_EMAIL:$JIRA_API_TOKEN" -H "Accept: application/json" \
  "$JIRA_URL/rest/api/3/issue/ABC-123/transitions"   # list available transition IDs first
curl -s -u "$JIRA_EMAIL:$JIRA_API_TOKEN" -H "Content-Type: application/json" -X POST \
  "$JIRA_URL/rest/api/3/issue/ABC-123/transitions" \
  -d '{"transition": {"id": "31"}}'
```

## 4. Guidance

- Jira issue descriptions/comments use Atlassian Document Format (ADF), not plain markdown — build the `content` structure as shown above, not a raw string.
- Always URL-encode JQL with `--data-urlencode`, never string-concatenate it into the URL.
- Treat `$JIRA_API_TOKEN` like any other secret: never echo it, log it, or write it into a committed file. If a command's output would include the Basic-auth header, redact it before showing the user.
- Destructive or workflow-changing actions (deleting issues, bulk transitions, closing tickets) still need explicit user confirmation before running.
