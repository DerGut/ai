# Graphite CLI Complete Command Reference

Full documentation: https://graphite.com/docs/graphite-cli

## Setup & Configuration

```bash
# Install (macOS)
brew install withgraphite/tap/graphite

# Initialize in a repo
gt repo init

# Authenticate with GitHub
gt auth login
```

## Viewing Your Stack

```bash
# Full stack view with PR info
gt log

# Compact branch list
gt log short
gt ls
```

## Creating and Modifying Branches

```bash
# Create a new branch (stacks on current)
gt create [name]
gt c [name]

# Create with staged changes and message
gt create --all --message "message"
gt c -am "message"

# Amend staged changes to current branch
gt modify
gt m

# Stage all and amend
gt modify --all
gt m -a

# Add new commit (instead of amending)
gt modify --commit
gt m -c

# Stage all, new commit with message
gt modify --commit --all --message "message"
gt m -cam "message"

# Amend staged changes into a downstack branch
gt modify --into
gt m --into
```

## Syncing and Submitting

```bash
# Pull trunk, clean merged branches, restack
gt sync

# Push current + downstack, create/update PRs
gt submit

# Push entire stack, create/update PRs
gt submit --stack
gt ss

# Only update branches that already have PRs
gt submit --stack --update-only
gt ss -u

# Submit with draft PRs
gt submit --draft

# Submit with specific reviewers
gt submit --reviewers user1,user2

# Submit and auto-merge when checks pass
gt submit --merge-when-ready
```

## Navigating Your Stack

```bash
# Switch to specific branch
gt checkout [branch]
gt co [branch]

# Move up (toward stack top)
gt up [steps]
gt u [steps]

# Move down (toward trunk)
gt down [steps]
gt d [steps]

# Jump to top of stack
gt top
gt t

# Jump to bottom of stack
gt bottom
gt b
```

## Reorganizing Your Stack

```bash
# Move current branch to a new parent
gt move

# Fold current branch into its parent (merge down)
gt fold

# Delete branch, keep changes in working tree
gt pop

# Reorder branches interactively
gt reorder

# Split branch into multiple branches
gt split
gt sp

# Squash all commits in branch into one
gt squash
gt sq

# Distribute staged changes to downstack branches
gt absorb
gt ab
```

## Recovery

```bash
# Undo the most recent Graphite mutation
gt undo
```

## Tracking Branches

```bash
# Start tracking an existing git branch
gt track [branch]
gt tr [branch]

# Stop tracking a branch
gt untrack [branch]
gt utr [branch]
```

## Collaboration

```bash
# Fetch a teammate's stack locally
gt get [branch]

# Freeze branch to prevent edits
gt freeze [branch]

# Unfreeze a branch
gt unfreeze [branch]
```

## Conflict Resolution During Restack

When `gt modify` or `gt sync` triggers a restack and conflicts arise:

1. Resolve conflicts in the affected files
2. Stage resolved files: `git add .`
3. Continue the restack: `gt continue`
4. To abort the restack: `gt abort`

## Tips

- `gt create` always stacks on the current branch
- `gt modify -a` is the most common command (amend all changes)
- `gt ss` is the most common submit (push entire stack)
- `gt sync` should be run before starting new work
- `gt log` shows PR status, review state, and CI checks
- `gt undo` can save you from most mistakes
- Use `gt split` when a branch covers too many concerns
- Use `gt fold` to merge a trivial branch into its parent
- Use `gt absorb` to auto-distribute fixup changes to the right branches
