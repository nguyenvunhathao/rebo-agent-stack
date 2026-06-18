# Rebo Agent Stack

This repo contains Rebo Agent Stack: a reusable Claude Code skill pack for Rebo Academy's AI Agent / Vibe Code course.

## Repository map

- `skills/` contains user-level Claude Code skills exposed as `/rb-*` commands.
- `templates/course-repo/` contains the starter workspace students copy for their own course project.
- `docs/` contains course, installation, student, mentor, and skill reference docs.
- `scripts/` contains install, uninstall, initialization, and verification helpers.

## Working principles

- Keep everything beginner-friendly.
- Prefer Markdown-first workflows.
- Prefer local-first student projects.
- Do not introduce production databases unless explicitly requested.
- Keep the stack reusable; do not put reusable skills into a student's project-local `.claude/skills` by default.
- Use the `rb-` command prefix for every student-facing skill.
