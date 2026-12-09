# AGENTS.md

**Reread this file often and never drop a rule from it.** This repository is public: write everything (code,
comments, docs, commits, issues, PRs) as neutral project text for any reader. No personal names, private hosts or
IPs, tokens, local setup details, "you" addressed to a maintainer, or AI-use notes.

tm is a tmux manager: a live view of every session and snapshot/restore across reboots. See [README.md](README.md).

## Check before every push

`tools/check.sh` (rustfmt, clippy with warnings as errors, unit tests, release build, `tools/itest.sh`) must pass.
CI runs the same script. `tools/itest.sh` uses a private tmux server, a fake HOME and `tools/fake-claude`; never test
against a real tmux server or real Claude sessions.

## Rules

- Restore never runs two processes on one Claude transcript: skip a session whose conversation is open anywhere.
- A snapshot never records a command-line prompt or an old `--resume`/`--continue`. Only programs known to be safe
  are started again; anything else comes back as a shell in the same folder.
- Linux only; process data comes from `/proc`.
- A name set by hand is never changed.

## Code

- Every function does what it says or returns a clear error. No fake success, no silent fallback.
- Short functions and files, clear names, comments only where useful. No dead code. No TODOs: open an issue.
- Every fixed bug gets a regression test.
- Few dependencies.

## GitHub workflow

- An issue for every task and bug. One branch per topic, one PR per branch with `Fixes #N`.
- Label every issue and PR (type, area, priority p0-p2) and put it in a milestone.
- Conventional Commits for commits and PR titles. PR body: What, Tested, checklist.
- Merge your own PR once CI passes and the diff review is clean.
- Docs change in the same commit as the code. Few, short markdown files; notes and logs go in the PR or issue.
- Author `milescoviello`. No emojis.
