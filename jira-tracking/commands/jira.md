---
description: Load a Jira ticket as the active work context for this session
argument-hint: <TICKET-ID>
---

## Steps

1. Fetch the Jira ticket `$ARGUMENTS` using `mcp__atlassian__getJiraIssue` with issueIdOrKey set to `$ARGUMENTS`
2. Summarize the ticket:
   - **Title** and **Status**
   - **Description** (condensed to key points)
   - **Acceptance criteria** (if present in the description or a custom field)
   - **Subtasks** (if any)
3. Persist the ticket ID for hooks to reference:
   ```bash
   echo '$ARGUMENTS' > /tmp/claude-jira-active
   ```
4. Remove any stale progress-posted flag from a previous session:
   ```bash
   rm -f /tmp/claude-jira-progress-posted
   ```
5. Confirm that `$ARGUMENTS` is now the active Jira ticket for this session

Progress will be automatically posted to this ticket when the session ends, and PRs will be linked to it.
