#!/bin/bash
set -euo pipefail

input=$(cat)
command=$(echo "$input" | jq -r '.tool_input.command // ""')

TICKET_FILE="/tmp/claude-jira-active"
if [ ! -f "$TICKET_FILE" ]; then
  exit 0
fi

TICKET_ID=$(cat "$TICKET_FILE")
JIRA_BASE_URL="${JIRA_BASE_URL:-https://datadoghq.atlassian.net/browse}"
JIRA_URL="${JIRA_BASE_URL}/${TICKET_ID}"

# Already contains the ticket reference → allow
if echo "$command" | grep -q "$TICKET_ID"; then
  exit 0
fi

# gh pr create → deny and ask to include link in body
if echo "$command" | grep -q 'gh pr create'; then
  cat <<HOOK_OUT
{
  "hookSpecificOutput": {
    "permissionDecision": "deny"
  },
  "systemMessage": "Active Jira ticket ${TICKET_ID} detected. Include the Jira link in the PR description before creating the PR: ${JIRA_URL}"
}
HOOK_OUT
  exit 0
fi

# gt submit / gt ss — bare or absolute path (e.g. /opt/homebrew/Cellar/graphite/*/bin/gt)
# \bgt matches both "gt submit" and "/path/to/gt submit" since / is a word boundary
if echo "$command" | grep -qE '\bgt\s+(submit|ss)\b'; then
  cat <<HOOK_OUT
{
  "systemMessage": "Active Jira ticket ${TICKET_ID} detected. After this Graphite submit completes, add the Jira link to the PR description(s) using: gh pr edit --body \"\$(gh pr view --json body -q .body)\\n\\nJira: ${JIRA_URL}\""
}
HOOK_OUT
  exit 0
fi
