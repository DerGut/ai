#!/bin/bash
set -euo pipefail

TICKET_FILE="/tmp/claude-jira-active"
POSTED_FILE="/tmp/claude-jira-progress-posted"

# No active ticket or progress already posted → approve stop
if [ ! -f "$TICKET_FILE" ] || [ -f "$POSTED_FILE" ]; then
  echo '{"decision": "approve"}'
  exit 0
fi

TICKET_ID=$(cat "$TICKET_FILE")

# Set flag so we don't block again on the next stop attempt
touch "$POSTED_FILE"

cat <<EOF
{
  "decision": "block",
  "reason": "Post progress to Jira before stopping",
  "systemMessage": "Active Jira ticket ${TICKET_ID} detected. Before stopping, use mcp__atlassian__addCommentToJiraIssue to post a brief progress summary to ${TICKET_ID}. Include: what was accomplished, key files changed, and any remaining items. Then you may stop."
}
EOF
