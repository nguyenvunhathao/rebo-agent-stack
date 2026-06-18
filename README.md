# Rebo Agent Stack

Rebo Agent Stack is a reusable Claude Code skill pack for Rebo Academy's AI Agent / Vibe Code course.

It gives learners namespaced commands such as `/rb-follow`, `/rb-start`, `/rb-lesson-1`, `/rb-fix-error`, and `/rb-save-progress` from any course project repo after installation.

## Who it is for

This stack is for designers with limited or no coding background who want to learn AI-assisted product building through small local projects.

The goal is not to turn learners into full-time developers. The goal is to help them understand:

- How to build a small local mini-app with AI support
- How app data works at a beginner level
- How to debug with an AI agent without panic
- How to use GitHub as version history
- How to create a landing page for showcase
- How to design a useful personal AI workflow or agent

## How this is different from a project repo

Rebo Agent Stack is the reusable command layer. It is installed into Claude Code user-level skills:

```txt
~/.claude/skills/rb-start
~/.claude/skills/rb-lesson-1
~/.claude/skills/rb-review-progress
```

A student course workspace stays lightweight. It stores learning context, progress, app code, landing page content, and reviews.

Reusable Rebo commands live here, not inside every student project.

## Quick Start

```txt
1. Clone this repo
2. Run ./setup
3. Open your student course repo in Claude Code
4. Run /rb-follow
5. Follow the recommended lesson workflow
6. Run /rb-save-progress after each session
```

## Install

From this repo:

```bash
./setup
```

The installer creates `~/.claude/skills` if needed and installs each skill from `skills/<skill-name>` into the user-level Claude Code skills folder.

To verify:

```bash
./scripts/verify-install.sh
```

To uninstall:

```bash
./uninstall
```

## Available commands

- `/rb-follow` - check current course state and recommend the right next command
- `/rb-start` - onboard into the course workspace
- `/rb-pick-project` - choose a small mini-app idea
- `/rb-lesson-1` - build the first local mini-app
- `/rb-lesson-2` - add local data persistence and debug with AI
- `/rb-lesson-3` - polish UI and create a landing page
- `/rb-lesson-4` - design a personal AI workflow or agent
- `/rb-fix-error` - debug one error calmly
- `/rb-ui-review` - review UI from a designer perspective
- `/rb-save-progress` - save learning progress after a session
- `/rb-review-progress` - review progress before or after a lesson
- `/rb-prepare-showcase` - turn work into portfolio material
- `/rb-next-actions` - choose 3 small next actions

## Initialize a course workspace

Use the starter template when creating a new student workspace:

```bash
./scripts/init-course-repo.sh ~/Projects/my-agent-course-workspace
```

This copies `templates/course-repo/` into the target directory. Existing files are not overwritten without confirmation.

## Student workspace layout

- `student/` stores learning context, goals, progress, questions, and reflection.
- `app/` stores the local mini-app.
- `app/data/` stores local JSON or Markdown data.
- `landing/` stores the showcase landing page.
- `prompts/` stores reusable prompt templates.
- `reviews/` stores lesson reviews and mentor notes.

The local mini-app and landing page are intentionally separated. The app is where the learner builds a small tool. The landing page is where they explain and showcase what they made.

## Default student workflow

Before each lesson or work session, students should run:

```txt
/rb-follow
```

This checks progress, identifies the current lesson state, asks what is blocking the learner if needed, and recommends the next command.

After each lesson or meaningful work session, students should run:

```txt
/rb-save-progress
```

## GitHub use

GitHub is used as version history: a way to save checkpoints, review changes, and build confidence. It is not treated as a real-time database.

## Course style

Rebo Agent Stack is practical, calm, clear, beginner-friendly, designer-oriented, AI-first without hype, and focused on practice, craft, and confidence.
