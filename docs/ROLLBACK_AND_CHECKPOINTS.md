# Rollback and Checkpoints

## Why this exists
Blind-safe workflows need reliable undo paths before risky changes.

## Create a checkpoint
Alias:
```bash
checkpoint
```

Direct command with custom label:
```bash
./scripts/checkpoint.sh before-update
```

This creates:
- Commit (if files changed)
- Annotated Git tag like `checkpoint-before-update-YYYYMMDD-HHMMSS`

## List checkpoints
```bash
git tag -l "checkpoint-*" --sort=-creatordate
```

## Roll back to checkpoint
```bash
./scripts/rollback.sh checkpoint-before-update-20260420-180000
```

## Commit template workflow
Set automatically by setup/init scripts from:
`config/git-commit-template.txt`

Use helper:
```bash
./scripts/commit_with_template.sh "Update watchdog logic"
```

## Best practice
1. Run `checkpoint` before any major install or refactor.
2. Push checkpoints with `gh-push` after validation.
3. Keep tags until you confirm long-term stability.
