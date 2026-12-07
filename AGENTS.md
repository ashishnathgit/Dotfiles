# Dotfiles agent instructions

This Git worktree is `~/.config`. Neovim lives in `nvim/`, a regular directory in the worktree. Pi discovers this file when launched here or from a descendant directory. Treat other tool directories as out of scope unless the user explicitly includes them.

## Configuration standards

- Prefer native Neovim features, explicit Lua, and keyboard-first workflows. Preserve the user's VS Code Dark theme and useful mappings unless a change is approved.
- Keep Alacritty, tmux, lazy.nvim, and Pi in a separate terminal pane. A plugin-manager migration requires separate approval.
- Keep `nvim/init.lua` lightweight. Put editor settings, general mappings, and autocommands under `nvim/lua/config/`; put plugin specifications and plugin-owned mappings under `nvim/lua/plugins/`. Group small related specs only when it helps navigation. Add directories and helpers only when they have a real responsibility.
- Use local variables, descriptive names, `desc` on keymaps, and named, cleared augroups for owned autocommands. Reuse a single source of truth for settings and mappings. Comment on intent and trade-offs, not syntax.
- Keep working plugins unless a replacement solves a demonstrated problem. Check maintenance status, compatibility with installed Neovim and pinned versions, dependency overlap, and install or build behavior. Ask before downloading or installing external dependencies. Avoid broad plugin updates, preserve existing lockfile changes, and keep intentional pins version-controlled.
- Keep `nvim/README.md` aligned with behavior: structure, requirements, plugin inventory, mappings, Pi and review workflows, and troubleshooting.

## Approval and validation

Start by inspecting the relevant files, worktree status, branch, upstream, and existing user changes without writing. Present findings, a plan, and any dependencies between edits. Wait for explicit approval before implementation. Approval of a plan authorizes only the first operation, not a batch.

After each operation, run appropriate checks that do not cause additional unapproved writes. Check Lua syntax, imports, headless startup, and relevant mappings or features. Use disposable fixtures for reload and review tests only with permission. Account for plugin installs, updater jobs, lockfile rewrites, and cache or log writes before invoking tools. Record actual results and distinguish untested interactive behavior from passing checks. Compare like-for-like startup measurements for broad refactors. Do not push if validation fails.

## Mandatory file-operation checkpoint

Make **one logical operation on one file at a time**, then stop. This includes creates, edits, deletions, moves, renames, plugin changes, lockfile changes, directory restructuring, and edits to this file. If multiple files are required for a working change, explain the dependency and get approval for the sequence first; still checkpoint each operation. Do not hide extra operations in a formatter, generator, plugin manager, or shell command.

After the operation and its checks, display:

```text
CHANGE CHECKPOINT
────────────────────────────────────
Operation: Added / Modified / Deleted / Moved
File: <relative file path>
Purpose: <reason for the change>
Impact: <affected functionality>
Validation: <test results or pending tests>
Git status: <relevant changes>

[1] Continue editing
[2] Commit and push to GitHub dotfiles

Choose 1 or 2:
────────────────────────────────────
```

Wait for an explicit choice. Never choose for the user.

1. **Continue editing:** Preserve prior approved changes uncommitted. Perform only the next approved file operation, then checkpoint again.
2. **Commit and push:** Inspect status and show the relevant diff before staging. Stage only approved changes belonging to the current logical change; prior approved edits may be included only when they belong to that same change. If the scope is ambiguous or mixed with user changes, stop and clarify. Commit with a concise conventional message, push to the verified GitHub remote and branch, report the commit hash and push result, and wait for further instructions.

## Git and credential safety

Never stage unrelated files or use indiscriminate `git add .` or `git add -A`. Never overwrite existing user changes, discard work, force-push, hard-reset, rewrite history, or change unrelated branches. Never silently stage, commit, or push. Do not modify unrelated system configuration. Never expose or commit credentials, API keys, tokens, or authentication files; avoid inspecting sensitive contents when path and status information suffice.

## Autonomous Execution and Git Protocol

The agent is authorized to operate autonomously within the scope of the assigned task.

- Independently audit, plan, implement, refactor and optimize configurations.
- Create, modify, move, rename and delete files when justified.
- Do not request routine approval for individual file operations.
- Do not present Continue Editing or Commit and Push options.
- Group related changes into meaningful iterations.
- Validate each iteration before committing.
- Stage only relevant files.
- Automatically commit and push validated changes to the verified GitHub remote.
- Continue to the next iteration without waiting for user input.
- Preserve existing user changes and working functionality.
- Maintain clean file trees and descriptive commit messages.
- Never commit credentials, sensitive information, logs or runtime data.
- Never force-push, rewrite history or perform destructive Git operations.
- Only request user intervention when encountering a genuine safety blocker, authentication requirement or risk of irreversible data loss.

Execution cycle:

Audit → Plan → Implement → Validate → Commit → Push → Repeat.

Provide a consolidated report only after completing the assigned objectives.

The user will review the implementation and Git history afterward.
