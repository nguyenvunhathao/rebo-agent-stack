# Installation

## Install Rebo Agent Stack

From the stack repo:

```bash
./setup
```

The setup script installs skills from `skills/` into:

```txt
~/.claude/skills
```

Each installed skill becomes available in Claude Code as a `/rb-*` command.

## Verify installation

```bash
./scripts/verify-install.sh
```

## Uninstall

```bash
./uninstall
```

The uninstall script removes installed Rebo skill links or folders from `~/.claude/skills`.

## Initialize a student workspace

```bash
./scripts/init-course-repo.sh ~/Projects/my-agent-course-workspace
```

Open the new workspace in Claude Code and run:

```txt
/rb-follow
```
